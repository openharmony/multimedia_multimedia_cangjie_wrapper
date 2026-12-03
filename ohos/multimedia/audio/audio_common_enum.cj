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

// Single source of truth mapping each AudioDataCallbackResult variant to its numeric value.
// Used by both AudioDataCallbackResult.getValue and AudioDataCallbackResult.parse.
let AUDIO_DATA_CALLBACK_RESULT_VALUES: Array<(AudioDataCallbackResult, Int32)> = [
    (AudioDataCallbackResult.Valid, 0),
    (AudioDataCallbackResult.Invalid, -1)
]

/**
 * Enumerates the audio data callback results.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioDataCallbackResult {
    /**
     * The callback data is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Invalid
    |
    /**
     * The callback data is valid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Valid
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in AUDIO_DATA_CALLBACK_RESULT_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioDataCallbackResult: unknown variant")
    }

    static func parse(value: Int32): AudioDataCallbackResult {
        for ((item, itemValue) in AUDIO_DATA_CALLBACK_RESULT_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioDataCallbackResult: value ${value} is invalid")
    }
}

// Single source of truth mapping each AudioErrors variant to its numeric value.
// Used by both AudioErrors.getValue and AudioErrors.parse.
let AUDIO_ERRORS_VALUES: Array<(AudioErrors, Int32)> = [
    (AudioErrors.ErrorIllegalState, 6800103),
    (AudioErrors.ErrorInvalidParam, 6800101),
    (AudioErrors.ErrorNoMemory, 6800102),
    (AudioErrors.ErrorStreamLimit, 6800201),
    (AudioErrors.ErrorSystem, 6800301),
    (AudioErrors.ErrorTimeout, 6800105),
    (AudioErrors.ErrorUnsupported, 6800104)
]

/**
 * Enumerates the error codes available for audio management.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioErrors {
    /**
     * Unsupported state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorIllegalState
    |
    /**
     * Invalid parameter.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorInvalidParam
    |
    /**
     * Memory allocation failure.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorNoMemory
    |
    /**
     * Too many audio streams.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorStreamLimit
    |
    /**
     * System error.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorSystem
    |
    /**
     * Processing timeout.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorTimeout
    |
    /**
     * Unsupported parameter value.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorUnsupported
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in AUDIO_ERRORS_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioErrors: unknown variant")
    }

    static func parse(value: Int32): AudioErrors {
        for ((item, itemValue) in AUDIO_ERRORS_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioErrors: value ${value} is invalid")
    }
}

// Single source of truth mapping each AudioPrivacyType variant to its numeric value.
// Used by both AudioPrivacyType.getValue and AudioPrivacyType.parse.
let AUDIO_PRIVACY_TYPE_VALUES: Array<(AudioPrivacyType, Int32)> = [
    (AudioPrivacyType.PrivacyTypePublic, 0),
    (AudioPrivacyType.PrivacyTypePrivate, 1)
]

/**
 * Enumerates whether an audio stream can be recorded by other applications.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.PlaybackCapture"
]
public enum AudioPrivacyType {
    /**
     * The audio stream can be recorded or screen-projected by other applications and is not privacy-related.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.PlaybackCapture"
    ]
    PrivacyTypePublic
    |
    /**
     * The audio stream cannot be recorded or screen-projected by other applications.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.PlaybackCapture"
    ]
    PrivacyTypePrivate
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in AUDIO_PRIVACY_TYPE_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioPrivacyType: unknown variant")
    }

    static func parse(value: Int32): AudioPrivacyType {
        for ((item, itemValue) in AUDIO_PRIVACY_TYPE_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioPrivacyType: value ${value} is invalid")
    }
}

// Single source of truth mapping each AudioScene variant to its numeric value.
// Used by both AudioScene.getValue and AudioScene.parse.
let AUDIO_SCENE_VALUES: Array<(AudioScene, Int32)> = [
    (AudioScene.AudioSceneDefault, 0),
    (AudioScene.AudioSceneRinging, 1),
    (AudioScene.AudioScenePhoneCall, 2),
    (AudioScene.AudioSceneVoiceChat, 3)
]

/**
 * Enumerates the audio scenes.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Communication"
]
public enum AudioScene {
    /**
     * Default audio scene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    AudioSceneDefault
    |
    /**
     * Ringing audio scene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    AudioSceneRinging
    |
    /**
     * Phone call audio scene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    AudioScenePhoneCall
    |
    /**
     * Voice chat audio scene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    AudioSceneVoiceChat
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in AUDIO_SCENE_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioScene: unknown variant")
    }

    static func parse(value: Int32): AudioScene {
        for ((item, itemValue) in AUDIO_SCENE_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioScene: value ${value} is invalid")
    }
}

// Single source of truth mapping each AudioState variant to its numeric value.
// Used by both AudioState.getValue and AudioState.parse.
let AUDIO_STATE_VALUES: Array<(AudioState, Int32)> = [
    (AudioState.StateNew, 0),
    (AudioState.StatePrepared, 1),
    (AudioState.StateRunning, 2),
    (AudioState.StateStopped, 3),
    (AudioState.StateReleased, 4),
    (AudioState.StatePaused, 5)
]

/**
 * Enumerates the audio states.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioState {
    /**
     * Invalid state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StateInvalid
    |
    /**
     * Creating instance state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StateNew
    |
    /**
     * Prepared.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StatePrepared
    |
    /**
     * Running.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StateRunning
    |
    /**
     * Stopped.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StateStopped
    |
    /**
     * Released.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StateReleased
    |
    /**
     * Paused.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StatePaused
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in AUDIO_STATE_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioState: unknown variant")
    }

    static func parse(value: Int32): AudioState {
        for ((item, itemValue) in AUDIO_STATE_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioState: value ${value} is invalid")
    }
}

// Single source of truth mapping each AudioVolumeType variant to its numeric value.
// Used by both AudioVolumeType.getValue and AudioVolumeType.parse.
let AUDIO_VOLUME_TYPE_VALUES: Array<(AudioVolumeType, Int32)> = [
    (AudioVolumeType.VoiceCall, 0),
    (AudioVolumeType.Ringtone, 2),
    (AudioVolumeType.Media, 3),
    (AudioVolumeType.Alarm, 4),
    (AudioVolumeType.Accessibility, 5),
    (AudioVolumeType.VoiceAssistant, 9)
]

/**
 * Enumerates the audio volume types.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Volume"
]
public enum AudioVolumeType {
    /**
     * Audio volume type for voice calls.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    VoiceCall
    |
    /**
     * Audio volume type for ringtones.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    Ringtone
    |
    /**
     * Audio volume type for media purpose.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    Media
    |
    /**
     * Audio volume type for alarming.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    Alarm
    |
    /**
     * Audio volume type for accessibility.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    Accessibility
    |
    /**
     * Audio volume type for voice assistant.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    VoiceAssistant
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in AUDIO_VOLUME_TYPE_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioVolumeType: unknown variant")
    }

    static func parse(value: Int32): AudioVolumeType {
        for ((item, itemValue) in AUDIO_VOLUME_TYPE_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioVolumeType: value ${value} is invalid")
    }
}
