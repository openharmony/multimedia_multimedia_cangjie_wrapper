/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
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

package ohos.multimedia.media

import ohos.ffi.SUCCESS_CODE
import ohos.hilog.HilogChannel
import ohos.business_exception.{AsyncCallback, BusinessException, getUniversalErrorMsg}
import ohos.callback_invoke.CallbackObject
import ohos.labels.{APILevel, Hide}

import std.deriving.Derive
import std.collection.{HashMap, ArrayList}
import std.sync.Mutex

const LOG_CORE: UInt32 = 3
const LOG_DOMAIN_PLAYER: UInt32 = 0xD002B2B
const MEDIA_MEMORY_ERROR: Int32 = 5400101
const MEDIA_OPERATION_ERROR: Int32 = 5400102
const MSERR_INVALID_VAL: Int32 = 331350038
const MSERR_UNKNOWN: Int32 = 331350528
let AV_PLAYER_LOG = HilogChannel(LOG_CORE, LOG_DOMAIN_PLAYER, "CJ-AVPlayer")

let ERROR_CODE_MAP = HashMap<Int32, String>(
    [
        (5400101, "No memory."),
        (5400102, "Operation not allowed."),
        (5400103, "I/O error."),
        (5400104, "Operation timeout."),
        (5400105, "Service died."),
        (5400106, "Unsupported format."),
        (5400107, "Audio interrupted."),
        (5411001, "Can not find host."),
        (5411002, "Connection time out."),
        (5411003, "NetWork abnormal."),
        (5411004, "NetWork unavailable."),
        (5411005, "No permission."),
        (5411006, "Network access denied."),
        (5411007, "Cannot find available network resources."),
        (5411008, "SSL client cert needed."),
        (5411009, "SSL connection failed."),
        (5411010, "SSL server cert needed."),
        (5411011, "Unsupportted request.")
    ]
)

func getErrorMsg(code: Int32): String {
    if (let Some(v) <- getUniversalErrorMsg(code)) {
        return v
    } else if (ERROR_CODE_MAP.contains(code)) {
        return ERROR_CODE_MAP[code]
    } else {
        return "Unknown error"
    }
}

func codeTransform(code: Int32): Int32 {
    if (code == MSERR_UNKNOWN) {
        return MEDIA_MEMORY_ERROR
    } else if (code == MSERR_INVALID_VAL) {
        return MEDIA_OPERATION_ERROR
    }
    return code
}

func throwIfNotSuccess(code: Int32, className: String, funcName: String): Unit {
    if (code != SUCCESS_CODE) {
        let errorCode = codeTransform(code)
        AV_PLAYER_LOG.error("${className} ${funcName} failed: ${getErrorMsg(errorCode)}")
        throw BusinessException(errorCode, "${getErrorMsg(errorCode)}")
    }
}

// ============================================================================
// 共享 helper：AsyncCallback 封装与回调注册/注销（AVPlayer/AVRecorder/AVTranscoder/SoundPool 共用）
// ============================================================================

// AsyncCallback<Unit> 统一回调：成功 callback(None, None)；失败以 BusinessException 回调（不抛出）
func invokeAsyncCallbackUnit(callback: AsyncCallback<Unit>, errCode: Int32, className: String, funcName: String): Unit {
    if (errCode == SUCCESS_CODE) {
        callback(None, None)
    } else {
        let errorCode = codeTransform(errCode)
        AV_PLAYER_LOG.error("${className} ${funcName} failed: ${getErrorMsg(errorCode)}")
        callback(Some(BusinessException(errorCode, getErrorMsg(errorCode))), None)
    }
}

// AsyncCallback<T> 带数据回调：成功 callback(None, Some(data))；失败以 BusinessException 回调（不抛出）
func invokeAsyncCallbackData<T>(callback: AsyncCallback<T>, errCode: Int32, data: T,
    className: String, funcName: String): Unit {
    if (errCode == SUCCESS_CODE) {
        callback(None, Some(data))
    } else {
        let errorCode = codeTransform(errCode)
        AV_PLAYER_LOG.error("${className} ${funcName} failed: ${getErrorMsg(errorCode)}")
        callback(Some(BusinessException(errorCode, getErrorMsg(errorCode))), None)
    }
}

// 回调查重（按引用相等）
func findCallbackObject(list: ArrayList<(CallbackObject, Int64)>, callback: CallbackObject): Bool {
    for (item in list) {
        if (refEq(callback, item[0])) {
            return true
        }
    }
    return false
}

// 从注册表移除指定回调（按引用相等）
func removeCallbackObject(list: ArrayList<(CallbackObject, Int64)>, callback: CallbackObject): Unit {
    list.removeIf({item => refEq(item[0], callback)})
}

// native 层每事件为单槽存储（后注册覆盖先注册，与 ArkTS NAPI refMap_[name] = ref 同构）：
// 新注册生效后同步收敛注册表（清空已被 native 覆盖的历史死条目），保证被覆盖回调 off 后
// 可重新注册生效（对齐 ArkTS 语义：off/覆盖后重新 on 同一回调立即恢复生效）
func replaceMediaCallback(callbackList: ArrayList<(CallbackObject, Int64)>, callback: CallbackObject,
    lambdaId: Int64): Unit {
    callbackList.clear()
    callbackList.add((callback, lambdaId))
}

