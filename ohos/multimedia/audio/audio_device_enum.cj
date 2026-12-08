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

import ohos.business_exception.BusinessException
import ohos.labels.APILevel
import std.deriving.Derive

// Single source of truth mapping each AudioStreamDeviceChangeReason variant to its numeric value.
// Used by both AudioStreamDeviceChangeReason.getValue and AudioStreamDeviceChangeReason.parse.
let AUDIO_STREAM_DEVICE_CHANGE_REASON_VALUES: Array<(AudioStreamDeviceChangeReason, Int32)> = [
    (AudioStreamDeviceChangeReason.ReasonUnknown, 0),
    (AudioStreamDeviceChangeReason.ReasonNewDeviceAvailable, 1),
    (AudioStreamDeviceChangeReason.ReasonOldDeviceUnavailable, 2),
    (AudioStreamDeviceChangeReason.ReasonOverrode, 3),
    (AudioStreamDeviceChangeReason.ReasonSessionActivated, 4),
    (AudioStreamDeviceChangeReason.ReasonStreamPriorityChanged, 5)
]

/**
 * Enumerates the reasons for audio stream device changes.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public enum AudioStreamDeviceChangeReason {
    /**
     * Unknown reason.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    ReasonUnknown
    |
    /**
     * A new device is available.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    ReasonNewDeviceAvailable
    |
    /**
     * The old device is unavailable. When this reason is reported, consider pausing audio playback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    ReasonOldDeviceUnavailable
    |
    /**
     * Forcibly selected.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    ReasonOverrode
    |
    /**
     * The audio session has been activated.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    ReasonSessionActivated
    |
    /**
     * An audio stream with higher priority appears.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    ReasonStreamPriorityChanged
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in AUDIO_STREAM_DEVICE_CHANGE_REASON_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioStreamDeviceChangeReason: unknown variant")
    }

    static func parse(value: Int32): AudioStreamDeviceChangeReason {
        for ((item, itemValue) in AUDIO_STREAM_DEVICE_CHANGE_REASON_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioStreamDeviceChangeReason: value ${value} is invalid")
    }
}

// Single source of truth mapping each DeviceChangeType variant to its numeric value.
// Used by both DeviceChangeType.getValue and DeviceChangeType.parse.
let DEVICE_CHANGE_TYPE_VALUES: Array<(DeviceChangeType, Int32)> = [
    (DeviceChangeType.Connect, 0),
    (DeviceChangeType.Disconnect, 1)
]

/**
 * Enumerates the device connection statuses.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public enum DeviceChangeType {
    /**
     * Connected.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Connect
    |
    /**
     * Disconnected.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Disconnect
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in DEVICE_CHANGE_TYPE_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "DeviceChangeType: unknown variant")
    }

    static func parse(value: Int32): DeviceChangeType {
        for ((item, itemValue) in DEVICE_CHANGE_TYPE_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "DeviceChangeType: value ${value} is invalid")
    }
}

// Single source of truth mapping each DeviceFlag variant to its numeric value.
// Used by both DeviceFlag.getValue and DeviceFlag.parse.
let DEVICE_FLAG_VALUES: Array<(DeviceFlag, Int32)> = [
    (DeviceFlag.OutputDevicesFlag, 1),
    (DeviceFlag.InputDevicesFlag, 2),
    (DeviceFlag.AllDevicesFlag, 3)
]

/**
 * Enumerates the audio device flags.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public enum DeviceFlag {
    /**
     * Output devices.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    OutputDevicesFlag
    |
    /**
     * Input devices.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    InputDevicesFlag
    |
    /**
     * All devices.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    AllDevicesFlag
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in DEVICE_FLAG_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "DeviceFlag: unknown variant")
    }

    static func parse(value: Int32): DeviceFlag {
        for ((item, itemValue) in DEVICE_FLAG_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "DeviceFlag: value ${value} is invalid")
    }
}

// Single source of truth mapping each DeviceRole variant to its numeric value.
// Used by both DeviceRole.getValue and DeviceRole.parse.
let DEVICE_ROLE_VALUES: Array<(DeviceRole, Int32)> = [
    (DeviceRole.InputDevice, 1),
    (DeviceRole.OutputDevice, 2)
]

/**
 * Enumerates the device roles.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public enum DeviceRole {
    /**
     * Input role.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    InputDevice
    |
    /**
     * Output role.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    OutputDevice
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in DEVICE_ROLE_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "DeviceRole: unknown variant")
    }

    static func parse(value: Int32): DeviceRole {
        for ((item, itemValue) in DEVICE_ROLE_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "DeviceRole: value ${value} is invalid")
    }
}

// Single source of truth mapping each DeviceType variant to its numeric value.
// Used by both DeviceType.getValue and DeviceType.parse.
let DEVICE_TYPE_VALUES: Array<(DeviceType, Int32)> = [
    (DeviceType.Invalid, 0),
    (DeviceType.Earpiece, 1),
    (DeviceType.Speaker, 2),
    (DeviceType.WiredHeadset, 3),
    (DeviceType.WiredHeadphones, 4),
    (DeviceType.BluetoothSco, 7),
    (DeviceType.BluetoothA2dp, 8),
    (DeviceType.Mic, 15),
    (DeviceType.UsbHeadset, 22),
    (DeviceType.DisplayPort, 23),
    (DeviceType.RemoteCast, 24),
    (DeviceType.UsbDevice, 25),
    (DeviceType.Hdmi, 27),
    (DeviceType.LineDigital, 28),
    (DeviceType.RemoteDaudio, 29),
    (DeviceType.HearingAid, 30),
    (DeviceType.Nearlink, 31),
    (DeviceType.SystemPrivate, 200),
    (DeviceType.Default, 1000)
]

/**
 * Enumerates the device types.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public enum DeviceType {
    /**
     * Invalid device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Invalid
    |
    /**
     * Built-in earpiece.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Earpiece
    |
    /**
     * Built-in speaker.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Speaker
    |
    /**
     * Wired headset with a microphone.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    WiredHeadset
    |
    /**
     * Wired headset without a microphone.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    WiredHeadphones
    |
    /**
     * Bluetooth device using Synchronous Connection Oriented (SCO) links.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    BluetoothSco
    |
    /**
     * Bluetooth device using Advanced Audio Distribution Profile (A2DP) links.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    BluetoothA2dp
    |
    /**
     * Built-in microphone.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Mic
    |
    /**
     * USB Type-C headset.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    UsbHeadset
    |
    /**
     * Display port (DP), which is used to connect to external devices.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    DisplayPort
    |
    /**
     * Remote cast device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    RemoteCast
    |
    /**
     * USB device (excluding USB headsets).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    UsbDevice
    |
    /**
     * HDMI device (such as HDMI, ARC, and eARC).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Hdmi
    |
    /**
     * Wired digital device (such as S/PDIF).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    LineDigital
    |
    /**
     * Distributed device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    RemoteDaudio
    |
    /**
     * Hearing aid audio device. This original device type can be obtained after it is declared via
     * **declareDeviceTypesCompatibility**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    HearingAid
    |
    /**
     * Nearlink device. This original device type can be obtained after it is declared via
     * **declareDeviceTypesCompatibility**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Nearlink
    |
    /**
     * System private device. This device is a private device within the system, and applications can ignore it.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    SystemPrivate
    |
    /**
     * Default device type.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Default
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in DEVICE_TYPE_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "DeviceType: unknown variant")
    }

    static func parse(value: Int32): DeviceType {
        for ((item, itemValue) in DEVICE_TYPE_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "DeviceType: value ${value} is invalid")
    }
}

// Single source of truth mapping each DeviceUsage variant to its numeric value.
// Used by both DeviceUsage.getValue and DeviceUsage.parse.
let DEVICE_USAGE_VALUES: Array<(DeviceUsage, Int32)> = [
    (DeviceUsage.MediaOutputDevices, 1),
    (DeviceUsage.MediaInputDevices, 2),
    (DeviceUsage.AllMediaDevices, 3),
    (DeviceUsage.CallOutputDevices, 4),
    (DeviceUsage.CallInputDevices, 8),
    (DeviceUsage.AllCallDevices, 12)
]

/**
 * Enumerates the audio device types by usage.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public enum DeviceUsage {
    /**
     * Media output device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    MediaOutputDevices
    |
    /**
     * Media input device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    MediaInputDevices
    |
    /**
     * All media devices.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    AllMediaDevices
    |
    /**
     * Call output device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    CallOutputDevices
    |
    /**
     * Call input device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    CallInputDevices
    |
    /**
     * All call devices.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    AllCallDevices
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in DEVICE_USAGE_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "DeviceUsage: unknown variant")
    }

    static func parse(value: Int32): DeviceUsage {
        for ((item, itemValue) in DEVICE_USAGE_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "DeviceUsage: value ${value} is invalid")
    }
}
