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

// 0: RING_MODE_CHANGE
const AVGM_RING_MODE_CHANGE: Int32 = 0
// 1: MICSTATE_CHANGE
const AVGM_MICSTATE_CHANGE: Int32 = 1

/**
 * This interface implements volume management for an audio group.
 *
 * Before calling any API in AudioVolumeGroupManager, you must use
 * getVolumeGroupManagerSync
 * to obtain an AudioVolumeGroupManager instance.
 *
 * > **NOTE**
 * >
 * > - The initial APIs of this interface are supported since API version 9.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Volume"
]
public class AudioVolumeGroupManager {
    private let audioVolumeGroupManagerImpl: AudioVolumeGroupManagerImpl

    init(instanceId: Int64) {
        audioVolumeGroupManagerImpl = AudioVolumeGroupManagerImpl(instanceId)
    }

    func getID(): Int64 {
        audioVolumeGroupManagerImpl.getId()
    }

    /**
     * Obtains the volume level of a stream. This API returns the result synchronously.
     *
     * @param { AudioVolumeType } volumeType - Audio volume type.
     * @returns { Int32 } Volume level of the stream. The volume range of a specified stream can be obtained by calling
     *     getMinVolume
     *     and
     *     getMaxVolume
     *     .
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume",
        throwexception: true
    ]
    public func getVolumeSync(volumeType: AudioVolumeType): Int32 {
        var errorCode = SUCCESS_CODE
        let result: Int32
        unsafe { result = FfiMMAAVGMGetVolume(getID(), volumeType.getValue(), inout errorCode) }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
        result
    }

    /**
     * Obtains the minimum volume level of a stream. This API returns the result synchronously.
     *
     * @param { AudioVolumeType } volumeType - Audio volume type.
     * @returns { Int32 } Minimum volume level.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume",
        throwexception: true
    ]
    public func getMinVolumeSync(volumeType: AudioVolumeType): Int32 {
        var errorCode = SUCCESS_CODE
        let result: Int32
        unsafe { result = FfiMMAAVGMGetMinVolume(getID(), volumeType.getValue(), inout errorCode) }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
        result
    }

    /**
     * Obtains the maximum volume level of a stream. This API returns the result synchronously.
     *
     * @param { AudioVolumeType } volumeType - Audio volume type.
     * @returns { Int32 } Maximum volume level.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume",
        throwexception: true
    ]
    public func getMaxVolumeSync(volumeType: AudioVolumeType): Int32 {
        var errorCode = SUCCESS_CODE
        let result: Int32
        unsafe { result = FfiMMAAVGMGetMaxVolume(getID(), volumeType.getValue(), inout errorCode) }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
        result
    }

    /**
     * Listens for ringer mode change events. This method uses a callback to get ringer mode changes.
     *
     * @param { Callback1Argument<AudioRingMode> } callback - Callback used to get the updated ringer mode.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume",
        throwexception: true
    ]
    public func onRingerModeChange(callback: Callback1Argument<AudioRingMode>): Unit {
        synchronized(audioVolumeGroupManagerImpl.callbackMutex) {
            var callbacks = audioVolumeGroupManagerImpl.callbackMap.get(AVGM_RING_MODE_CHANGE) ?? ArrayList<CallbackObject>()
            if (indexOfCallback(callbacks, callback) >= 0) {
                return
            }
            if (!audioVolumeGroupManagerImpl.registeredTypes.contains(AVGM_RING_MODE_CHANGE)) {
                let wrapper = { infos: Int32 => dispatchRingerModeChange(AudioRingMode.parse(infos)) }
                let lambdaData = Callback1Param<Int32, Unit>(wrapper)
                register(AVGM_RING_MODE_CHANGE, lambdaData.getID())
                audioVolumeGroupManagerImpl.registeredTypes.add(AVGM_RING_MODE_CHANGE)
            }
            callbacks.add(callback)
            audioVolumeGroupManagerImpl.callbackMap[AVGM_RING_MODE_CHANGE] = callbacks
        }
    }

    /**
     * Unsubscribes to the ringer mode state change events.
     *
     * @param { Callback1Argument<AudioRingMode> } [callback] - Callback used to get the updated ringer mode.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume",
        throwexception: true
    ]
    public func offRingerModeChange(callback!: ?Callback1Argument<AudioRingMode> = None): Unit {
        synchronized(audioVolumeGroupManagerImpl.callbackMutex) {
            if (!audioVolumeGroupManagerImpl.callbackMap.contains(AVGM_RING_MODE_CHANGE)) {
                return
            }
            let callbacks = audioVolumeGroupManagerImpl.callbackMap[AVGM_RING_MODE_CHANGE]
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
     * Listens for system microphone state change events. This method uses a callback to get microphone change events.
     *
     * @param { Callback1Argument<MicStateChangeEvent> } callback - Callback used to get the system microphone state change
     *     event.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume",
        throwexception: true
    ]
    public func onMicStateChange(callback: Callback1Argument<MicStateChangeEvent>): Unit {
        synchronized(audioVolumeGroupManagerImpl.callbackMutex) {
            var callbacks = audioVolumeGroupManagerImpl.callbackMap.get(AVGM_MICSTATE_CHANGE) ?? ArrayList<CallbackObject>()
            if (indexOfCallback(callbacks, callback) >= 0) {
                return
            }
            if (!audioVolumeGroupManagerImpl.registeredTypes.contains(AVGM_MICSTATE_CHANGE)) {
                let wrapper = { infos: CMicStateChangeEvent =>
                    dispatchMicStateChange(infos.toMicStateChangeEvent())
                }
                let lambdaData = Callback1Param<CMicStateChangeEvent, Unit>(wrapper)
                register(AVGM_MICSTATE_CHANGE, lambdaData.getID())
                audioVolumeGroupManagerImpl.registeredTypes.add(AVGM_MICSTATE_CHANGE)
            }
            callbacks.add(callback)
            audioVolumeGroupManagerImpl.callbackMap[AVGM_MICSTATE_CHANGE] = callbacks
        }
    }

    /**
     * Unsubscribes to the microphone state change events.
     *
     * @param { Callback1Argument<MicStateChangeEvent> } [callback] - Callback used to get the system microphone state change
     *     event.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume",
        throwexception: true
    ]
    public func offMicStateChange(callback!: ?Callback1Argument<MicStateChangeEvent> = None): Unit {
        synchronized(audioVolumeGroupManagerImpl.callbackMutex) {
            if (!audioVolumeGroupManagerImpl.callbackMap.contains(AVGM_MICSTATE_CHANGE)) {
                return
            }
            let callbacks = audioVolumeGroupManagerImpl.callbackMap[AVGM_MICSTATE_CHANGE]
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
     * Obtains the maximum amplitude (in the range [0, 1]) of the audio stream for an input device. This API uses an
     * asynchronous callback to return the result.
     *
     * @param { AudioDeviceDescriptor } inputDevice - Descriptor of the target device.
     * @param { AsyncCallback<Float32> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined** and **data** is the maximum amplitude, which is in the range [0, 1]; otherwise,
     *     **err** is an error object.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     * @throws { BusinessException } 6800301 - System error. An unexpected error occurred in audio system.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume",
        throwexception: true
    ]
    public func getMaxAmplitudeForInputDevice(inputDevice: AudioDeviceDescriptor, callback: AsyncCallback<Float32>): Unit {
        var errorCode = SUCCESS_CODE
        let result: Float32
        unsafe { result = FfiMMAAVGMGetMaxAmplitudeForInputDeviceById(getID(), inputDevice.id, inout errorCode) }
        let code = errorCode
        spawn {
            if (code == SUCCESS_CODE) {
                callback(None, Some(result))
            } else {
                callback(Some(BusinessException(code, getErrorMsg(code))), None)
            }
        }
    }

    /**
     * Obtains the maximum amplitude (in the range [0, 1]) of the audio stream for an output device. This API uses an
     * asynchronous callback to return the result.
     *
     * @param { AudioDeviceDescriptor } outputDevice - Descriptor of the target device.
     * @param { AsyncCallback<Float32> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined** and **data** is the maximum amplitude, which is in the range [0, 1]; otherwise,
     *     **err** is an error object.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     * @throws { BusinessException } 6800301 - System error. An unexpected error occurred in audio system.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume",
        throwexception: true
    ]
    public func getMaxAmplitudeForOutputDevice(outputDevice: AudioDeviceDescriptor, callback: AsyncCallback<Float32>): Unit {
        var errorCode = SUCCESS_CODE
        let result: Float32
        unsafe { result = FfiMMAAVGMGetMaxAmplitudeForOutputDeviceById(getID(), outputDevice.id, inout errorCode) }
        let code = errorCode
        spawn {
            if (code == SUCCESS_CODE) {
                callback(None, Some(result))
            } else {
                callback(Some(BusinessException(code, getErrorMsg(code))), None)
            }
        }
    }

    /**
     * Obtains the ringer mode. This API returns the result synchronously.
     *
     * @returns { AudioRingMode } Ringer mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    public func getRingerModeSync(): AudioRingMode {
        var errorCode = SUCCESS_CODE
        let result: Int32
        unsafe { result = FfiMMAAVGMGetRingerMode(getID(), inout errorCode) }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
        AudioRingMode.parse(result)
    }

    /**
     * Checks whether the microphone is muted. This API returns the result synchronously.
     *
     * @returns { Bool } Check result for whether the microphone is muted. **true** if muted, **false** otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    public func isMicrophoneMuteSync(): Bool {
        var errorCode = SUCCESS_CODE
        let result: Bool
        unsafe { result = FfiMMAAVGMIsMicrophoneMute(getID(), inout errorCode) }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
        result
    }

    /**
     * Checks whether a stream is muted. This API returns the result synchronously.
     *
     * @param { AudioVolumeType } volumeType - Audio volume type.
     * @returns { Bool } Check result for whether the stream is muted. **true** if muted, **false** otherwise.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume",
        throwexception: true
    ]
    public func isMuteSync(volumeType: AudioVolumeType): Bool {
        var errorCode = SUCCESS_CODE
        let result: Bool
        unsafe { result = FfiMMAAVGMIsMute(getID(), volumeType.getValue(), inout errorCode) }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
        result
    }

    /**
     * Checks whether the fixed volume mode is enabled. When the fixed volume mode is enabled, the volume cannot be
     * adjusted. This API returns the result synchronously.
     *
     * @returns { Bool } Check result for whether the fixed volume mode is enabled. **true** if enabled, **false**
     *     otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    public func isVolumeUnadjustable(): Bool {
        var errorCode = SUCCESS_CODE
        let result: Bool
        unsafe { result = FfiMMAAVGMIsVolumeUnadjustable(getID(), inout errorCode) }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
        result
    }

    /**
     * Obtains the volume gain. This API returns the result synchronously.
     *
     * @param { AudioVolumeType } volumeType - Audio volume type.
     * @param { Int32 } volumeLevel - Volume level.
     * @param { DeviceType } device - Device type.
     * @returns { Float32 } Volume gain (in dB).
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume",
        throwexception: true
    ]
    public func getSystemVolumeInDbSync(volumeType: AudioVolumeType, volumeLevel: Int32, device: DeviceType): Float32 {
        var errorCode = SUCCESS_CODE
        let result: Float32
        unsafe {
            result = FfiMMAAVGMGetSystemVolumeInDb(getID(), volumeType.getValue(), volumeLevel, device.getValue(), inout errorCode)
        }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
        result
    }

    private func register(callbackType: Int32, callbackId: Int64): Unit {
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAAVGMOn(getID(), callbackType, callbackId, inout errorCode) }
        checkRet(errorCode, "[AudioVolumeGroupManager] register:")
    }

    private func dispatchRingerModeChange(mode: AudioRingMode): Unit {
        let callbacks = synchronized(audioVolumeGroupManagerImpl.callbackMutex) {
            (audioVolumeGroupManagerImpl.callbackMap.get(AVGM_RING_MODE_CHANGE) ?? ArrayList<CallbackObject>()).toArray()
        }
        for (caller in callbacks) {
            if (let Some(cb) <- (caller as Callback1Argument<AudioRingMode>)) {
                cb.invoke(None, mode)
            }
        }
    }

    private func dispatchMicStateChange(event: MicStateChangeEvent): Unit {
        let callbacks = synchronized(audioVolumeGroupManagerImpl.callbackMutex) {
            (audioVolumeGroupManagerImpl.callbackMap.get(AVGM_MICSTATE_CHANGE) ?? ArrayList<CallbackObject>()).toArray()
        }
        for (caller in callbacks) {
            if (let Some(cb) <- (caller as Callback1Argument<MicStateChangeEvent>)) {
                cb.invoke(None, event)
            }
        }
    }
}

class AudioVolumeGroupManagerImpl <: RemoteDataLite {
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