// off 精确注销：按引用匹配用户回调，反查 lambdaId 调用 FfiXxxOff(id, lambdaId)
func offMediaCallback(callbackList: ArrayList<(CallbackObject, Int64)>, onOffMutex: Mutex,
    callback: CallbackObject, offFunc: CFunc<(Int64, Int64) -> Int32>, id: Int64, className: String): Unit {
    synchronized(onOffMutex) {
        var targetId: ?Int64 = None
        for (item in callbackList) {
            if (refEq(item[0], callback)) {
                targetId = item[1]
                break
            }
        }
        match (targetId) {
            case Some(lambdaId) =>
                let errCode = unsafe { offFunc(id, lambdaId) }
                throwIfNotSuccess(errCode, className, "off")
                removeCallbackObject(callbackList, callback)
            case None =>
                AV_PLAYER_LOG.error("${className} off failed: The callback is not registered")
        }
    }
}

// off 全注销：调用 FfiXxxOffAll(id) 并清空注册表
func offMediaCallbackAll(callbackList: ArrayList<(CallbackObject, Int64)>, onOffMutex: Mutex,
    offAllFunc: CFunc<(Int64) -> Int32>, id: Int64, className: String): Unit {
    synchronized(onOffMutex) {
        if (callbackList.size == 0) {
            AV_PLAYER_LOG.error("${className} off failed: The event is not registered")
            return
        }
        let errCode = unsafe { offAllFunc(id) }
        throwIfNotSuccess(errCode, className, "offAll")
        callbackList.clear()
    }
}

// AVRecorder 专用 off 精确注销：FFI 为 (id, type, callbackId) 三参签名
func offRecorderCallback(callbackList: ArrayList<(CallbackObject, Int64)>, onOffMutex: Mutex,
    callback: CallbackObject, offFunc: CFunc<(Int64, Int32, Int64) -> Int32>, eventType: Int32,
    id: Int64, className: String): Unit {
    synchronized(onOffMutex) {
        var targetId: ?Int64 = None
        for (item in callbackList) {
            if (refEq(item[0], callback)) {
                targetId = item[1]
                break
            }
        }
        match (targetId) {
            case Some(lambdaId) =>
                let errCode = unsafe { offFunc(id, eventType, lambdaId) }
                throwIfNotSuccess(errCode, className, "off")
                removeCallbackObject(callbackList, callback)
            case None =>
                AV_PLAYER_LOG.error("${className} off failed: The callback is not registered")
        }
    }
}

@!Hide[isChecked: true]
internal enum PixelFormat {
    @!Hide[isChecked: true]
    Rgb565
    |
    @!Hide[isChecked: true]
    Rgba8888
    |
    @!Hide[isChecked: true]
    Rgb888
    | ...
}

/**
 * Media file descriptor. The caller needs to ensure that the fd is valid and
 * the offset and length are correct.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.Multimedia.Media.Core"
]
public class AVFileDescriptor {
    /**
     * The file descriptor of audio or video source from file system. The caller
     * is responsible to close the file descriptor.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public var fd: Int32

    /**
     * The offset into the file where the data to be read, in bytes. By default,
     * the offset is zero.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public var offset: Int64

    /**
     * The length in bytes of the data to be read. By default, the length is the
     * rest of bytes in the file from the offset.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public var length: Int64

    /**
     * AVFileDescriptor constructor.
     * @param { Int32 } fd - The file descriptor of audio or video source from file system.
     * @param { Int64 } [offset] - The offset into the file where the data to be read, in bytes. By default,
     * the offset is zero.
     * @param { Int64 } [length] - The length in bytes of the data to be read. By default, the length is the
     * rest of bytes in the file from the offset.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public init(
        fd: Int32,
        offset!: Int64 = 0,
        length!: Int64 = -1
    ) {
        this.fd = fd
        this.offset = offset
        this.length = length
    }
}

/**
 * Defines the format parameters of the video thumbnail to be obtained.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
]
public class PixelMapParams {
    /**
     * Width of the thumbnail. The value must be greater than 0 and less than or equal to the width of the original
     * video. Otherwise, the returned thumbnail will not be scaled.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
    ]
    public var width: Int32

    /**
     * Height of the thumbnail. The value must be greater than 0 and less than or equal to the height of the original
     * video. Otherwise, the returned thumbnail will not be scaled.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
    ]
    public var height: Int32

    @!Hide[isChecked: true]
    internal var colorFormat: PixelFormat = PixelFormat.Rgba8888

    @!Hide[isChecked: true]
    internal var autoFlip: Bool = false

    /**
     * PixelMapParams constructor.
     * @param { Int32 } [width] - Width of the thumbnail.The default value is -1.
     * @param { Int32 } [height] - Height of the thumbnail.The default value is -1.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
    ]
    public init(width!: Int32 = -1, height!: Int32 = -1) {
        this.width = width
        this.height = height
    }
}

/**
 * Enumerates the relationship between the video frame and the time at which the video thumbnail is obtained.
 *
 * The time passed in for obtaining the thumbnail may be different from the time of the video frame for which
 * the thumbnail is actually obtained. Therefore, you need to specify their relationship.
 */
@Derive[ToString, Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
]
public enum AVImageQueryOptions {
    /**
     * The key frame at or next to the specified time is selected.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
    ]
    AvImageQueryNextSync
    |

    /**
     * The key frame at or prior to the specified time is selected.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
    ]
    AvImageQueryPreviousSync
    |

    /**
     * The key frame closest to the specified time is selected.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
    ]
    AvImageQueryClosestSync
    |

    /**
     * The frame (not necessarily a key frame) closest to the specified time is selected.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
    ]
    AvImageQueryClosest
    | ...

    func getValue(): Int32 {
        match (this) {
            case AvImageQueryNextSync => 0
            case AvImageQueryPreviousSync => 1
            case AvImageQueryClosestSync => 2
            case AvImageQueryClosest => 3
            case _ => throw BusinessException(5400106, "The type is not supported.")
        }
    }
}
