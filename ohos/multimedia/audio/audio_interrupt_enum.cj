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

// Single source of truth mapping each InterruptForceType variant to its numeric value.
// Used by both InterruptForceType.getValue and InterruptForceType.parse.
let INTERRUPT_FORCE_TYPE_VALUES: Array<(InterruptForceType, Int32)> = [
    (InterruptForceType.InterruptForce, 0),
    (InterruptForceType.InterruptShare, 1)
]

/**
 * Enumerates the types of force that causes audio interruption.
 *
 * The force type is obtained when an InterruptEvent is received.
 *
 * This type specifies whether audio interruption is forcibly performed by the system. The operation information (such
 * as audio pause or stop) can be obtained through InterruptHint. For details about the
 * audio interruption policy, see Introduction to Audio Focus.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public enum InterruptForceType {
    /**
     * The operation is forcibly performed by the system.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptForce
    |
    /**
     * The operation will not be performed by the system. InterruptHint is used to provide
     * recommended operations for the application, and the application can determine the next processing mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptShare
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in INTERRUPT_FORCE_TYPE_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "InterruptForceType: unknown variant")
    }

    static func parse(value: Int32): InterruptForceType {
        for ((item, itemValue) in INTERRUPT_FORCE_TYPE_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "InterruptForceType: value ${value} is invalid")
    }
}

// Single source of truth mapping each InterruptHint variant to its numeric value.
// Used by both InterruptHint.getValue and InterruptHint.parse.
let INTERRUPT_HINT_VALUES: Array<(InterruptHint, Int32)> = [
    (InterruptHint.InterruptHintNone, 0),
    (InterruptHint.InterruptHintResume, 1),
    (InterruptHint.InterruptHintPause, 2),
    (InterruptHint.InterruptHintStop, 3),
    (InterruptHint.InterruptHintDuck, 4),
    (InterruptHint.InterruptHintUnduck, 5)
]

/**
 * Enumerates the hints provided along with audio interruption.
 *
 * The hint is obtained when an InterruptEvent is received.
 *
 * The hint specifies the operation (such as audio pause or volume adjustment) to be performed on audio streams based
 * on the focus strategy.
 *
 * You can determine whether the operation is forcibly performed by the system based on
 * InterruptForceType in **InterruptEvent**. For details, see
 * Introduction to Audio Focus.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public enum InterruptHint {
    /**
     * None.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptHintNone
    |
    /**
     * A hint is displayed, indicating that the audio stream is restored. The application can proactively trigger
     * operations related to rendering or recording.
     *
     * This operation cannot be forcibly performed by the system, and the corresponding
     * InterruptForceType must be **INTERRUPT_SHARE**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptHintResume
    |
    /**
     * A hint is displayed, indicating that the audio stream is paused and the audio focus is lost temporarily.
     *
     * When the audio focus is available, the **INTERRUPT_HINT_RESUME** event is received.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptHintPause
    |
    /**
     * A hint is displayed, indicating that the audio stream stops and the audio focus is lost.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptHintStop
    |
    /**
     * A hint is displayed, indicating that audio ducking starts and the audio is played at a lower volume.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptHintDuck
    |
    /**
     * A hint is displayed, indicating that audio ducking ends and the audio is played at the normal volume.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptHintUnduck
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in INTERRUPT_HINT_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "InterruptHint: unknown variant")
    }

    static func parse(value: Int32): InterruptHint {
        for ((item, itemValue) in INTERRUPT_HINT_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "InterruptHint: value ${value} is invalid")
    }
}

// Single source of truth mapping each InterruptMode variant to its numeric value.
// Used by both InterruptMode.getValue and InterruptMode.parse.
let INTERRUPT_MODE_VALUES: Array<(InterruptMode, Int32)> = [
    (InterruptMode.ShareMode, 0),
    (InterruptMode.IndependentMode, 1)
]

/**
 * Enumerates the audio interruption modes.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Interrupt"
]
public enum InterruptMode {
    /**
     * Mode that different stream share one interrupt unit.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt"
    ]
    ShareMode
    |
    /**
     * Mode that each stream has independent interrupt unit.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt"
    ]
    IndependentMode
    | ...

    // 跨包枚举转换（ohos.multimedia.media 等）：protected 对 ohos.* 同模块的包可见
    // （应用模块编译期拒绝），不进入对外 API 面。
    protected func getValue(): Int32 {
        for ((item, itemValue) in INTERRUPT_MODE_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "InterruptMode: unknown variant")
    }

    protected static func parse(value: Int32): InterruptMode {
        for ((item, itemValue) in INTERRUPT_MODE_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "InterruptMode: value ${value} is invalid")
    }
}

// Single source of truth mapping each InterruptType variant to its numeric value.
// Used by both InterruptType.getValue and InterruptType.parse.
let INTERRUPT_TYPE_VALUES: Array<(InterruptType, Int32)> = [
    (InterruptType.InterruptTypeBegin, 1),
    (InterruptType.InterruptTypeEnd, 2)
]

/**
 * Enumerates the audio interruption types.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public enum InterruptType {
    /**
     * Audio interruption started.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptTypeBegin
    |
    /**
     * Audio interruption ended.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptTypeEnd
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in INTERRUPT_TYPE_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "InterruptType: unknown variant")
    }

    static func parse(value: Int32): InterruptType {
        for ((item, itemValue) in INTERRUPT_TYPE_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "InterruptType: value ${value} is invalid")
    }
}
