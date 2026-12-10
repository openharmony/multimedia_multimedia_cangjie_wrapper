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

import std.collection.{ArrayList, HashMap}
import std.sync.Mutex
import ohos.ffi.*
import ohos.hilog.HilogChannel
import ohos.callback_invoke.{Callback1Argument, CallbackObject}
import ohos.business_exception.{BusinessException, getUniversalErrorMsg}

const LOG_CORE: UInt32 = 3
const LOG_TAG_DOMAIN_ID_AUDIO: UInt32 = 0xD002B12
let AUDIO_LOG = HilogChannel(LOG_CORE, LOG_TAG_DOMAIN_ID_AUDIO, "multimedia audio")

const ERR_INPUT_INVALID: Int32 = 401
const ERR_INVALID_PARAM: Int32 = 6800101
const ERR_NO_MEMORY: Int32 = 6800102
const ERR_ILLEGAL_STATE: Int32 = 6800103
const ERR_UNSUPPORTED: Int32 = 6800104
const ERR_TIMEOUT: Int32 = 6800105
const ERR_STREAM_LIMIT: Int32 = 6800201
const ERR_SYSTEM: Int32 = 6800301
// Internal FFI result for native registration failures already logged by C++.
const CALLBACK_NOT_REGISTERED: Int32 = 1
const INVALID_FRAME: Int64 = 0

let ERROR_CODE_MAP = HashMap<Int32, String>(
    [(ERR_INVALID_PARAM, "Invalid parameter."), (ERR_NO_MEMORY, "Memory allocation failure."),
        (ERR_ILLEGAL_STATE, "Unsupported state."), (ERR_UNSUPPORTED, "Unsupported parameter value."),
        (ERR_TIMEOUT, "Processing timeout."), (ERR_STREAM_LIMIT, "Too many audio streams."),
        (ERR_SYSTEM, "System error.")])

func getErrorMsg(code: Int32): String {
    if (let Some(v) <- getUniversalErrorMsg(code)) {
        return v
    } else if (ERROR_CODE_MAP.contains(code)) {
        return ERROR_CODE_MAP[code]
    } else {
        return "Unknown error. Error code is ${code}"
    }
}

func successOrThrow(errCode: Int32): Unit {
    if (errCode != SUCCESS_CODE) {
        throw BusinessException(errCode, getErrorMsg(errCode))
    }
}

func checkRet(errCode: Int32, message: String): Unit {
    if (errCode != SUCCESS_CODE) {
        throw BusinessException(errCode, message + " " + getErrorMsg(errCode))
    }
}

func audioCallbackRegistered(errorCode: Int32, message: String): Bool {
    if (errorCode == CALLBACK_NOT_REGISTERED) {
        return false
    }
    checkRet(errorCode, message)
    true
}

func audioQueryResult<C, T>(errorCode: Int32, value: C, convert: (C) -> T): ?T where C <: CType {
    if (errorCode != SUCCESS_CODE) {
        AUDIO_LOG.error("Audio query failed, code: ${errorCode}")
        return None
    }
    try {
        Some(convert(value))
    } catch (_: BusinessException) {
        AUDIO_LOG.error("Failed to convert audio query result")
        None
    }
}

@C
struct CAudioStreamInfo {
    CAudioStreamInfo(
        let channels: Int32,
        let encodingType: Int32,
        let sampleFormat: Int32,
        let samplingRate: Int32,
        let channelLayout: Int64
    ) {}
}

@C
struct CAudioCapturerInfo {
    CAudioCapturerInfo(let capturerFlags: Int32, let source: Int32) {}
}

@C
struct CAudioCapturerOptions {
    CAudioCapturerOptions(let audioCapturerInfo: CAudioCapturerInfo, let audioStreamInfo: CAudioStreamInfo) {}
}

@C
struct CAudioCapturerChangeInfo {
    CAudioCapturerChangeInfo(let audioCapturerInfo: CAudioCapturerInfo, let deviceDescriptors: CArrDeviceDescriptor,
        let streamId: Int32, let muted: Bool) {}

    func free() {
        freeCArrDeviceDescriptor(this.deviceDescriptors)
    }
}

@C
struct CAudioRendererInfo {
    CAudioRendererInfo(let usage: Int32, let rendererFlags: Int32) {}
}

@C
struct CAudioRendererOptions {
    CAudioRendererOptions(let audioRendererInfo: CAudioRendererInfo, let audioStreamInfo: CAudioStreamInfo,
        let privacyType: Int32) {}
}

@C
struct CAudioRendererChangeInfo {
    CAudioRendererChangeInfo(let rendererInfo: CAudioRendererInfo, let deviceDescriptors: CArrDeviceDescriptor,
        let streamId: Int32) {}

    func free() {
        freeCArrDeviceDescriptor(this.deviceDescriptors)
    }
}

@C
struct CAudioSessionStrategy {
    CAudioSessionStrategy(let concurrencyMode: Int32) {}
}

@C
struct CAudioSessionDeactiveEvent {
    CAudioSessionDeactiveEvent(let deactiveReason: Int32) {}
}

@C
struct COptionArr {
    COptionArr(let arr: CArrI32, let hasValue: Bool) {}
}

@C
struct CAudioDeviceDescriptor {
    CAudioDeviceDescriptor(
        let address: CString,
        let channelCounts: CArrI32,
        let channelMasks: CArrI32,
        let deviceRole: Int32,
        let deviceType: Int32,
        let displayName: CString,
        let encodingTypes: COptionArr,
        let id: Int32,
        let name: CString,
        let sampleRates: CArrI32
    ) {}

