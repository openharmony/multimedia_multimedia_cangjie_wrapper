/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

// The Cangjie API is in Beta. For details on its capabilities and limitations, please refer to the README file.

package ohos.multimedia.audio

import ohos.labels.APILevel
import ohos.ffi.*
import ohos.callback_invoke.{Callback1Argument, CallbackObject}
import ohos.business_exception.{BusinessException, AsyncCallback}
import std.collection.{ArrayList, HashMap}
import std.sync.Mutex

// 0: AUDIO_SESSION_DEACTIVATED
const ASM_SESSION_DEACTIVATED: Int32 = 0
// 1: AVAILABLE_DEVICE_CHANGE
const ASM_AVAILABLE_DEVICE_CHANGE: Int32 = 1
const ASM_SESSION_DEACTIVATED_TYPE: String = "audioSessionDeactivated"
const ASM_AVAILABLE_DEVICE_CHANGE_TYPE: String = "availableDeviceChange"

/**
 * Describes the event indicating that an audio session is deactivated.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioSessionDeactivatedEvent {
    private let audioSessionDeactivatedEventImpl: AudioSessionDeactivatedEventImpl

    init(reason: AudioSessionDeactivatedReason) {
        audioSessionDeactivatedEventImpl = AudioSessionDeactivatedEventImpl(reason)
    }

    /**
     * Reason for deactivating an audio session.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop reason: AudioSessionDeactivatedReason {
        get() {
            audioSessionDeactivatedEventImpl._reason
        }
        set(v) {
            audioSessionDeactivatedEventImpl._reason = v
        }
    }
}

class AudioSessionDeactivatedEventImpl {
    var _reason: AudioSessionDeactivatedReason

    init(reason: AudioSessionDeactivatedReason) {
        _reason = reason
    }
}


/**
 * This interface implements audio session management.
 *
 * Before calling any API in AudioSessionManager, you must use
 * getSessionManager to obtain an
 * AudioSessionManager instance.
 *
 * > **NOTE**
 * >
 * > - The initial APIs of this interface are supported since API version 12.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioSessionManager {
    private let audioSessionManagerImpl: AudioSessionManagerImpl

    init(instanceId: Int64) {
        audioSessionManagerImpl = AudioSessionManagerImpl(instanceId)
    }

    func getID(): Int64 {
        audioSessionManagerImpl.getId()
    }

    /**
     * Activates an audio session. This API uses an asynchronous callback to return the result.
     *
     * @param { AudioSessionStrategy } strategy - Audio session strategy.
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     * @throws { BusinessException } 6800301 - System error. An unexpected error occurred in audio system. Possible causes:
     *     1.Focus preemption failure.
     *     2.Audio server process died.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core",
        throwexception: true
    ]
    public func activateAudioSession(strategy: AudioSessionStrategy, callback: AsyncCallback<Unit>): Unit {
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAASeMActivateAudioSession(getID(), strategy.toObject(), inout errorCode) }
        replyUnit(errorCode, callback)
    }

    /**
     * Deactivates this audio session. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800301 - System error. An unexpected error occurred in audio system. Possible causes:
     *     1.The audio session is not existed or has been released.
     *     2.Audio server process died.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core",
        throwexception: true
    ]
    public func deactivateAudioSession(callback: AsyncCallback<Unit>): Unit {
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAASeMDeactivateAudioSession(getID(), inout errorCode) }
        replyUnit(errorCode, callback)
    }

    /**
     * Checks whether this audio session is activated.
     *
     * @returns { Bool } Check result for whether the audio session is activated. **true** if activated, **false**
     *     otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func isAudioSessionActivated(): Bool {
        var errorCode = SUCCESS_CODE
        let activated: Bool
        unsafe { activated = FfiMMAASeMIsAudioSessionActivated(getID(), inout errorCode) }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
        activated
    }

    /**
     * Listens for audio session deactivated event. When the audio session is deactivated,
     * registered clients will receive the callback.
     *
     * If the audio service cannot register the listener, the system logs the error.
     *
     * @param { Callback1Argument<AudioSessionDeactivatedEvent> } callback -
     *     Callback invoked for the audio session deactivated event. [since 23]
     * @throws { BusinessException } 6800301 - Thrown synchronously if the native object or callback bridge is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core",
        throwexception: true
    ]
    public func onAudioSessionDeactivated(callback: Callback1Argument<AudioSessionDeactivatedEvent>): Unit {
        synchronized(audioSessionManagerImpl.callbackMutex) {
            var callbacks = audioSessionManagerImpl.callbackMap.get(ASM_SESSION_DEACTIVATED) ?? ArrayList<CallbackObject>()
            if (indexOfCallback(callbacks, callback) >= 0) {
                return
            }
            if (!audioSessionManagerImpl.registeredTypes.contains(ASM_SESSION_DEACTIVATED)) {
                let wrapper = { infos: CAudioSessionDeactiveEvent =>
                    dispatchSessionDeactivated(AudioSessionDeactivatedEvent(
                        AudioSessionDeactivatedReason.parse(infos.deactiveReason)))
                }
                let lambdaData = Callback1Param<CAudioSessionDeactiveEvent, Unit>(wrapper)
                let errorCode = registerNative(ASM_SESSION_DEACTIVATED_TYPE, 0, lambdaData.getID())
                if (!audioCallbackRegistered(errorCode, "[AudioSessionManager] onAudioSessionDeactivated:")) {
                    return
                }
                audioSessionManagerImpl.registeredTypes.add(ASM_SESSION_DEACTIVATED)
            }
            callbacks.add(callback)
            audioSessionManagerImpl.callbackMap[ASM_SESSION_DEACTIVATED] = callbacks
        }
    }

    /**
     * Unsubscribes to audio session deactivated event.
     *
     * @param { Callback1Argument<AudioSessionDeactivatedEvent> } [callback] - Callback invoked for
     *     the audio session deactivated event. [since 23]
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func offAudioSessionDeactivated(callback!: ?Callback1Argument<AudioSessionDeactivatedEvent> = None): Unit {
        synchronized(audioSessionManagerImpl.callbackMutex) {
            if (!audioSessionManagerImpl.callbackMap.contains(ASM_SESSION_DEACTIVATED)) {
                return
            }
            let callbacks = audioSessionManagerImpl.callbackMap[ASM_SESSION_DEACTIVATED]
            if (let Some(v) <- callback) {
                let idx = indexOfCallback(callbacks, v)
                if (idx >= 0) {
                    callbacks.remove(at: idx)
                }
            } else {
                callbacks.clear()
            }
        }
    }

    /**
     * Subscribes to available device change events. When a device is connected/disconnected, registered clients
     * will receive the callback.
     *
     * @param { DeviceUsage } deviceUsage - Audio device usage to filter available devices.
     * @param { Callback1Argument<DeviceChangeAction> } callback - Callback used to obtain the device update details.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     * @throws { BusinessException } 6800301 - System error. An unexpected error occurred in audio system.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onAvailableDeviceChange(deviceUsage: DeviceUsage, callback: Callback1Argument<DeviceChangeAction>): Unit {
        synchronized(audioSessionManagerImpl.callbackMutex) {
            var callbacks = audioSessionManagerImpl.callbackMap.get(ASM_AVAILABLE_DEVICE_CHANGE) ?? ArrayList<CallbackObject>()
            if (indexOfCallback(callbacks, callback) >= 0) {
                return
            }
            if (!audioSessionManagerImpl.registeredTypes.contains(ASM_AVAILABLE_DEVICE_CHANGE)) {
                let wrapper = { action: CDeviceChangeAction =>
                    dispatchAvailableDeviceChange(DeviceChangeAction(action))
                }
                let lambdaData = Callback1Param<CDeviceChangeAction, Unit>(wrapper)
                register(ASM_AVAILABLE_DEVICE_CHANGE_TYPE, UInt32(deviceUsage.getValue()), lambdaData.getID())
                audioSessionManagerImpl.registeredTypes.add(ASM_AVAILABLE_DEVICE_CHANGE)
            }
            callbacks.add(callback)
            audioSessionManagerImpl.callbackMap[ASM_AVAILABLE_DEVICE_CHANGE] = callbacks
        }
    }

    /**
     * Unsubscribes to available device change events.
     *
     * @param { Callback1Argument<DeviceChangeAction> } [callback] - Callback used in subscribe.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func offAvailableDeviceChange(callback!: ?Callback1Argument<DeviceChangeAction> = None): Unit {
        synchronized(audioSessionManagerImpl.callbackMutex) {
            if (!audioSessionManagerImpl.callbackMap.contains(ASM_AVAILABLE_DEVICE_CHANGE)) {
                return
            }
            let callbacks = audioSessionManagerImpl.callbackMap[ASM_AVAILABLE_DEVICE_CHANGE]
            if (let Some(v) <- callback) {
                let idx = indexOfCallback(callbacks, v)
                if (idx >= 0) {
                    callbacks.remove(at: idx)
                }
            } else {
                callbacks.clear()
            }
        }
    }

    private func replyUnit(errorCode: Int32, callback: AsyncCallback<Unit>): Unit {
        let code = errorCode
        spawn {
            if (code == SUCCESS_CODE) {
                callback(None, Some(()))
            } else {
                callback(Some(BusinessException(code, getErrorMsg(code))), None)
            }
        }
    }

    private func register(typeName: String, deviceUsage: UInt32, callbackId: Int64): Unit {
        checkRet(registerNative(typeName, deviceUsage, callbackId), "[AudioSessionManager] register:")
    }

    private func registerNative(typeName: String, deviceUsage: UInt32, callbackId: Int64): Int32 {
        var errorCode = SUCCESS_CODE
        unsafe {
            try (t = LibC.mallocCString(typeName).asResource()) {
                FfiMMAASeMSubscribe(getID(), t.value, deviceUsage, callbackId, inout errorCode)
            }
        }
        errorCode
    }

    private func dispatchSessionDeactivated(event: AudioSessionDeactivatedEvent): Unit {
        let callbacks = synchronized(audioSessionManagerImpl.callbackMutex) {
            (audioSessionManagerImpl.callbackMap.get(ASM_SESSION_DEACTIVATED) ?? ArrayList<CallbackObject>()).toArray()
        }
        for (caller in callbacks) {
            if (let Some(cb) <- (caller as Callback1Argument<AudioSessionDeactivatedEvent>)) {
                cb.invoke(None, event)
            }
        }
    }

    private func dispatchAvailableDeviceChange(action: DeviceChangeAction): Unit {
        let callbacks = synchronized(audioSessionManagerImpl.callbackMutex) {
            (audioSessionManagerImpl.callbackMap.get(ASM_AVAILABLE_DEVICE_CHANGE) ?? ArrayList<CallbackObject>()).toArray()
        }
        for (caller in callbacks) {
            if (let Some(cb) <- (caller as Callback1Argument<DeviceChangeAction>)) {
                cb.invoke(None, action)
            }
        }
    }
}

class AudioSessionManagerImpl <: RemoteDataLite {
    let callbackMutex = Mutex()
    let callbackMap = HashMap<Int32, ArrayList<CallbackObject>>()
    let registeredTypes = ArrayList<Int32>()

    init(instanceId: Int64) {
        super(instanceId)
    }

    ~init() {
        releaseFFIData(myDataId)
    }

    func getId(): Int64 {
        getID()
    }
}


/**
 * Describes an audio session strategy.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioSessionStrategy {
    private let audioSessionStrategyImpl: AudioSessionStrategyImpl

    /**
     * Describes an audio session strategy.
     *
     * @param { AudioConcurrencyMode } concurrencyMode - Audio concurrency mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public init(concurrencyMode: AudioConcurrencyMode) {
        audioSessionStrategyImpl = AudioSessionStrategyImpl(concurrencyMode)
    }

    /**
     * Audio concurrency mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop concurrencyMode: AudioConcurrencyMode {
        get() {
            audioSessionStrategyImpl._concurrencyMode
        }
        set(v) {
            audioSessionStrategyImpl._concurrencyMode = v
        }
    }

    func toObject(): CAudioSessionStrategy {
        CAudioSessionStrategy(audioSessionStrategyImpl._concurrencyMode.getValue())
    }
}

class AudioSessionStrategyImpl {
    var _concurrencyMode: AudioConcurrencyMode

    init(concurrencyMode: AudioConcurrencyMode) {
        _concurrencyMode = concurrencyMode
    }
}
