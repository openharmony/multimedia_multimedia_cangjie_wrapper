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

import ohos.array_buffer.ArrayBuffer
import ohos.labels.APILevel
import ohos.business_exception.AsyncCallback
import ohos.callback_invoke.{Callback1Argument, Callback1ArgumentWithReturn}

/**
 * This interface provides APIs for audio capture.
 *
 * Before calling any API in AudioCapturer, you must use
 * createAudioCapturer
 * to create an AudioCapturer instance.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Capturer"
]
public class AudioCapturer {
    private init() {}

    /**
     * Audio capturer state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public prop state: AudioState {
        get() {
            return AudioState.StateInvalid
        }
    }
    /**
     * Obtains the audio capturer information. This API returns the result synchronously.
     *
     * @returns { AudioCapturerInfo } Audio capturer information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func getCapturerInfoSync(): AudioCapturerInfo { AudioCapturerInfo(SourceType.SourceTypeMic, 0) }
    /**
     * Obtains the stream information of this audio capturer. This API returns the result synchronously.
     *
     * @returns { AudioStreamInfo } Stream information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func getStreamInfoSync(): AudioStreamInfo { createMockStreamInfo() }
    /**
     * Obtains the stream ID of this audio capturer. This API returns the result synchronously.
     *
     * @returns { UInt32 } Stream ID.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func getAudioStreamIdSync(): UInt32 { 0 }
    /**
     * Starts this audio capturer to start capturing audio data. This API uses an asynchronous callback to return the
     * result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800301 - Reported through the callback if starting the audio capturer fails due to
     *     a state error, focus preemption failure, or a system error. See the system logs for details.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func start(_: AsyncCallback<Unit>): Unit {}
    /**
     * Obtains the timestamp and position information of an input audio stream. This API returns the result
     * synchronously.
     *
     * @returns { AudioTimestampInfo } Information about the timestamp and position information.
     * @throws { BusinessException } 6800103 - State error. Operation is not permitted at current state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func getAudioTimestampInfoSync(): AudioTimestampInfo { AudioTimestampInfo() }
    /**
     * Stops this audio capturer, ceasing the input audio stream. This API uses an asynchronous callback to return the
     * result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800301 - Reported through the callback if the audio capturer cannot be stopped.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func stop(_: AsyncCallback<Unit>): Unit {}
    /**
     * Releases this audio capturer. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800301 - Reported through the callback if the audio capturer cannot be released.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func release(_: AsyncCallback<Unit>): Unit {}
    /**
     * Obtains a reasonable minimum buffer size in bytes for capturing. This API returns the result synchronously.
     *
     * @returns { UInt32 } Buffer size, in bytes.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func getBufferSizeSync(): UInt32 { 0 }
    /**
     * Obtains the number of overflow audio frames in the audio stream that is being captured. This API returns the
     * result synchronously.
     *
     * @returns { UInt32 } Number of overflow audio frames.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func getOverflowCountSync(): UInt32 { 0 }
    /**
     * Obtains the information of the current input devices. This API returns the result synchronously.
     *
     * @returns { AudioDeviceDescriptors } An array of the audio device descriptors.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func getCurrentInputDevices(): AudioDeviceDescriptors { [] }
    /**
     * Obtains the configuration changes of the current audio capturer. This API returns the result synchronously.
     *
     * @returns { AudioCapturerChangeInfo } Configuration changes of the audio capturer.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func getCurrentAudioCapturerChangeInfo(): AudioCapturerChangeInfo { AudioCapturerChangeInfo() }
    /**
     * Subscribes to mark reached events. When the number of frames captured reaches the value of the frame parameter,
     * the callback is invoked.
     *
     * @param { Int64 } frame - Number of frames to trigger the event. The value must be greater than 0.
     * @param { Callback1Argument<Int64> } callback - Callback invoked when the event is triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func onMarkReach(_: Int64, _: Callback1Argument<Int64>): Unit {}
    /**
     * Unsubscribes from the mark reached events.
     *
     * @param { Callback1Argument<Int64> } [callback] - Callback invoked when the event is triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func offMarkReach(callback!: ?Callback1Argument<Int64> = None): Unit { let _ = callback }
    /**
     * Subscribes to period reached events. When the period of frame capturing reaches the value of frame parameter,
     * the callback is invoked.
     *
     * @param { Int64 } frame - Period during which frame capturing is listened. The value must be greater than 0.
     * @param { Callback1Argument<Int64> } callback - Callback invoked when the event is triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func onPeriodReach(_: Int64, _: Callback1Argument<Int64>): Unit {}
    /**
     * Unsubscribes from period reached events.
     *
     * @param { Callback1Argument<Int64> } [callback] - Callback invoked when the event is triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func offPeriodReach(callback!: ?Callback1Argument<Int64> = None): Unit { let _ = callback }
    /**
     * Subscribes audio state change event callback.
     *
     * @param { Callback1Argument<AudioState> } callback - Callback used to listen for the audio state change event.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func onStateChange(_: Callback1Argument<AudioState>): Unit {}
    /**
     * Unsubscribes audio state change event callback.
     *
     * @param { Callback1Argument<AudioState> } [callback] - Callback used to listen for the audio state change event.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func offStateChange(callback!: ?Callback1Argument<AudioState> = None): Unit { let _ = callback }
    /**
     * Listens for audio interrupt events. This method uses a callback to get interrupt events. The interrupt event is
     * triggered when audio recording is interrupted.
     *
     * @param { Callback1Argument<InterruptEvent> } callback - Callback used to listen for interrupt callback.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt",
        throwexception: true
    ]
    public func onAudioInterrupt(_: Callback1Argument<InterruptEvent>): Unit {}
    /**
     * Unsubscribes from the audio interruption event. This API uses an asynchronous callback to return the result.
     *
     * @param { Callback1Argument<InterruptEvent> } [callback] - Callback used to return the event information.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt",
        throwexception: true
    ]
    public func offAudioInterrupt(callback!: ?Callback1Argument<InterruptEvent> = None): Unit { let _ = callback }
    /**
     * Subscribes input device change event callback.
     * The event is triggered when input device change for this stream.
     *
     * @param { Callback1Argument<AudioDeviceDescriptors> } callback - Callback used to listen device change event.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onInputDeviceChange(_: Callback1Argument<AudioDeviceDescriptors>): Unit {}
    /**
     * Unsubscribes input device change event callback.
     *
     * @param { Callback1Argument<AudioDeviceDescriptors> } [callback] - Callback used in subscribe.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func offInputDeviceChange(callback!: ?Callback1Argument<AudioDeviceDescriptors> = None): Unit { let _ = callback }
    /**
     * Subscribes audio capturer info change event callback.
     * The event is triggered when input device change for this stream.
     *
     * @param { Callback1Argument<AudioCapturerChangeInfo> } callback - Callback used to listen device change event.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func onAudioCapturerChange(_: Callback1Argument<AudioCapturerChangeInfo>): Unit {}
    /**
     * Unsubscribes audio capturer info change event callback.
     *
     * @param { Callback1Argument<AudioCapturerChangeInfo> } [callback] - Callback used in subscribe.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func offAudioCapturerChange(callback!: ?Callback1Argument<AudioCapturerChangeInfo> = None): Unit { let _ = callback }
    /**
     * Subscribes to the audio data read event. The event is triggered when the audio buffer is available for reading
     * more data.
     *
     * @param { Callback1Argument<ArrayBuffer> } callback - Callback with the buffer to read.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func onReadData(_: Callback1Argument<ArrayBuffer>): Unit {}
    /**
     * Unsubscribes from the audio data read event.
     *
     * @param { Callback1Argument<ArrayBuffer> } [callback] - Callback used in subscribe.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func offReadData(callback!: ?Callback1Argument<ArrayBuffer> = None): Unit { let _ = callback }
}


/**
 * Describes the audio capturer change event.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Capturer"
]
public class AudioCapturerChangeInfo {
    init() {}

    /**
     * Unique ID of an audio stream.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public prop streamId: Int32 {
        get() {
            return 0
        }
    }
    /**
     * Audio capturer information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public prop capturerInfo: AudioCapturerInfo {
        get() {
            return AudioCapturerInfo(SourceType.SourceTypeMic, 0)
        }
    }
    /**
     * Audio device information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public prop deviceDescriptors: AudioDeviceDescriptors {
        get() {
            return []
        }
    }
    /**
     * Whether the audio capturer is muted. **true** if muted, **false** otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public prop muted: ?Bool {
        get() {
            return None
        }
    }
}


/**
 * Describes audio capturer information.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioCapturerInfo {
    /**
     * Describes audio capturer information.
     *
     * @param { SourceType } source - Audio source type.
     * @param { Int32 } capturerFlags - Flags that control the capturer behavior. Set this parameter to **0**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public init(_: SourceType, _: Int32) {}
    /**
     * Audio source type.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop source: SourceType {
        get() {
            return SourceType.SourceTypeMic
        }
        set(_) {}
    }
    /**
     * Flags that control the capturer behavior.
     *
     * Set this parameter to **0**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop capturerFlags: Int32 {
        get() {
            return 0
        }
        set(_) {}
    }
}


/**
 * Describes audio capturer configurations.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Capturer"
]
public class AudioCapturerOptions {
    /**
     * Describes audio capturer configurations.
     *
     * @param { AudioCapturerInfo } capturerInfo - Audio capturer information.
     * @param { AudioStreamInfo } streamInfo - Audio stream information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public init(_: AudioCapturerInfo, _: AudioStreamInfo) {}
    /**
     * Audio stream information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public mut prop streamInfo: AudioStreamInfo {
        get() {
            return createMockStreamInfo()
        }
        set(_) {}
    }
    /**
     * Audio capturer information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public mut prop capturerInfo: AudioCapturerInfo {
        get() {
            return AudioCapturerInfo(SourceType.SourceTypeMic, 0)
        }
        set(_) {}
    }
}


/**
 * Describes an audio device.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public class AudioDeviceDescriptor {
    private init() {}

    /**
     * Device type.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop deviceType: DeviceType {
        get() {
            return DeviceType.Invalid
        }
    }
    /**
     * Audio device id.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop id: Int32 {
        get() {
            return 0
        }
    }
    /**
     * Device name.
     *
     * For a Bluetooth device, you must request the ohos.permission.USE_BLUETOOTH permission.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop name: String {
        get() {
            return ""
        }
    }
    /**
     * Static MAC address of the device.
     *
     * For a Bluetooth device, you must request the ohos.permission.USE_BLUETOOTH permission.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop address: String {
        get() {
            return ""
        }
    }
    /**
     * Device role.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop deviceRole: DeviceRole {
        get() {
            return DeviceRole.InputDevice
        }
    }
    /**
     * Supported sampling rates.
     *
     * SystemCapability.Multimedia.Audio.Device
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop sampleRates: Array<Int32> {
        get() {
            return []
        }
    }
    /**
     * Number of channels supported.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop channelCounts: Array<Int32> {
        get() {
            return []
        }
    }
    /**
     * Supported channel masks.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop channelMasks: Array<Int32> {
        get() {
            return []
        }
    }
    /**
     * Display name of the device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop displayName: String {
        get() {
            return ""
        }
    }
    /**
     * Supported encoding types.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public prop encodingTypes: ?Array<AudioEncodingType> {
        get() {
            return None
        }
    }
}


/**
 * This interface implements audio volume and device management.
 *
 * Before calling any API in AudioManager, you must use
 * getAudioManager to obtain an AudioManager instance.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioManager {
    init() {}

    /**
     * Subscribes to audio scene change events. When system changes communication scene status, registered clients
     * will receive the callback.
     *
     * @param { Callback1Argument<AudioScene> } callback - Callback used to obtain the latest audio scene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    public func onAudioSceneChange(_: Callback1Argument<AudioScene>): Unit {}
    /**
     * Unsubscribes to audio scene change events.
     *
     * @param { Callback1Argument<AudioScene> } [callback] - Callback used in subscription.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    public func offAudioSceneChange(callback!: ?Callback1Argument<AudioScene> = None): Unit { let _ = callback }
    /**
     * Obtains an AudioVolumeManager instance.
     *
     * @returns { AudioVolumeManager } AudioVolumeManager instance.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    public func getVolumeManager(): AudioVolumeManager { AudioVolumeManager() }
    /**
     * Obtains an AudioRoutingManager instance.
     *
     * @returns { AudioRoutingManager } AudioRoutingManager instance.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func getRoutingManager(): AudioRoutingManager { AudioRoutingManager() }
    /**
     * Obtains an AudioSessionManager instance.
     *
     * @returns { AudioSessionManager } AudioSessionManager instance.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func getSessionManager(): AudioSessionManager { AudioSessionManager() }
    /**
     * Obtains an AudioStreamManager instance.
     *
     * @returns { AudioStreamManager } AudioStreamManager instance.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func getStreamManager(): AudioStreamManager { AudioStreamManager() }
    /**
     * Obtains the audio scene. This API returns the result synchronously.
     *
     * @returns { AudioScene } Audio scene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    public func getAudioSceneSync(): AudioScene { AudioScene.AudioSceneDefault }
}


/**
 * Describes the information about the audio stream timestamp and the current data frame position.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioTimestampInfo {
    init() {}

    /**
     * Position of the current data frame for playback or recording.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public prop framePos: Int64 {
        get() {
            return 0
        }
    }
    /**
     * Timestamp corresponding to the current data frame position during playback or recording, in nanoseconds.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public prop timestamp: Int64 {
        get() {
            return 0
        }
    }
}


/**
 * This interface provides APIs for audio rendering.
 *
 * Before calling any API in AudioRenderer, you must use
 * createAudioRenderer
 * to create an AudioRenderer instance.
 *
 * > **NOTE**
 * >
 * > - The initial APIs of this interface are supported since API version 8.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public class AudioRenderer {
    private init() {}

    /**
     * Audio renderer state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public prop state: AudioState {
        get() {
            return AudioState.StateInvalid
        }
    }
    /**
     * Obtains the information about this audio renderer. This API returns the result synchronously.
     *
     * @returns { AudioRendererInfo } Audio renderer information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getRendererInfoSync(): AudioRendererInfo { AudioRendererInfo(StreamUsage.StreamUsageUnknown, 0) }
    /**
     * Obtains the stream information of this audio renderer. This API returns the result synchronously.
     *
     * @returns { AudioStreamInfo } Stream information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getStreamInfoSync(): AudioStreamInfo { createMockStreamInfo() }
    /**
     * Obtains the stream ID of this audio renderer. This API returns the result synchronously.
     *
     * @returns { UInt32 } Stream ID.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getAudioStreamIdSync(): UInt32 { 0 }
    /**
     * Obtains the audio effect mode in use. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<AudioEffectMode> } callback - Callback used to return the result. If the operation is
     *     successful, **err** is **undefined** and **data** is the audio effect mode obtained; otherwise, **err** is an
     *     error object.
     * @throws { BusinessException } 6800301 - Reported through the callback if the renderer instance is unavailable.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func getAudioEffectMode(_: AsyncCallback<AudioEffectMode>): Unit {}
    /**
     * Sets an audio effect mode. This API uses an asynchronous callback to return the result.
     *
     * @param { AudioEffectMode } mode - Audio effect mode to set.
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func setAudioEffectMode(_: AudioEffectMode, _: AsyncCallback<Unit>): Unit {}
    /**
     * Starts this audio renderer. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800301 - Reported through the callback if starting the audio renderer fails due to
     *     a state error, focus preemption failure, or a system error. See the system logs for details.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func start(_: AsyncCallback<Unit>): Unit {}
    /**
     * Obtains the timestamp and position information of an output audio stream. It adapts to the speed adjustment
     * interface. This API returns the result synchronously.
     *
     * This information is commonly used for audio and video synchronization.
     *
     * Note that when the actual playback position (**framePosition**) is 0, the timestamp remains fixed until the
     * stream begins to play. The playback position is also reset when **Flush** is called.
     *
     * Additionally, changes in the audio stream route, such as switching devices or output types, will reset the
     * playback position, whereas the timestamp keeps increasing. You are advised to call this API to obtain the
     * corresponding value only when the actual playback position and timestamp are stable. This API adapts to the
     * speed adjustment interface. For example, if the playback speed is set to 2x, the rate at which the playback
     * position increases is also twice the normal speed.
     *
     * @returns { AudioTimestampInfo } Information about the audio stream timestamp and the current data frame position.
     * @throws { BusinessException } 6800103 - State error. Operation is not permitted at current state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func getAudioTimestampInfoSync(): AudioTimestampInfo { AudioTimestampInfo() }
    /**
     * Drains the playback buffer. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800301 - Reported through the callback if draining the renderer buffer fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func drain(_: AsyncCallback<Unit>): Unit {}
    /**
     * Flushes the buffer. This API is available when AudioState is
     * **STATE_RUNNING**, **STATE_PAUSED**, or **STATE_STOPPED**. This API uses an asynchronous callback to return the
     * result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800103 - State error. Operation is not permitted at current state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func flush(_: AsyncCallback<Unit>): Unit {}
    /**
     * Pauses this audio renderer. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800301 - Reported through the callback if the audio renderer cannot be paused.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func pause(_: AsyncCallback<Unit>): Unit {}
    /**
     * Stops this audio renderer. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800301 - Reported through the callback if the audio renderer cannot be stopped.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func stop(_: AsyncCallback<Unit>): Unit {}
    /**
     * Releases the renderer. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800301 - Reported through the callback if the audio renderer cannot be released.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func release(_: AsyncCallback<Unit>): Unit {}
    /**
     * Obtains a reasonable minimum buffer size in bytes for rendering. This API returns the result synchronously.
     *
     * @returns { UInt32 } Buffer size, in bytes.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getBufferSizeSync(): UInt32 { 0 }
    /**
     * Sets the playback speed.
     *
     * @param { Float64 } speed - Playback rate, which ranges from 0.25 to 4.0.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func setSpeed(_: Float64): Unit {}
    /**
     * Obtains the playback speed.
     *
     * @returns { Float64 } Playback rate, which ranges from 0.25 to 4.0.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getSpeed(): Float64 { 1.0 }
    /**
     * Sets the audio interruption mode for the application. This API returns the result synchronously.
     *
     * @param { InterruptMode } mode - Audio interruption mode.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt",
        throwexception: true
    ]
    public func setInterruptModeSync(_: InterruptMode): Unit {}
    /**
     * Sets the volume for the audio stream. This API uses an asynchronous callback to return the result.
     *
     * @param { Float64 } volume - Volume to set, which is in the range [0.0, 1.0].
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800104 - Reported through the callback if the volume is less than 0.0 or greater
     *     than 1.0.
     * @throws { BusinessException } 6800301 - Reported through the callback if the audio renderer cannot set the
     *     volume.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func setVolume(_: Float64, _: AsyncCallback<Unit>): Unit {}
    /**
     * Obtains the volume of the audio stream. This API returns the result synchronously.
     *
     * @returns { Float64 } Volume, in the range [0.0, 1.0].
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getVolume(): Float64 { 0.0 }
    /**
     * Sets a volume ramp. This API returns the result synchronously.
     *
     * @param { Float64 } volume - Target volume, within the range [0.0, 1.0].
     * @param { Int32 } duration - Time range during which the ramp applies, in ms.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func setVolumeWithRamp(_: Float64, _: Int32): Unit {}
    /**
     * Obtains the minimum volume of the audio stream. This API returns the result synchronously.
     *
     * @returns { Float64 } Minimum volume of the audio stream, which ranges from 0.0 to 1.0.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getMinStreamVolumeSync(): Float64 { 0.0 }
    /**
     * Obtains the maximum volume of the audio stream. This API returns the result synchronously.
     *
     * @returns { Float64 } Maximum volume of the audio stream, which ranges from 0.0 to 1.0.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getMaxStreamVolumeSync(): Float64 { 0.0 }
    /**
     * Obtains the number of underflow audio frames in the audio stream that is being played. This API returns the
     * result synchronously.
     *
     * @returns { UInt32 } Number of underflow audio frames.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getUnderflowCountSync(): UInt32 { 0 }
    /**
     * Obtains the output device information of the audio stream. This API returns the result synchronously.
     *
     * @returns { AudioDeviceDescriptors } Output device information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func getCurrentOutputDevicesSync(): AudioDeviceDescriptors { [] }
    /**
     * Sets the audio channel blending mode. This API returns the result synchronously.
     *
     * @param { ChannelBlendMode } mode - Audio channel blending mode.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     * @throws { BusinessException } 6800103 - State error. Operation is not permitted at current state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func setChannelBlendMode(_: ChannelBlendMode): Unit {}
    /**
     * Sets the silent mode in concurrent playback for the audio stream.
     *
     * If the silent mode in concurrent playback is enabled, the system mutes the audio stream and does not interrupt
     * other audio streams. If the silent mode in concurrent playback is disabled, the audio stream can gain focus based
     * on the system focus strategy.
     *
     * @param { Bool } on - Whether to enable or disable the silent mode in concurrent playback for the audio stream.
     *     **true** to enable, **false** otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func setSilentModeAndMixWithOthers(_: Bool): Unit {}
    /**
     * Obtains the silent mode in concurrent playback for the audio stream.
     *
     * @returns { Bool } Enabled status of the silent mode in concurrent playback. **true** if enabled, **false**
     *     otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getSilentModeAndMixWithOthers(): Bool { false }
    /**
     * Temporarily changes the current audio device. This API uses an asynchronous callback to return the result.
     * This function applies on audiorenderers whose StreamUsage are
     * STREAM_USAGE_VOICE_COMMUNICATION/STREAM_USAGE_VIDEO_COMMUNICATION/STREAM_USAGE_VOICE_MESSAGE.
     * Setting the device will only takes effect if no other accessory such as headphones are in use
     *
     * @param { DeviceType } deviceType - the available deviceTypes are
     *                                    EARPIECE: Built-in earpiece
     *                                    SPEAKER: Built-in speaker
     *                                    DEFAULT: System default output device
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     * @throws { BusinessException } 6800103 - State error. Operation is not permitted at current state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func setDefaultOutputDevice(_: DeviceType, _: AsyncCallback<Unit>): Unit {}
    /**
     * Listens for audio interrupt events. This method uses a callback to get interrupt events. The interrupt event is
     * triggered when audio playback is interrupted.
     *
     * @param { Callback1Argument<InterruptEvent> } callback - Callback used to listen for interrupt callback.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt",
        throwexception: true
    ]
    public func onAudioInterrupt(_: Callback1Argument<InterruptEvent>): Unit {}
    /**
     * Unsubscribes audio interrupt events.
     *
     * @param { Callback1Argument<InterruptEvent> } [callback] - Callback used to listen for interrupt callback.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt",
        throwexception: true
    ]
    public func offAudioInterrupt(callback!: ?Callback1Argument<InterruptEvent> = None): Unit { let _ = callback }
    /**
     * Subscribes to mark reached events. When the number of frames rendered reaches the value of the frame parameter,
     * the callback is invoked.
     *
     * @param { Int64 } frame - Number of frames to trigger the event. The value must be greater than 0.
     * @param { Callback1Argument<Int64> } callback - Callback invoked when the event is triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func onMarkReach(_: Int64, _: Callback1Argument<Int64>): Unit {}
    /**
     * Unsubscribes from mark reached events.
     *
     * @param { Callback1Argument<Int64> } [callback] - Callback invoked when the event is triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func offMarkReach(callback!: ?Callback1Argument<Int64> = None): Unit { let _ = callback }
    /**
     * Subscribes to period reached events. When the period of frame rendering reaches the value of frame parameter,
     * the callback is invoked.
     *
     * @param { Int64 } frame - Period during which frame rendering is listened. The value must be greater than 0.
     * @param { Callback1Argument<Int64> } callback - Callback invoked when the event is triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func onPeriodReach(_: Int64, _: Callback1Argument<Int64>): Unit {}
    /**
     * Unsubscribes from period reached events.
     *
     * @param { Callback1Argument<Int64> } [callback] - Callback invoked when the event is triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func offPeriodReach(callback!: ?Callback1Argument<Int64> = None): Unit { let _ = callback }
    /**
     * Subscribes audio renderer state change event callback.
     *
     * @param { Callback1Argument<AudioState> } callback - Callback invoked when state change.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func onStateChange(_: Callback1Argument<AudioState>): Unit {}
    /**
     * Unsubscribes audio state change event callback.
     *
     * @param { Callback1Argument<AudioState> } [callback] - Callback invoked when state change.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func offStateChange(callback!: ?Callback1Argument<AudioState> = None): Unit { let _ = callback }
    /**
     * Subscribes output device change event callback.
     * The event is triggered when output device change for this stream.
     *
     * @param { Callback1Argument<AudioDeviceDescriptors> } callback - Callback used to listen device change event.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onOutputDeviceChange(_: Callback1Argument<AudioDeviceDescriptors>): Unit {}
    /**
     * Subscribes output device change event callback.
     * The event is triggered when output device change for this stream.
     *
     * @param { Callback1Argument<AudioStreamDeviceChangeInfo> } callback - Callback used to listen device change event.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onOutputDeviceChangeWithInfo(_: Callback1Argument<AudioStreamDeviceChangeInfo>): Unit {}
    /**
     * Unsubscribes output device change event callback.
     *
     * @param { Callback1Argument<AudioDeviceDescriptors> } [callback] - Callback used in subscribe.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func offOutputDeviceChange(callback!: ?Callback1Argument<AudioDeviceDescriptors> = None): Unit { let _ = callback }
    /**
     * Unsubscribes output device change event callback.
     *
     * @param { Callback1Argument<AudioStreamDeviceChangeInfo> } [callback] - Callback used in subscribe.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func offOutputDeviceChangeWithInfo(callback!: ?Callback1Argument<AudioStreamDeviceChangeInfo> = None): Unit { let _ = callback }
    /**
     * Subscribes to the audio data write event. The event is triggered when the audio buffer is available for writing
     * more data.
     *
     * @param { AudioRendererWriteDataCallback } callback - Audio renderer write data callback.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func onWriteData(_: AudioRendererWriteDataCallback): Unit {}
    /**
     * Unsubscribes from the audio data write event.
     *
     * @param { AudioRendererWriteDataCallback } [callback] - Audio renderer write data callback.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func offWriteData(callback!: ?AudioRendererWriteDataCallback = None): Unit { let _ = callback }
}


/**
 * Describes the audio renderer change event.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public class AudioRendererChangeInfo {
    private init() {}

    /**
     * Unique ID of an audio stream.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public prop streamId: Int32 {
        get() {
            return 0
        }
    }
    /**
     * Audio renderer information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public prop rendererInfo: AudioRendererInfo {
        get() {
            return AudioRendererInfo(StreamUsage.StreamUsageUnknown, 0)
        }
    }
    /**
     * Audio device description.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public prop deviceDescriptors: AudioDeviceDescriptors {
        get() {
            return []
        }
    }
}


/**
 * Describes audio renderer information.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioRendererInfo {
    /**
     * Describes audio renderer information.
     *
     * @param { StreamUsage } usage - Audio stream usage.
     * @param { Int32 } rendererFlags - Flags that control the renderer behavior. Set this parameter to **0**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public init(_: StreamUsage, _: Int32) {}
    /**
     * Audio stream usage.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop usage: StreamUsage {
        get() {
            return StreamUsage.StreamUsageUnknown
        }
        set(_) {}
    }
    /**
     * Flags that control the renderer behavior.
     *
     * Set this parameter to **0**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop rendererFlags: Int32 {
        get() {
            return 0
        }
        set(_) {}
    }
}


/**
 * Describes audio renderer configurations.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public class AudioRendererOptions {
    /**
     * Describes audio renderer configurations.
     *
     * @param { AudioRendererInfo } rendererInfo - Describes audio renderer information.
     * @param { AudioStreamInfo } streamInfo - Describes audio stream information.
     * @param { ?AudioPrivacyType } [privacyType] - Whether the audio stream can be recorded by other applications.
     *     The default value is **0**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public init(_: AudioRendererInfo, _: AudioStreamInfo, privacyType!: ?AudioPrivacyType = None) { let _ = privacyType }
    /**
     * Describes audio stream information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public mut prop streamInfo: AudioStreamInfo {
        get() {
            return createMockStreamInfo()
        }
        set(_) {}
    }
    /**
     * Describes audio renderer information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public mut prop rendererInfo: AudioRendererInfo {
        get() {
            return AudioRendererInfo(StreamUsage.StreamUsageUnknown, 0)
        }
        set(_) {}
    }
    /**
     * Whether the audio stream can be recorded by other applications. The default value is **0**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.PlaybackCapture"
    ]
    public mut prop privacyType: AudioPrivacyType {
        get() {
            return AudioPrivacyType.PrivacyTypePublic
        }
        set(_) {}
    }
}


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
    init() {}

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
    public func getDevicesSync(_: DeviceFlag): AudioDeviceDescriptors { [] }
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
    public func onDeviceChange(_: DeviceFlag, _: Callback1Argument<DeviceChangeAction>): Unit {}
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
    public func offDeviceChange(callback!: ?Callback1Argument<DeviceChangeAction> = None): Unit { let _ = callback }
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
    public func onAvailableDeviceChange(_: DeviceUsage, _: Callback1Argument<DeviceChangeAction>): Unit {}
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
    public func offAvailableDeviceChange(callback!: ?Callback1Argument<DeviceChangeAction> = None): Unit { let _ = callback }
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
    public func onPreferOutputDeviceChangeForRendererInfo(_: AudioRendererInfo, _: Callback1Argument<AudioDeviceDescriptors>): Unit {}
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
    public func offPreferOutputDeviceChangeForRendererInfo(callback!: ?Callback1Argument<AudioDeviceDescriptors> = None): Unit { let _ = callback }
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
    public func getAvailableDevices(_: DeviceUsage): AudioDeviceDescriptors { [] }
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
    public func getPreferredInputDeviceForCapturerInfoSync(_: AudioCapturerInfo): AudioDeviceDescriptors { [] }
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
    public func getPreferredOutputDeviceForRendererInfoSync(_: AudioRendererInfo): AudioDeviceDescriptors { [] }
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
    public func onPreferredInputDeviceChangeForCapturerInfo(_: AudioCapturerInfo, _: Callback1Argument<AudioDeviceDescriptors>): Unit {}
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
    public func offPreferredInputDeviceChangeForCapturerInfo(callback!: ?Callback1Argument<AudioDeviceDescriptors> = None): Unit { let _ = callback }
}


/**
 * Describes the event indicating that an audio session is deactivated.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioSessionDeactivatedEvent {
    private init() {}

    /**
     * Reason for deactivating an audio session.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop reason: AudioSessionDeactivatedReason {
        get() {
            return AudioSessionDeactivatedReason.DeactivatedLowerPriority
        }
        set(_) {}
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
    init() {}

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
    public func activateAudioSession(_: AudioSessionStrategy, _: AsyncCallback<Unit>): Unit {}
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
    public func deactivateAudioSession(_: AsyncCallback<Unit>): Unit {}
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
    public func isAudioSessionActivated(): Bool { false }
    /**
     * Listens for audio session deactivated event. When the audio session is deactivated,
     * registered clients will receive the callback.
     *
     * @param { Callback1Argument<AudioSessionDeactivatedEvent> } callback -
     *     Callback invoked for the audio session deactivated event. [since 23]
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core",
        throwexception: true
    ]
    public func onAudioSessionDeactivated(_: Callback1Argument<AudioSessionDeactivatedEvent>): Unit {}
    /**
     * Unsubscribes to audio session deactivated event.
     *
     * @param { Callback1Argument<AudioSessionDeactivatedEvent> } [callback] - Callback invoked for
     *     the audio session deactivated event. [since 23]
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core",
        throwexception: true
    ]
    public func offAudioSessionDeactivated(callback!: ?Callback1Argument<AudioSessionDeactivatedEvent> = None): Unit { let _ = callback }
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
    public func onAvailableDeviceChange(_: DeviceUsage, _: Callback1Argument<DeviceChangeAction>): Unit {}
    /**
     * Unsubscribes to available device change events.
     *
     * @param { Callback1Argument<DeviceChangeAction> } [callback] - Callback used in subscribe.
     * @throws { BusinessException } 6800301 - System error. An unexpected error occurred in audio system.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func offAvailableDeviceChange(callback!: ?Callback1Argument<DeviceChangeAction> = None): Unit { let _ = callback }
}


/**
 * Describes an audio session strategy.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioSessionStrategy {
    /**
     * Describes an audio session strategy.
     *
     * @param { AudioConcurrencyMode } concurrencyMode - Audio concurrency mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public init(_: AudioConcurrencyMode) {}
    /**
     * Audio concurrency mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop concurrencyMode: AudioConcurrencyMode {
        get() {
            return AudioConcurrencyMode.ConcurrencyDefault
        }
        set(_) {}
    }
}


/**
 * Describes the event received by the application when the audio stream device is changed.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public class AudioStreamDeviceChangeInfo {
    private init() {}

    /**
     * Audio device descriptors after change.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public mut prop devices: AudioDeviceDescriptors {
        get() {
            return []
        }
        set(_) {}
    }
    /**
     * Audio stream device change reason.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public mut prop changeReason: AudioStreamDeviceChangeReason {
        get() {
            return AudioStreamDeviceChangeReason.ReasonUnknown
        }
        set(_) {}
    }
}


/**
 * Describes audio stream information.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioStreamInfo {
    /**
     * Describes audio stream information.
     *
     * @param { AudioChannel } channels - Number of audio channels.
     * @param { AudioEncodingType } encodingType - Audio encoding type.
     * @param { AudioSampleFormat } sampleFormat - Audio sample format.
     * @param { AudioSamplingRate } samplingRate - Audio sampling rate.
     * @param { ?AudioChannelLayout } [channelLayout] - Audio channel layout. The default value is **0x0**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public init(_: AudioChannel, _: AudioEncodingType, _: AudioSampleFormat, _: AudioSamplingRate, channelLayout!: ?AudioChannelLayout = None) { let _ = channelLayout }
    /**
     * Audio sampling rate.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop samplingRate: AudioSamplingRate {
        get() {
            return AudioSamplingRate.SampleRate48000
        }
        set(_) {}
    }
    /**
     * Number of audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop channels: AudioChannel {
        get() {
            return AudioChannel.Channel1
        }
        set(_) {}
    }
    /**
     * Audio sample format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop sampleFormat: AudioSampleFormat {
        get() {
            return AudioSampleFormat.SampleFormatS16le
        }
        set(_) {}
    }
    /**
     * Audio encoding type.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop encodingType: AudioEncodingType {
        get() {
            return AudioEncodingType.EncodingTypeRaw
        }
        set(_) {}
    }
    /**
     * Audio channel layout. The default value is **0x0**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop channelLayout: AudioChannelLayout {
        get() {
            return AudioChannelLayout.ChLayoutUnknown
        }
        set(_) {}
    }
}


/**
 * This interface implements audio stream management.
 *
 * Before calling any API in AudioStreamManager, you must use
 * getStreamManager to obtain an
 * AudioStreamManager instance.
 *
 * > **NOTE**
 * >
 * > - The initial APIs of this interface are supported since API version 9.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioStreamManager {
    init() {}

    /**
     * Obtains the information about this audio renderer. This API returns the result synchronously.
     *
     * > **NOTE**
     * >
     * > The audio renderer information returned by this API may include internal audio playback streams, such as
     * > cellular calls and ultrasonic streams.
     *
     * @returns { AudioRendererChangeInfoArray } Audio renderer information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getCurrentAudioRendererInfoArraySync(): AudioRendererChangeInfoArray { [] }
    /**
     * Obtains the information about this audio capturer. This API returns the result synchronously.
     *
     * > **NOTE**
     * >
     * > The audio capturer information returned by this API may include internal audio recording streams, such as voice
     * > wakeup and cellular calls.
     *
     * @returns { AudioCapturerChangeInfoArray } Audio capturer information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func getCurrentAudioCapturerInfoArraySync(): AudioCapturerChangeInfoArray { [] }
    /**
     * Obtains information about the audio effect mode in use. This API returns the result synchronously.
     *
     * @param { StreamUsage } usage - Audio stream usage.
     * @returns { AudioEffectInfoArray } Information about the audio effect mode.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func getAudioEffectInfoArraySync(_: StreamUsage): AudioEffectInfoArray { [] }
    /**
     * Listens for audio renderer change events. When there is any audio renderer change,
     * registered clients will receive the callback.
     *
     * @param { Callback1Argument<AudioRendererChangeInfoArray> } callback - Callback invoked for the audio renderer change
     *     event.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func onAudioRendererChange(_: Callback1Argument<AudioRendererChangeInfoArray>): Unit {}
    /**
     * Unsubscribes to audio renderer change events.
     *
     * @param { Callback1Argument<AudioRendererChangeInfoArray> } [callback] - Callback invoked for the audio renderer change
     *     event.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func offAudioRendererChange(callback!: ?Callback1Argument<AudioRendererChangeInfoArray> = None): Unit { let _ = callback }
    /**
     * Listens for audio capturer change events. When there is any audio capturer change,
     * registered clients will receive the callback.
     *
     * @param { Callback1Argument<AudioCapturerChangeInfoArray> } callback - Callback invoked for the audio capturer change
     *     event.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func onAudioCapturerChange(_: Callback1Argument<AudioCapturerChangeInfoArray>): Unit {}
    /**
     * Unsubscribes to audio capturer change events.
     *
     * @param { Callback1Argument<AudioCapturerChangeInfoArray> } [callback] - Callback invoked for the audio capturer change
     *     event.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func offAudioCapturerChange(callback!: ?Callback1Argument<AudioCapturerChangeInfoArray> = None): Unit { let _ = callback }
    /**
     * Checks whether a stream is active. This API returns the result synchronously.
     *
     * @param { AudioVolumeType } volumeType - Audio stream types.
     * @returns { Bool } Check result for whether the stream is active. **true** if active, **false** otherwise.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func isActiveSync(_: AudioVolumeType): Bool { false }
}


/**
 * This interface implements audio volume management.
 *
 * Before calling any API in AudioVolumeManager, you must use
 * getVolumeManager to obtain an
 * AudioVolumeManager instance.
 *
 * > **NOTE**
 * >
 * > - The initial APIs of this interface are supported since API version 9.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Volume"
]
public class AudioVolumeManager {
    init() {}

    /**
     * Obtains a VolumeGroupManager instance. This API returns the result synchronously.
     *
     * @param { Int32 } groupId - Volume group ID. The default value is **DEFAULT_VOLUME_GROUP_ID**.
     * @returns { AudioVolumeGroupManager } VolumeGroupManager instance.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume",
        throwexception: true
    ]
    public func getVolumeGroupManagerSync(_: Int32): AudioVolumeGroupManager { AudioVolumeGroupManager() }
    /**
     * Subscribes to the system volume change event, which is triggered when the system volume is changed. This API uses
     * an asynchronous callback to return the result.
     *
     * @param { Callback1Argument<VolumeEvent> } callback - Callback used to return the changed volume.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core",
        throwexception: true
    ]
    public func onVolumeChange(_: Callback1Argument<VolumeEvent>): Unit {}
    /**
     * Unsubscribes from the system volume change event. This API uses an asynchronous callback to return the result.
     *
     * @param { Callback1Argument<VolumeEvent> } [callback] - Callback used to return the changed volume.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core",
        throwexception: true
    ]
    public func offVolumeChange(callback!: ?Callback1Argument<VolumeEvent> = None): Unit { let _ = callback }
}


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
    init() {}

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
    public func getVolumeSync(_: AudioVolumeType): Int32 { 0 }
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
    public func getMinVolumeSync(_: AudioVolumeType): Int32 { 0 }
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
    public func getMaxVolumeSync(_: AudioVolumeType): Int32 { 0 }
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
    public func onRingerModeChange(_: Callback1Argument<AudioRingMode>): Unit {}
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
    public func offRingerModeChange(callback!: ?Callback1Argument<AudioRingMode> = None): Unit { let _ = callback }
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
    public func onMicStateChange(_: Callback1Argument<MicStateChangeEvent>): Unit {}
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
    public func offMicStateChange(callback!: ?Callback1Argument<MicStateChangeEvent> = None): Unit { let _ = callback }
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
    public func getMaxAmplitudeForInputDevice(_: AudioDeviceDescriptor, _: AsyncCallback<Float32>): Unit {}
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
    public func getMaxAmplitudeForOutputDevice(_: AudioDeviceDescriptor, _: AsyncCallback<Float32>): Unit {}
    /**
     * Obtains the ringer mode. This API returns the result synchronously.
     *
     * @returns { AudioRingMode } Ringer mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    public func getRingerModeSync(): AudioRingMode { AudioRingMode.RingerModeNormal }
    /**
     * Checks whether the microphone is muted. This API returns the result synchronously.
     *
     * @returns { Bool } Check result for whether the microphone is muted. **true** if muted, **false** otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    public func isMicrophoneMuteSync(): Bool { false }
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
    public func isMuteSync(_: AudioVolumeType): Bool { false }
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
    public func isVolumeUnadjustable(): Bool { false }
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
    public func getSystemVolumeInDbSync(_: AudioVolumeType, _: Int32, _: DeviceType): Float32 { 0.0 }
}



/**
 * Describes the device connection status and device information.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public class DeviceChangeAction {
    private init() {}

    /**
     * Device information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public mut prop deviceDescriptors: AudioDeviceDescriptors {
        get() {
            return []
        }
        set(_) {}
    }
    /**
     * Device change type.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public mut prop deviceChangeType: DeviceChangeType {
        get() {
            return DeviceChangeType.Disconnect
        }
        set(_) {}
    }
}


/**
 * Describes the interruption event received by the application when the audio is interrupted.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public class InterruptEvent {
    private init() {}

    /**
     * Whether the audio interruption is forcibly taken by the system or taken by an application.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public mut prop forceType: InterruptForceType {
        get() {
            return InterruptForceType.InterruptShare
        }
        set(_) {}
    }
    /**
     * Whether the audio interruption has started or ended.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public mut prop eventType: InterruptType {
        get() {
            return InterruptType.InterruptTypeEnd
        }
        set(_) {}
    }
    /**
     * Hint provided along the interruption to provide information related to the interruption event.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public mut prop hintType: InterruptHint {
        get() {
            return InterruptHint.InterruptHintNone
        }
        set(_) {}
    }
}


/**
 * Describes the event received by the application when the microphone mute status is changed.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public class MicStateChangeEvent {
    private init() {}

    /**
     * Mute status of the microphone **true** if muted, **false** otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public mut prop mute: Bool {
        get() {
            return false
        }
        set(_) {}
    }
}


/**
 * Describes the event received by the application when the volume is changed.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Volume"
]
public class VolumeEvent {
    private init() {}

    /**
     * Audio volume type.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    public mut prop volumeType: AudioVolumeType {
        get() {
            return AudioVolumeType.Media
        }
        set(_) {}
    }
    /**
     * Volume to set. The value range can be obtained by calling **getMinVolume** and **getMaxVolume**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    public mut prop volume: Int32 {
        get() {
            return 0
        }
        set(_) {}
    }
    /**
     * Whether to show the volume change in UI. **true** to show, **false** otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    public mut prop updateUi: Bool {
        get() {
            return false
        }
        set(_) {}
    }
}


private func createMockStreamInfo(): AudioStreamInfo {
    AudioStreamInfo(AudioChannel.Channel1, AudioEncodingType.EncodingTypeRaw, AudioSampleFormat.SampleFormatS16le,
        AudioSamplingRate.SampleRate48000)
}

/**
 * Defines an AudioCapturerChangeInfo array, which is read-only.
 */