    func free() {
        unsafe {
            LibC.free(address)
            LibC.free(displayName)
            LibC.free(name)
            LibC.free<Int32>(channelCounts.head)
            LibC.free<Int32>(channelMasks.head)
            LibC.free<Int32>(encodingTypes.arr.head)
            LibC.free<Int32>(sampleRates.head)
        }
    }
}

@C
struct CArrDeviceDescriptor {
    CArrDeviceDescriptor(let head: CPointer<CAudioDeviceDescriptor>, let size: Int64) {}

    func toAudioDeviceDescriptors(): AudioDeviceDescriptors {
        unsafe { cArr2cjArr<CAudioDeviceDescriptor, AudioDeviceDescriptor>(size, head, {i => AudioDeviceDescriptor(i)}) }
    }
}

@C
struct CArrAudioCapturerChangeInfo {
    CArrAudioCapturerChangeInfo(let head: CPointer<CAudioCapturerChangeInfo>, let size: Int64) {}

    func toAudioCapturerChangeInfoArray(): AudioCapturerChangeInfoArray {
        unsafe {
            cArr2cjArr<CAudioCapturerChangeInfo, AudioCapturerChangeInfo>(size, head, {i => AudioCapturerChangeInfo(i)})
        }
    }
}

@C
struct CArrAudioRendererChangeInfo {
    CArrAudioRendererChangeInfo(let head: CPointer<CAudioRendererChangeInfo>, let size: Int64) {}

    func toAudioRendererChangeInfoArray(): AudioRendererChangeInfoArray {
        unsafe {
            cArr2cjArr<CAudioRendererChangeInfo, AudioRendererChangeInfo>(size, head, {i => AudioRendererChangeInfo(i)})
        }
    }
}

@C
struct CInterruptEvent {
    CInterruptEvent(let eventType: Int32, let forceType: Int32, let hintType: Int32) {}

    func toInterruptEvent(): InterruptEvent {
        InterruptEvent(this)
    }
}

@C
struct CMicStateChangeEvent {
    CMicStateChangeEvent(let mute: Bool) {}

    func toMicStateChangeEvent(): MicStateChangeEvent {
        MicStateChangeEvent(this)
    }
}

@C
struct CDeviceChangeAction {
    CDeviceChangeAction(let deviceDescriptors: CArrDeviceDescriptor, let changeType: Int32) {}

    func free() {
        freeCArrDeviceDescriptor(this.deviceDescriptors)
    }
}

@C
struct CAudioStreamDeviceChangeInfo {
    CAudioStreamDeviceChangeInfo(let changeReason: Int32, let devices: CArrDeviceDescriptor) {}

    func free() {
        freeCArrDeviceDescriptor(this.devices)
    }
}

func freeCArrDeviceDescriptor(arr: CArrDeviceDescriptor): Unit {
    unsafe {
        if (arr.head.isNotNull()) {
            for (i in 0..arr.size) {
                arr.head.read(i).free()
            }
            LibC.free<CAudioDeviceDescriptor>(arr.head)
        }
    }
}

func freeCArrAudioRendererChangeInfo(arr: CArrAudioRendererChangeInfo): Unit {
    unsafe {
        if (arr.head.isNotNull()) {
            for (i in 0..arr.size) {
                arr.head.read(i).free()
            }
            LibC.free<CAudioRendererChangeInfo>(arr.head)
        }
    }
}

func freeCArrAudioCapturerChangeInfo(arr: CArrAudioCapturerChangeInfo): Unit {
    unsafe {
        if (arr.head.isNotNull()) {
            for (i in 0..arr.size) {
                arr.head.read(i).free()
            }
            LibC.free<CAudioCapturerChangeInfo>(arr.head)
        }
    }
}

func toAudioEffectInfoArray(arr: CArrI32): AudioEffectInfoArray {
    unsafe { cArr2cjArr<Int32, AudioEffectMode>(arr.size, arr.head, {i => AudioEffectMode.parse(i)}) }
}

func indexOfCallback(callbacks: ArrayList<CallbackObject>, callback: CallbackObject): Int64 {
    for (i in 0..callbacks.size) {
        if (refEq(callbacks[i], callback)) {
            return i
        }
    }
    return -1
}

private class AudioFrameRegistration {
    let callback: Callback1Argument<Int64>

    init(callback: Callback1Argument<Int64>) {
        this.callback = callback
    }
}

class AudioFrameSubscription {
    private let mutex = Mutex()
    private var registration: ?AudioFrameRegistration = None

    func register(callback: Callback1Argument<Int64>, replaceExisting: Bool, subscribe: (Int64) -> Unit): Bool {
        synchronized(mutex) {
            if (!replaceExisting && registration.isSome()) {
                return false
            }
            let next = AudioFrameRegistration(callback)
            let param = Callback1Param<Int64, Unit>({frame => dispatch(next, frame)})
            // Native frame callbacks are posted asynchronously, so dispatch can wait for registration to finish.
            subscribe(param.getID())
            registration = Some(next)
            true
        }
    }

    func unregister(callback: ?Callback1Argument<Int64>, unsubscribe: () -> Unit): Unit {
        synchronized(mutex) {
            let current = registration ?? return ()
            if (let Some(target) <- callback && !refEq(target, current.callback)) {
                return
            }
            unsubscribe()
            registration = None
        }
    }

    private func dispatch(source: AudioFrameRegistration, frame: Int64): Unit {
        let isCurrent = synchronized(mutex) {
            if (let Some(current) <- registration) {
                refEq(current, source)
            } else {
                false
            }
        }
        if (isCurrent) {
            source.callback.invoke(None, frame)
        }
    }
}
