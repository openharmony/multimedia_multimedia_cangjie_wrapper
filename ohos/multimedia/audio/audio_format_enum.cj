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

// Single source of truth mapping each AudioConcurrencyMode variant to its numeric value.
// Used by both AudioConcurrencyMode.getValue and AudioConcurrencyMode.parse.
let AUDIO_CONCURRENCY_MODE_VALUES: Array<(AudioConcurrencyMode, Int32)> = [
    (AudioConcurrencyMode.ConcurrencyDefault, 0),
    (AudioConcurrencyMode.ConcurrencyMixWithOthers, 1),
    (AudioConcurrencyMode.ConcurrencyDuckOthers, 2),
    (AudioConcurrencyMode.ConcurrencyPauseOthers, 3)
]

/**
 * Enumerates the audio concurrency modes.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioConcurrencyMode {
    /**
     * Uses the system strategy by default.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ConcurrencyDefault
    |
    /**
     * Concurrent with other audio streams, that is, audio mixing.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ConcurrencyMixWithOthers
    |
    /**
     * Ducks other audio streams.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ConcurrencyDuckOthers
    |
    /**
     * Pauses other audio streams.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ConcurrencyPauseOthers
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in AUDIO_CONCURRENCY_MODE_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioConcurrencyMode: unknown variant")
    }

    static func parse(value: Int32): AudioConcurrencyMode {
        for ((item, itemValue) in AUDIO_CONCURRENCY_MODE_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioConcurrencyMode: value ${value} is invalid")
    }
}

// Single source of truth mapping each AudioEffectMode variant to its numeric value.
// Used by both AudioEffectMode.getValue and AudioEffectMode.parse.
let AUDIO_EFFECT_MODE_VALUES: Array<(AudioEffectMode, Int32)> = [
    (AudioEffectMode.EffectNone, 0),
    (AudioEffectMode.EffectDefault, 1)
]

/**
 * Enumerates the audio effect modes.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public enum AudioEffectMode {
    /**
     * The audio effect is disabled.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    EffectNone
    |
    /**
     * The default audio effect is used.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    EffectDefault
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in AUDIO_EFFECT_MODE_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioEffectMode: unknown variant")
    }

    static func parse(value: Int32): AudioEffectMode {
        for ((item, itemValue) in AUDIO_EFFECT_MODE_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioEffectMode: value ${value} is invalid")
    }
}

// Single source of truth mapping each AudioEncodingType variant to its numeric value.
// Used by both AudioEncodingType.getValue and AudioEncodingType.parse.
let AUDIO_ENCODING_TYPE_VALUES: Array<(AudioEncodingType, Int32)> = [
    (AudioEncodingType.EncodingTypeInvalid, -1),
    (AudioEncodingType.EncodingTypeRaw, 0)
]

/**
 * Enumerates the audio encoding types.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioEncodingType {
    /**
     * Invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    EncodingTypeInvalid
    |
    /**
     * PCM encoding.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    EncodingTypeRaw
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in AUDIO_ENCODING_TYPE_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioEncodingType: unknown variant")
    }

    static func parse(value: Int32): AudioEncodingType {
        for ((item, itemValue) in AUDIO_ENCODING_TYPE_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioEncodingType: value ${value} is invalid")
    }
}

// Single source of truth mapping each AudioRendererRate variant to its numeric value.
// Used by both AudioRendererRate.getValue and AudioRendererRate.parse.
let AUDIO_RENDERER_RATE_VALUES: Array<(AudioRendererRate, Int32)> = [
    (AudioRendererRate.RenderRateNormal, 0),
    (AudioRendererRate.RenderRateDouble, 1),
    (AudioRendererRate.RenderRateHalf, 2)
]

/**
 * Enumerates the audio renderer rates.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public enum AudioRendererRate {
    /**
     * Normal rate.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    RenderRateNormal
    |
    /**
     * Double rate.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    RenderRateDouble
    |
    /**
     * 0.5x rate.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    RenderRateHalf
    | ...

    // 跨包枚举转换（ohos.multimedia.media 等）：protected 对 ohos.* 同模块的包可见
    // （应用模块编译期拒绝），不进入对外 API 面。
    protected func getValue(): Int32 {
        for ((item, itemValue) in AUDIO_RENDERER_RATE_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioRendererRate: unknown variant")
    }

    protected static func parse(value: Int32): AudioRendererRate {
        for ((item, itemValue) in AUDIO_RENDERER_RATE_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioRendererRate: value ${value} is invalid")
    }
}

// Single source of truth mapping each AudioSampleFormat variant to its numeric value.
// Used by both AudioSampleFormat.getValue and AudioSampleFormat.parse.
let AUDIO_SAMPLE_FORMAT_VALUES: Array<(AudioSampleFormat, Int32)> = [
    (AudioSampleFormat.SampleFormatU8, 0),
    (AudioSampleFormat.SampleFormatS16le, 1),
    (AudioSampleFormat.SampleFormatS24le, 2),
    (AudioSampleFormat.SampleFormatS32le, 3),
    (AudioSampleFormat.SampleFormatF32le, 4)
]

/**
 * Enumerates the audio sample formats.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioSampleFormat {
    /**
     * Invalid format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleFormatInvalid
    |
    /**
     * Unsigned 8-bit integer.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleFormatU8
    |
    /**
     * Signed 16-bit integer, little endian.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleFormatS16le
    |
    /**
     * Signed 24-bit integer, little endian.
     *
     * Due to system restrictions, only some devices support this sampling format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleFormatS24le
    |
    /**
     * Signed 32-bit integer, little endian.
     *
     * Due to system restrictions, only some devices support this sampling format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleFormatS32le
    |
    /**
     * Signed 32-bit floating-point number, little endian.
     *
     * Due to system restrictions, only some devices support this sampling format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleFormatF32le
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in AUDIO_SAMPLE_FORMAT_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioSampleFormat: unknown variant")
    }

    static func parse(value: Int32): AudioSampleFormat {
        for ((item, itemValue) in AUDIO_SAMPLE_FORMAT_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioSampleFormat: value ${value} is invalid")
    }
}

// Single source of truth mapping each AudioSamplingRate variant to its numeric value.
// Used by both AudioSamplingRate.getValue and AudioSamplingRate.parse.
let AUDIO_SAMPLING_RATE_VALUES: Array<(AudioSamplingRate, Int32)> = [
    (AudioSamplingRate.SampleRate8000, 8000),
    (AudioSamplingRate.SampleRate11025, 11025),
    (AudioSamplingRate.SampleRate12000, 12000),
    (AudioSamplingRate.SampleRate16000, 16000),
    (AudioSamplingRate.SampleRate22050, 22050),
    (AudioSamplingRate.SampleRate24000, 24000),
    (AudioSamplingRate.SampleRate32000, 32000),
    (AudioSamplingRate.SampleRate44100, 44100),
    (AudioSamplingRate.SampleRate48000, 48000),
    (AudioSamplingRate.SampleRate64000, 64000),
    (AudioSamplingRate.SampleRate88200, 88200),
    (AudioSamplingRate.SampleRate96000, 96000),
    (AudioSamplingRate.SampleRate176400, 176400),
    (AudioSamplingRate.SampleRate192000, 192000)
]

/**
 * Enumerates the audio sampling rates. The sampling rates supported vary according to the device in use.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioSamplingRate {
    /**
     * The sampling rate is 8000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate8000
    |
    /**
     * The sampling rate is 11025.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate11025
    |
    /**
     * The sampling rate is 12000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate12000
    |
    /**
     * The sampling rate is 16000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate16000
    |
    /**
     * The sampling rate is 22050.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate22050
    |
    /**
     * The sampling rate is 24000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate24000
    |
    /**
     * The sampling rate is 32000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate32000
    |
    /**
     * The sampling rate is 44100.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate44100
    |
    /**
     * The sampling rate is 48000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate48000
    |
    /**
     * The sampling rate is 64000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate64000
    |
    /**
     * The sampling rate is 88200.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate88200
    |
    /**
     * The sampling rate is 96000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate96000
    |
    /**
     * The sampling rate is 176400.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate176400
    |
    /**
     * The sampling rate is 192000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate192000
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in AUDIO_SAMPLING_RATE_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioSamplingRate: unknown variant")
    }

    static func parse(value: Int32): AudioSamplingRate {
        for ((item, itemValue) in AUDIO_SAMPLING_RATE_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioSamplingRate: value ${value} is invalid")
    }
}

// Single source of truth mapping each AudioRingMode variant to its numeric value.
// Used by both AudioRingMode.getValue and AudioRingMode.parse.
let AUDIO_RING_MODE_VALUES: Array<(AudioRingMode, Int32)> = [
    (AudioRingMode.RingerModeSilent, 0),
    (AudioRingMode.RingerModeVibrate, 1),
    (AudioRingMode.RingerModeNormal, 2)
]

/**
 * Enumerates the audio ring modes.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Communication"
]
public enum AudioRingMode {
    /**
     * Silent mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    RingerModeSilent
    |
    /**
     * Vibration mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    RingerModeVibrate
    |
    /**
     * Normal mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    RingerModeNormal
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in AUDIO_RING_MODE_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioRingMode: unknown variant")
    }

    static func parse(value: Int32): AudioRingMode {
        for ((item, itemValue) in AUDIO_RING_MODE_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioRingMode: value ${value} is invalid")
    }
}
