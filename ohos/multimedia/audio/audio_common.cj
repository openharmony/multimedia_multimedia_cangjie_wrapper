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
import ohos.callback_invoke.Callback1ArgumentWithReturn
import ohos.ffi.{cArr2cjArr}

/**
 * Defines a buffer for holding raw binary data.
 */
public type ArrayBuffer = Array<Byte>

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
 * Describes the audio capturer change event.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Capturer"
]
public class AudioCapturerChangeInfo {
    private let audioCapturerChangeInfoImpl: AudioCapturerChangeInfoImpl

    init(cInfo: CAudioCapturerChangeInfo) {
        audioCapturerChangeInfoImpl = AudioCapturerChangeInfoImpl(cInfo)
    }

    /**
     * Unique ID of an audio stream.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public prop streamId: Int32 {
        get() {
            audioCapturerChangeInfoImpl._streamId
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
            audioCapturerChangeInfoImpl._capturerInfo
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
            audioCapturerChangeInfoImpl._deviceDescriptors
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
            audioCapturerChangeInfoImpl._muted
        }
    }
}

class AudioCapturerChangeInfoImpl {
    let _streamId: Int32
    let _capturerInfo: AudioCapturerInfo
    let _deviceDescriptors: AudioDeviceDescriptors
    let _muted: ?Bool

    init(cInfo: CAudioCapturerChangeInfo) {
        _streamId = cInfo.streamId
        _capturerInfo = AudioCapturerInfo(SourceType.parse(cInfo.audioCapturerInfo.source),
            cInfo.audioCapturerInfo.capturerFlags)
        unsafe {
            _deviceDescriptors = cArr2cjArr<CAudioDeviceDescriptor, AudioDeviceDescriptor>(cInfo.deviceDescriptors.size,
                cInfo.deviceDescriptors.head, {i => AudioDeviceDescriptor(i)})
        }
        _muted = Some(cInfo.muted)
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
    private let audioDeviceDescriptorImpl: AudioDeviceDescriptorImpl

    init(cDescriptor: CAudioDeviceDescriptor) {
        audioDeviceDescriptorImpl = AudioDeviceDescriptorImpl(cDescriptor)
    }

    /**
     * Device type.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop deviceType: DeviceType {
        get() {
            audioDeviceDescriptorImpl._deviceType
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
            audioDeviceDescriptorImpl._id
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
            audioDeviceDescriptorImpl._name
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
            audioDeviceDescriptorImpl._address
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
            audioDeviceDescriptorImpl._deviceRole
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
            audioDeviceDescriptorImpl._sampleRates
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
            audioDeviceDescriptorImpl._channelCounts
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
            audioDeviceDescriptorImpl._channelMasks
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
            audioDeviceDescriptorImpl._displayName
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
            audioDeviceDescriptorImpl._encodingTypes
        }
    }
}

class AudioDeviceDescriptorImpl {
    let _deviceType: DeviceType
    let _id: Int32
    let _name: String
    let _address: String
    let _deviceRole: DeviceRole
    let _sampleRates: Array<Int32>
    let _channelCounts: Array<Int32>
    let _channelMasks: Array<Int32>
    let _displayName: String
    let _encodingTypes: ?Array<AudioEncodingType>

    init(cDescriptor: CAudioDeviceDescriptor) {
        _deviceType = DeviceType.parse(cDescriptor.deviceType)
        _id = cDescriptor.id
        var name: String
        try {
            name = cDescriptor.name.toString()
        } catch (_) {
            name = ""
        }
        _name = name
        var address: String
        try {
            address = cDescriptor.address.toString()
        } catch (_) {
            address = ""
        }
        _address = address
        _deviceRole = DeviceRole.parse(cDescriptor.deviceRole)
        unsafe {
            _sampleRates = cArr2cjArr<Int32, Int32>(cDescriptor.sampleRates.size, cDescriptor.sampleRates.head, {i => i})
            _channelCounts = cArr2cjArr<Int32, Int32>(cDescriptor.channelCounts.size, cDescriptor.channelCounts.head,
                {i => i})
            _channelMasks = cArr2cjArr<Int32, Int32>(cDescriptor.channelMasks.size, cDescriptor.channelMasks.head,
                {i => i})
            if (cDescriptor.encodingTypes.hasValue && cDescriptor.encodingTypes.arr.head.isNotNull()) {
                _encodingTypes = cArr2cjArr<Int32, AudioEncodingType>(cDescriptor.encodingTypes.arr.size,
                    cDescriptor.encodingTypes.arr.head, {i => AudioEncodingType.parse(i)})
            } else {
                _encodingTypes = None
            }
        }
        var displayName: String
        try {
            displayName = cDescriptor.displayName.toString()
        } catch (_) {
            displayName = ""
        }
        _displayName = displayName
    }
}

/**
 * Describes the information about the audio stream timestamp and the current data frame position.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioTimestampInfo {
    private let audioTimestampInfoImpl: AudioTimestampInfoImpl

    init(framePos: Int64, timestamp: Int64) {
        audioTimestampInfoImpl = AudioTimestampInfoImpl(framePos, timestamp)
    }

    /**
     * Position of the current data frame for playback or recording.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public prop framePos: Int64 {
        get() {
            audioTimestampInfoImpl._framePos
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
            audioTimestampInfoImpl._timestamp
        }
    }
}

class AudioTimestampInfoImpl {
    let _framePos: Int64
    let _timestamp: Int64

    init(framePos: Int64, timestamp: Int64) {
        _framePos = framePos
        _timestamp = timestamp
    }
}

/**
 * Describes the audio renderer change event.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public class AudioRendererChangeInfo {
    private let audioRendererChangeInfoImpl: AudioRendererChangeInfoImpl

    init(cInfo: CAudioRendererChangeInfo) {
        audioRendererChangeInfoImpl = AudioRendererChangeInfoImpl(cInfo)
    }

    /**
     * Unique ID of an audio stream.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public prop streamId: Int32 {
        get() {
            audioRendererChangeInfoImpl._streamId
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
            audioRendererChangeInfoImpl._rendererInfo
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
            audioRendererChangeInfoImpl._deviceDescriptors
        }
    }
}

class AudioRendererChangeInfoImpl {
    let _streamId: Int32
    let _rendererInfo: AudioRendererInfo
    let _deviceDescriptors: AudioDeviceDescriptors

    init(cInfo: CAudioRendererChangeInfo) {
        _streamId = cInfo.streamId
        _rendererInfo = AudioRendererInfo(StreamUsage.parse(cInfo.rendererInfo.usage), cInfo.rendererInfo.rendererFlags)
        unsafe {
            _deviceDescriptors = cArr2cjArr<CAudioDeviceDescriptor, AudioDeviceDescriptor>(cInfo.deviceDescriptors.size,
                cInfo.deviceDescriptors.head, {i => AudioDeviceDescriptor(i)})
        }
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
    private let audioStreamDeviceChangeInfoImpl: AudioStreamDeviceChangeInfoImpl

    init(cInfo: CAudioStreamDeviceChangeInfo) {
        audioStreamDeviceChangeInfoImpl = AudioStreamDeviceChangeInfoImpl(cInfo)
    }

    /**
     * Audio device descriptors after change.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public mut prop devices: AudioDeviceDescriptors {
        get() {
            audioStreamDeviceChangeInfoImpl._devices
        }
        set(v) {
            audioStreamDeviceChangeInfoImpl._devices = v
        }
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
            audioStreamDeviceChangeInfoImpl._changeReason
        }
        set(v) {
            audioStreamDeviceChangeInfoImpl._changeReason = v
        }
    }
}

class AudioStreamDeviceChangeInfoImpl {
    var _devices: AudioDeviceDescriptors
    var _changeReason: AudioStreamDeviceChangeReason

    init(cInfo: CAudioStreamDeviceChangeInfo) {
        unsafe {
            _devices = cArr2cjArr<CAudioDeviceDescriptor, AudioDeviceDescriptor>(cInfo.devices.size, cInfo.devices.head,
                {i => AudioDeviceDescriptor(i)})
        }
        _changeReason = AudioStreamDeviceChangeReason.parse(cInfo.changeReason)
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
    private let audioStreamInfoImpl: AudioStreamInfoImpl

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
    public init(channels: AudioChannel, encodingType: AudioEncodingType, sampleFormat: AudioSampleFormat, samplingRate: AudioSamplingRate, channelLayout!: ?AudioChannelLayout = None) {
        audioStreamInfoImpl = AudioStreamInfoImpl(channels, encodingType, sampleFormat, samplingRate, channelLayout)
    }

    init(cInfo: CAudioStreamInfo) {
        audioStreamInfoImpl = AudioStreamInfoImpl(cInfo)
    }

    func toCAudioStreamInfo(): CAudioStreamInfo {
        CAudioStreamInfo(audioStreamInfoImpl._channels.getValue(), audioStreamInfoImpl._encodingType.getValue(),
            audioStreamInfoImpl._sampleFormat.getValue(), audioStreamInfoImpl._samplingRate.getValue(),
            audioStreamInfoImpl._channelLayout.getValue())
    }

    /**
     * Audio sampling rate.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop samplingRate: AudioSamplingRate {
        get() {
            audioStreamInfoImpl._samplingRate
        }
        set(v) {
            audioStreamInfoImpl._samplingRate = v
        }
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
            audioStreamInfoImpl._channels
        }
        set(v) {
            audioStreamInfoImpl._channels = v
        }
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
            audioStreamInfoImpl._sampleFormat
        }
        set(v) {
            audioStreamInfoImpl._sampleFormat = v
        }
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
            audioStreamInfoImpl._encodingType
        }
        set(v) {
            audioStreamInfoImpl._encodingType = v
        }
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
            audioStreamInfoImpl._channelLayout
        }
        set(v) {
            audioStreamInfoImpl._channelLayout = v
        }
    }
}

class AudioStreamInfoImpl {
    var _samplingRate: AudioSamplingRate
    var _channels: AudioChannel
    var _sampleFormat: AudioSampleFormat
    var _encodingType: AudioEncodingType
    var _channelLayout: AudioChannelLayout

    init(channels: AudioChannel, encodingType: AudioEncodingType, sampleFormat: AudioSampleFormat, samplingRate: AudioSamplingRate, channelLayout: ?AudioChannelLayout) {
        _channels = channels
        _encodingType = encodingType
        _sampleFormat = sampleFormat
        _samplingRate = samplingRate
        if (let Some(layout) <- channelLayout) {
            _channelLayout = layout
        } else {
            _channelLayout = AudioChannelLayout.ChLayoutUnknown
        }
    }

    init(cInfo: CAudioStreamInfo) {
        _channels = AudioChannel.parse(cInfo.channels)
        _encodingType = AudioEncodingType.parse(cInfo.encodingType)
        _sampleFormat = AudioSampleFormat.parse(cInfo.sampleFormat)
        _samplingRate = AudioSamplingRate.parse(cInfo.samplingRate)
        if (cInfo.channelLayout != 0) {
            _channelLayout = AudioChannelLayout.parse(cInfo.channelLayout)
        } else {
            _channelLayout = AudioChannelLayout.ChLayoutUnknown
        }
    }
}

/**
 * Describes the device connection status and device information.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public class DeviceChangeAction {
    private let deviceChangeActionImpl: DeviceChangeActionImpl

    init(cInfo: CDeviceChangeAction) {
        deviceChangeActionImpl = DeviceChangeActionImpl(cInfo)
    }

    /**
     * Device information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public mut prop deviceDescriptors: AudioDeviceDescriptors {
        get() {
            deviceChangeActionImpl._deviceDescriptors
        }
        set(v) {
            deviceChangeActionImpl._deviceDescriptors = v
        }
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
            deviceChangeActionImpl._deviceChangeType
        }
        set(v) {
            deviceChangeActionImpl._deviceChangeType = v
        }
    }
}

class DeviceChangeActionImpl {
    var _deviceDescriptors: AudioDeviceDescriptors
    var _deviceChangeType: DeviceChangeType

    init(cInfo: CDeviceChangeAction) {
        unsafe {
            _deviceDescriptors = cArr2cjArr<CAudioDeviceDescriptor, AudioDeviceDescriptor>(cInfo.deviceDescriptors.size,
                cInfo.deviceDescriptors.head, {i => AudioDeviceDescriptor(i)})
        }
        _deviceChangeType = DeviceChangeType.parse(cInfo.changeType)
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
    private let interruptEventImpl: InterruptEventImpl

    init(cInfo: CInterruptEvent) {
        interruptEventImpl = InterruptEventImpl(cInfo)
    }

    protected init(eventType: Int32, forceType: Int32, hintType: Int32) {
        interruptEventImpl = InterruptEventImpl(eventType, forceType, hintType)
    }

    /**
     * Whether the audio interruption is forcibly taken by the system or taken by an application.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public mut prop forceType: InterruptForceType {
        get() {
            interruptEventImpl._forceType
        }
        set(v) {
            interruptEventImpl._forceType = v
        }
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
            interruptEventImpl._eventType
        }
        set(v) {
            interruptEventImpl._eventType = v
        }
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
            interruptEventImpl._hintType
        }
        set(v) {
            interruptEventImpl._hintType = v
        }
    }
}

class InterruptEventImpl {
    var _forceType: InterruptForceType
    var _eventType: InterruptType
    var _hintType: InterruptHint

    init(cInfo: CInterruptEvent) {
        _forceType = InterruptForceType.parse(cInfo.forceType)
        _eventType = InterruptType.parse(cInfo.eventType)
        _hintType = InterruptHint.parse(cInfo.hintType)
    }

    init(eventType: Int32, forceType: Int32, hintType: Int32) {
        _forceType = InterruptForceType.parse(forceType)
        _eventType = InterruptType.parse(eventType)
        _hintType = InterruptHint.parse(hintType)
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
    private let micStateChangeEventImpl: MicStateChangeEventImpl

    init(cInfo: CMicStateChangeEvent) {
        micStateChangeEventImpl = MicStateChangeEventImpl(cInfo)
    }

    /**
     * Mute status of the microphone **true** if muted, **false** otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public mut prop mute: Bool {
        get() {
            micStateChangeEventImpl._mute
        }
        set(v) {
            micStateChangeEventImpl._mute = v
        }
    }
}

class MicStateChangeEventImpl {
    var _mute: Bool

    init(cInfo: CMicStateChangeEvent) {
        _mute = cInfo.mute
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
    private let volumeEventImpl: VolumeEventImpl

    init(cInfo: CVolumeEvent) {
        volumeEventImpl = VolumeEventImpl(cInfo)
    }

    /**
     * Audio volume type.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    public mut prop volumeType: AudioVolumeType {
        get() {
            volumeEventImpl._volumeType
        }
        set(v) {
            volumeEventImpl._volumeType = v
        }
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
            volumeEventImpl._volume
        }
        set(v) {
            volumeEventImpl._volume = v
        }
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
            volumeEventImpl._updateUi
        }
        set(v) {
            volumeEventImpl._updateUi = v
        }
    }
}

class VolumeEventImpl {
    var _volumeType: AudioVolumeType
    var _volume: Int32
    var _updateUi: Bool

    init(cInfo: CVolumeEvent) {
        _volumeType = AudioVolumeType.parse(cInfo.volumeType)
        _volume = cInfo.volume
        _updateUi = cInfo.updateUi
    }
}
