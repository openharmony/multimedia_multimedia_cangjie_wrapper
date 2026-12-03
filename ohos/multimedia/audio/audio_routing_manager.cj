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
import std.collection.ArrayList
import std.sync.Mutex

/**
 * This interface implements audio routing management.
 *
 * Before calling any API in AudioRoutingManager, you must use
 * getRoutingManager to obtain an
 * AudioRoutingManager instance.
 *
 * > **NOTE**
 * >
 * > - The initial APIs of this interface are supported since API version 9.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public class AudioRoutingManager {
    private let audioRoutingManagerImpl: AudioRoutingManagerImpl

    init(instanceId: Int64) {
        audioRoutingManagerImpl = AudioRoutingManagerImpl(instanceId)
    }

    func getID(): Int64 {
        audioRoutingManagerImpl.getId()
    }

    /**
     * Obtains the audio devices with a specific flag. This API returns the result synchronously.
     *
     * @param { DeviceFlag } deviceFlag - Audio device flag.
     * @returns { AudioDeviceDescriptors } Device list.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func getDevicesSync(deviceFlag: DeviceFlag): AudioDeviceDescriptors {
        var errorCode = SUCCESS_CODE
        let cDevices: CArrDeviceDescriptor
        unsafe { cDevices = FfiMMAARMGetDevices(getID(), deviceFlag.getValue(), inout errorCode) }
        checkRet(errorCode, "[AudioRoutingManager] getDevicesSync:")
        let inputDevices = cDevices.toAudioDeviceDescriptors()
        freeCArrDeviceDescriptor(cDevices)
        inputDevices
    }

    /**
     * Subscribes to device change events. When a device is connected/disconnected, registered clients will receive
     * the callback.
     *
     * @param { DeviceFlag } deviceFlag - Audio device flag.
     * @param { Callback1Argument<DeviceChangeAction> } callback - Callback used to obtain the device update details.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onDeviceChange(deviceFlag: DeviceFlag, callback: Callback1Argument<DeviceChangeAction>): Unit {
        synchronized(audioRoutingManagerImpl.deviceChangeMutex) {
            if (indexOfCallback(audioRoutingManagerImpl.deviceChangeCallbacks, callback) >= 0) {
                return
            }
            if (!audioRoutingManagerImpl.deviceChangeRegistered) {
                let wrapper = { action: CDeviceChangeAction => dispatchDeviceChange(DeviceChangeAction(action)) }
                let lambdaData = Callback1Param<CDeviceChangeAction, Unit>(wrapper)
                var errorCode = SUCCESS_CODE
                // 0: DEVICE_CHANGE
                unsafe { FfiMMAARMOnWithFlags(getID(), 0, lambdaData.getID(), deviceFlag.getValue(), inout errorCode) }
                checkRet(errorCode, "[AudioRoutingManager] onDeviceChange:")
                audioRoutingManagerImpl.deviceChangeRegistered = true
            }
            audioRoutingManagerImpl.deviceChangeCallbacks.add(callback)
        }
    }

    /**
     * UnSubscribes to device change events.
     *
     * @param { Callback1Argument<DeviceChangeAction> } [callback] - Callback used to obtain the device update details.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func offDeviceChange(callback!: ?Callback1Argument<DeviceChangeAction> = None): Unit {
        synchronized(audioRoutingManagerImpl.deviceChangeMutex) {
            if (let Some(v) <- callback) {
                let idx = indexOfCallback(audioRoutingManagerImpl.deviceChangeCallbacks, v)
                if (idx >= 0) {
                    audioRoutingManagerImpl.deviceChangeCallbacks.remove(at: idx)
                }
            } else {
                audioRoutingManagerImpl.deviceChangeCallbacks.clear()
            }
        }
    }

    /**
     * Subscribes to available device change events. When a device is connected/disconnected, registered clients will receive
     * the callback.
     *
     * @param { DeviceUsage } deviceUsage - Audio device usage.
     * @param { Callback1Argument<DeviceChangeAction> } callback - Callback used to obtain the device update details.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onAvailableDeviceChange(deviceUsage: DeviceUsage, callback: Callback1Argument<DeviceChangeAction>): Unit {
        synchronized(audioRoutingManagerImpl.availableDeviceChangeMutex) {
            if (indexOfCallback(audioRoutingManagerImpl.availableDeviceChangeCallbacks, callback) >= 0) {
                return
            }
            if (!audioRoutingManagerImpl.availableDeviceChangeRegistered) {
                let wrapper = { action: CDeviceChangeAction => dispatchAvailableDeviceChange(DeviceChangeAction(action)) }
                let lambdaData = Callback1Param<CDeviceChangeAction, Unit>(wrapper)
                var errorCode = SUCCESS_CODE
                // 1: AVAILABLE_DEVICE_CHANGE
                unsafe { FfiMMAARMOn(getID(), 1, UInt32(deviceUsage.getValue()), lambdaData.getID(), inout errorCode) }
                checkRet(errorCode, "[AudioRoutingManager] onAvailableDeviceChange:")
                audioRoutingManagerImpl.availableDeviceChangeRegistered = true
            }
            audioRoutingManagerImpl.availableDeviceChangeCallbacks.add(callback)
        }
    }

    /**
     * UnSubscribes to available device change events.
     *
     * @param { Callback1Argument<DeviceChangeAction> } [callback] - Callback used to obtain the device update details.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func offAvailableDeviceChange(callback!: ?Callback1Argument<DeviceChangeAction> = None): Unit {
        synchronized(audioRoutingManagerImpl.availableDeviceChangeMutex) {
            if (let Some(v) <- callback) {
                let idx = indexOfCallback(audioRoutingManagerImpl.availableDeviceChangeCallbacks, v)
                if (idx >= 0) {
                    audioRoutingManagerImpl.availableDeviceChangeCallbacks.remove(at: idx)
                }
            } else {
                audioRoutingManagerImpl.availableDeviceChangeCallbacks.clear()
            }
        }
    }

    /**
     * Subscribes to prefer output device change events. When prefer device for target audio renderer info changes,
     * registered clients will receive the callback.
     *
     * @param { AudioRendererInfo } rendererInfo - Audio renderer information.
     * @param { Callback1Argument<AudioDeviceDescriptors> } callback - Callback used to obtain the changed prefer devices
     *     information.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onPreferOutputDeviceChangeForRendererInfo(rendererInfo: AudioRendererInfo,
        callback: Callback1Argument<AudioDeviceDescriptors>): Unit {
        synchronized(audioRoutingManagerImpl.preferOutputDeviceChangeMutex) {
            if (indexOfCallback(audioRoutingManagerImpl.preferOutputDeviceChangeCallbacks, callback) >= 0) {
                return
            }
            if (!audioRoutingManagerImpl.preferOutputDeviceChangeRegistered) {
                audioRoutingManagerImpl.registerPreferOutputDeviceChange(rendererInfo, dispatchPreferOutputDeviceChange)
            }
            audioRoutingManagerImpl.preferOutputDeviceChangeCallbacks.add(callback)
        }
    }

    /**
     * UnSubscribes to prefer output device change events.
     *
     * @param { Callback1Argument<AudioDeviceDescriptors> } [callback] - Callback used to obtain
     *     the changed prefer devices in subscribe.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func offPreferOutputDeviceChangeForRendererInfo(callback!: ?Callback1Argument<AudioDeviceDescriptors> = None): Unit {
        synchronized(audioRoutingManagerImpl.preferOutputDeviceChangeMutex) {
            if (let Some(v) <- callback) {
                let idx = indexOfCallback(audioRoutingManagerImpl.preferOutputDeviceChangeCallbacks, v)
                if (idx >= 0) {
                    audioRoutingManagerImpl.preferOutputDeviceChangeCallbacks.remove(at: idx)
                }
            } else {
                audioRoutingManagerImpl.preferOutputDeviceChangeCallbacks.clear()
            }
        }
    }

    /**
     * Obtains the available audio devices. This API returns the result synchronously.
     *
     * @param { DeviceUsage } deviceUsage - Audio device type (classified by usage).
     * @returns { AudioDeviceDescriptors } Device list.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func getAvailableDevices(deviceUsage: DeviceUsage): AudioDeviceDescriptors {
        var errorCode = SUCCESS_CODE
        let cDevices: CArrDeviceDescriptor
        unsafe { cDevices = FfiMMAARMGetAvailableDevices(getID(), UInt32(deviceUsage.getValue()), inout errorCode) }
        checkRet(errorCode, "[AudioRoutingManager] getAvailableDevices:")
        let inputDevices = cDevices.toAudioDeviceDescriptors()
        freeCArrDeviceDescriptor(cDevices)
        inputDevices
    }

    /**
     * Gets preferred input device for target audio capturer info.
     *
     * @param { AudioCapturerInfo } capturerInfo - Audio capturer information.
     * @returns { AudioDeviceDescriptors } Information about the input device with the highest priority.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func getPreferredInputDeviceForCapturerInfoSync(capturerInfo: AudioCapturerInfo): AudioDeviceDescriptors {
        var errorCode = SUCCESS_CODE
        let cDevices: CArrDeviceDescriptor
        unsafe {
            cDevices = FfiMMAARMGetPreferredInputDeviceForCapturerInfo(getID(),
                CAudioCapturerInfo(capturerInfo.capturerFlags, capturerInfo.source.getValue()), inout errorCode)
        }
        checkRet(errorCode, "[AudioRoutingManager] getPreferredInputDeviceForCapturerInfoSync:")
        let inputDevices = cDevices.toAudioDeviceDescriptors()
        freeCArrDeviceDescriptor(cDevices)
        inputDevices
    }

    /**
     * Obtains the output device with the highest priority based on the audio renderer information. This API returns the
     * result synchronously.
     *
     * @param { AudioRendererInfo } rendererInfo - Audio renderer information.
     * @returns { AudioDeviceDescriptors } Information about the output device with the highest priority.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func getPreferredOutputDeviceForRendererInfoSync(rendererInfo: AudioRendererInfo): AudioDeviceDescriptors {
        var errorCode = SUCCESS_CODE
        let cDevices: CArrDeviceDescriptor
        unsafe {
            cDevices = FfiMMAARMGetPreferredOutputDeviceForRendererInfo(getID(),
                CAudioRendererInfo(rendererInfo.usage.getValue(), rendererInfo.rendererFlags), inout errorCode)
        }
        checkRet(errorCode, "[AudioRoutingManager] getPreferredOutputDeviceForRendererInfoSync:")
        let inputDevices = cDevices.toAudioDeviceDescriptors()
        freeCArrDeviceDescriptor(cDevices)
        inputDevices
    }

    /**
     * Subscribes to preferred input device change events. When preferred device for target
     * audio capturer info changes, registered clients will receive the callback.
     *
     * @param { AudioCapturerInfo } capturerInfo - Audio capturer information.
     * @param { Callback1Argument<AudioDeviceDescriptors> } callback - Callback used to obtain the
     *     changed preferred devices information.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onPreferredInputDeviceChangeForCapturerInfo(capturerInfo: AudioCapturerInfo,
        callback: Callback1Argument<AudioDeviceDescriptors>): Unit {
        synchronized(audioRoutingManagerImpl.preferredInputDeviceChangeMutex) {
            if (indexOfCallback(audioRoutingManagerImpl.preferredInputDeviceChangeCallbacks, callback) >= 0) {
                return
            }
            if (!audioRoutingManagerImpl.preferredInputDeviceChangeRegistered) {
                audioRoutingManagerImpl.registerPreferredInputDeviceChange(capturerInfo, dispatchPreferredInputDeviceChange)
            }
            audioRoutingManagerImpl.preferredInputDeviceChangeCallbacks.add(callback)
        }
    }

    /**
     * Unsubscribes to preferred input device change events.
     *
     * @param { Callback1Argument<AudioDeviceDescriptors> } [callback] - Callback used to obtain
     *     the changed preferred devices in subscribe.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func offPreferredInputDeviceChangeForCapturerInfo(callback!: ?Callback1Argument<AudioDeviceDescriptors> = None): Unit {
        synchronized(audioRoutingManagerImpl.preferredInputDeviceChangeMutex) {
            if (let Some(v) <- callback) {
                let idx = indexOfCallback(audioRoutingManagerImpl.preferredInputDeviceChangeCallbacks, v)
                if (idx >= 0) {
                    audioRoutingManagerImpl.preferredInputDeviceChangeCallbacks.remove(at: idx)
                }
            } else {
                audioRoutingManagerImpl.preferredInputDeviceChangeCallbacks.clear()
            }
        }
    }

    private func dispatchDeviceChange(action: DeviceChangeAction): Unit {
        let callbacks = synchronized(audioRoutingManagerImpl.deviceChangeMutex) {
            audioRoutingManagerImpl.deviceChangeCallbacks.toArray()
        }
        for (caller in callbacks) {
            if (let Some(cb) <- (caller as Callback1Argument<DeviceChangeAction>)) {
                cb.invoke(None, action)
            }
        }
    }

    private func dispatchAvailableDeviceChange(action: DeviceChangeAction): Unit {
        let callbacks = synchronized(audioRoutingManagerImpl.availableDeviceChangeMutex) {
            audioRoutingManagerImpl.availableDeviceChangeCallbacks.toArray()
        }
        for (caller in callbacks) {
            if (let Some(cb) <- (caller as Callback1Argument<DeviceChangeAction>)) {
                cb.invoke(None, action)
            }
        }
    }

    private func dispatchPreferOutputDeviceChange(devices: AudioDeviceDescriptors): Unit {
        let callbacks = synchronized(audioRoutingManagerImpl.preferOutputDeviceChangeMutex) {
            audioRoutingManagerImpl.preferOutputDeviceChangeCallbacks.toArray()
        }
        for (caller in callbacks) {
            if (let Some(cb) <- (caller as Callback1Argument<AudioDeviceDescriptors>)) {
                cb.invoke(None, devices)
            }
        }
    }

    private func dispatchPreferredInputDeviceChange(devices: AudioDeviceDescriptors): Unit {
        let callbacks = synchronized(audioRoutingManagerImpl.preferredInputDeviceChangeMutex) {
            audioRoutingManagerImpl.preferredInputDeviceChangeCallbacks.toArray()
        }
        for (caller in callbacks) {
            if (let Some(cb) <- (caller as Callback1Argument<AudioDeviceDescriptors>)) {
                cb.invoke(None, devices)
            }
        }
    }
}

class AudioRoutingManagerImpl <: RemoteDataLite {
    let deviceChangeMutex = Mutex()
    let deviceChangeCallbacks = ArrayList<CallbackObject>()
    var deviceChangeRegistered = false
    let availableDeviceChangeMutex = Mutex()
    let availableDeviceChangeCallbacks = ArrayList<CallbackObject>()
    var availableDeviceChangeRegistered = false
    let preferOutputDeviceChangeMutex = Mutex()
    let preferOutputDeviceChangeCallbacks = ArrayList<CallbackObject>()
    var preferOutputDeviceChangeRegistered = false
    let preferredInputDeviceChangeMutex = Mutex()
    let preferredInputDeviceChangeCallbacks = ArrayList<CallbackObject>()
    var preferredInputDeviceChangeRegistered = false

    func registerPreferOutputDeviceChange(rendererInfo: AudioRendererInfo,
        dispatch: (AudioDeviceDescriptors) -> Unit): Unit {
        let wrapper = { devices: CArrDeviceDescriptor => dispatch(devices.toAudioDeviceDescriptors()) }
        let lambdaData = Callback1Param<CArrDeviceDescriptor, Unit>(wrapper)
        var errorCode = SUCCESS_CODE
        // 3: PREFERR_OUTPUT_DEVICE_CHANGE_FOR_RENDERER_INFO
        unsafe {
            FfiMMAARMOnWithRendererInfo(getID(), 3, lambdaData.getID(),
                CAudioRendererInfo(rendererInfo.usage.getValue(), rendererInfo.rendererFlags), inout errorCode)
        }
        checkRet(errorCode, "[AudioRoutingManager] onPreferOutputDeviceChangeForRendererInfo:")
        preferOutputDeviceChangeRegistered = true
    }

    func registerPreferredInputDeviceChange(capturerInfo: AudioCapturerInfo,
        dispatch: (AudioDeviceDescriptors) -> Unit): Unit {
        let wrapper = { devices: CArrDeviceDescriptor => dispatch(devices.toAudioDeviceDescriptors()) }
        let lambdaData = Callback1Param<CArrDeviceDescriptor, Unit>(wrapper)
        var errorCode = SUCCESS_CODE
        // 2: PREFERRED_INPUT_DEVICE_CHANGE_FOR_CAPTURER_INFO
        unsafe {
            FfiMMAARMOnWithCapturerInfo(getID(), 2, lambdaData.getID(),
                CAudioCapturerInfo(capturerInfo.capturerFlags, capturerInfo.source.getValue()), inout errorCode)
        }
        checkRet(errorCode, "[AudioRoutingManager] onPreferredInputDeviceChangeForCapturerInfo:")
        preferredInputDeviceChangeRegistered = true
    }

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