public type AudioCapturerChangeInfoArray = Array<AudioCapturerChangeInfo>

/**
 * Defines an AudioDeviceDescriptor array, which is read-
 * only.
 */
public type AudioDeviceDescriptors = Array<AudioDeviceDescriptor>

/**
 * Defines an array that contains the audio effect mode corresponding to a specific audio content type (specified by
 * **ContentType**) and audio stream usage (specified by **StreamUsage**). The
 * AudioEffectMode array is read-only.
 */
public type AudioEffectInfoArray = Array<AudioEffectMode>

/**
 * Defines an AudioRendererChangeInfo array, which is read-only.
 */
public type AudioRendererChangeInfoArray = Array<AudioRendererChangeInfo>

/**
 * Defines the callback function used to write data to the audio renderer. Once the callback function finishes its
 * execution, the audio service queues the data pointed to by **data** for playback. Therefore, do not change the data
 * outside the callback. It is crucial to fill **data** with the exact length of data designated for playback;
 * otherwise, noises may occur during playback.
 *
 * @param { ArrayBuffer } data - Data to be written to the buffer.
 * @returns { ?AudioDataCallbackResult } If **void** or **AudioDataCallbackResult.VALID** is returned, the data
 *     is valid and the audio data is played. If **AudioDataCallbackResult.INVALID** is returned, the data is invalid
 *     and the audio data is not played.
 */
public type AudioRendererWriteDataCallback = Callback1ArgumentWithReturn<ArrayBuffer, ?AudioDataCallbackResult>

/**
 * Define default interrupt group id for audio.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Interrupt"
]
public const DEFAULT_INTERRUPT_GROUP_ID: Int32 = 1

/**
 * Define default volume group id for audio.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Volume"
]
public const DEFAULT_VOLUME_GROUP_ID: Int32 = 1

/**
 * Obtains an AudioManager instance.
 *
 * @returns { AudioManager } AudioManager instance.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public func getAudioManager(): AudioManager { AudioManager() }

/**
 * Creates an AudioCapturer instance. This API uses an asynchronous callback to return the result.
 *
 * @param { AudioCapturerOptions } options - Capturer configurations.
 * @param { AsyncCallback<AudioCapturer> } callback - Callback used to return the result. If the operation is
 *     successful, **err** is **undefined** and **data** is the AudioCapturer instance obtained; otherwise, **err** is
 *     an error object.
 * @throws { BusinessException } 6800101 - Thrown before scheduling the callback if the stream uses
 *     AudioSampleFormat.SampleFormatInvalid.
 * @throws { BusinessException } 6800301 - Reported through the callback if native capturer creation fails because of
 *     invalid audio configuration, a permission check failure, or a system error.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Capturer",
    throwexception: true
]
public func createAudioCapturer(_: AudioCapturerOptions, _: AsyncCallback<AudioCapturer>): Unit {}

/**
 * Obtains an AudioRenderer instance. This method uses an asynchronous callback to return the renderer
 * instance.
 *
 * The AudioRenderer instance is used to play streaming audio data.
 * When using AudioRenderer apis, there are many instructions for application
 * to achieve better performance and lower power consumption:
 * In music or audiobook background playback situation, you can have low power
 * consumption by following this best practices document **Low-Power Rules in Music Playback Scenarios**.
 * And for navigation situation, you can follow **Low-Power Rules in Navigation and Positioning Scenarios**.
 *
 * Application developer should also be careful when app goes to background, please check if your audio playback
 * is still needed, see **Audio Resources** in best practices document.
 * And avoiding to send silence audio data continuously to waste system resources, otherwise system will take
 * control measures when this behavior is detected, see **Audio Playback** in best practices document.
 *
 * If you want to use AudioRenderer api to implement a music playback application, there are also many interactive
 * scenes to consider, see **Developing an Audio Application** in best practices document.
 *
 * @param { AudioRendererOptions } options - Renderer configurations.
 * @param { AsyncCallback<AudioRenderer> } callback - Callback used to return the result. If the operation is
 *     successful, **err** is **undefined** and **data** is the AudioRenderer instance obtained; otherwise, **err** is
 *     an error object.
 * @throws { BusinessException } 6800101 - Thrown before scheduling the callback if the stream uses
 *     AudioSampleFormat.SampleFormatInvalid.
 * @throws { BusinessException } 6800301 - Reported through the callback if native renderer creation fails.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer",
    throwexception: true
]
public func createAudioRenderer(_: AudioRendererOptions, _: AsyncCallback<AudioRenderer>): Unit {}
