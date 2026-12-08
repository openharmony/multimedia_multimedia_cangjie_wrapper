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
import ohos.callback_invoke.{Callback1Argument, CallbackObject}
import ohos.business_exception.{BusinessException, AsyncCallback}
import ohos.ffi.{RemoteDataLite, releaseFFIData, Callback1Param, SUCCESS_CODE, CArrUI8, cArr2cjArr}
import std.collection.{ArrayList, HashMap}
import std.sync.{AtomicBool, Mutex, SyncCounter}

const CAPTURER_CALLBACK_AUDIO_CAPTURER_CHANGE: Int32 = 0
const CAPTURER_CALLBACK_AUDIO_INTERRUPT: Int32 = 1
const CAPTURER_CALLBACK_INPUT_DEVICE_CHANGE: Int32 = 2
const CAPTURER_CALLBACK_MARK_REACH: Int32 = 3
const CAPTURER_CALLBACK_PERIOD_REACH: Int32 = 4
const CAPTURER_CALLBACK_READ_DATA: Int32 = 5
const CAPTURER_CALLBACK_STATE_CHANGE: Int32 = 6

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
    private let audioCapturerImpl: AudioCapturerImpl

    init(instanceId: Int64) {
        audioCapturerImpl = AudioCapturerImpl(instanceId)
    }

    func getID(): Int64 {
        audioCapturerImpl.getId()
    }

    /**
     * Audio capturer state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public prop state: AudioState {
        get() {
            if (audioCapturerImpl.isReleased.load()) {
                return AudioState.StateReleased
            }
            var errorCode = SUCCESS_CODE
            let val = unsafe { FfiMMAAudioCapturerGetState(getID(), inout errorCode) }
            // A concurrent release can remove the native handle during this lookup.
            if (errorCode != SUCCESS_CODE && audioCapturerImpl.isReleased.load()) {
                return AudioState.StateReleased
            }
            AudioState.parse(val)
        }
    }

    /**
     * Obtains the audio capturer information. This API returns the result synchronously.
     *
     * @returns { ?AudioCapturerInfo } Audio capturer information, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func getCapturerInfoSync(): ?AudioCapturerInfo {
        var errorCode = SUCCESS_CODE
        let result = unsafe { FfiMMAAudioCapturerGetCapturerInfo(getID(), inout errorCode) }
        audioQueryResult(errorCode, result) { value => AudioCapturerInfo(value) }
    }

    /**
     * Obtains the stream information of this audio capturer. This API returns the result synchronously.
     *
     * @returns { ?AudioStreamInfo } Stream information, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func getStreamInfoSync(): ?AudioStreamInfo {
        var errorCode = SUCCESS_CODE
        let result = unsafe { FfiMMAAudioCapturerGetStreamInfo(getID(), inout errorCode) }
        audioQueryResult(errorCode, result) { value => AudioStreamInfo(value) }
    }

    /**
     * Obtains the stream ID of this audio capturer. This API returns the result synchronously.
     *
     * @returns { ?UInt32 } Stream ID, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func getAudioStreamIdSync(): ?UInt32 {
        var errorCode = SUCCESS_CODE
        let result = unsafe { FfiMMAAudioCapturerGetStreamId(getID(), inout errorCode) }
        audioQueryResult(errorCode, result) { value => value }
    }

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
    public func start(callback: AsyncCallback<Unit>): Unit {
        audioCapturerImpl.enqueueLifecycleOperation(callback) {
            var errorCode = SUCCESS_CODE
            unsafe { FfiMMAAudioCapturerStart(getID(), inout errorCode) }
            errorCode
        }
    }

    /**
     * Obtains the timestamp and position information of an input audio stream. This API returns the result
     * synchronously.
     *
     * @returns { ?AudioTimestampInfo } Timestamp and frame position on success, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func getAudioTimestampInfoSync(): ?AudioTimestampInfo {
        var framePos: Int64 = 0
        var timestamp: Int64 = 0
        let success = unsafe { FfiMMAAudioCapturerGetAudioTimestampInfo(getID(), inout framePos, inout timestamp) }
        if (!success) {
            return None
        }
        Some(AudioTimestampInfo(framePos, timestamp))
    }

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
    public func stop(callback: AsyncCallback<Unit>): Unit {
        audioCapturerImpl.enqueueLifecycleOperation(callback) {
            var errorCode = SUCCESS_CODE
            unsafe { FfiMMAAudioCapturerStop(getID(), inout errorCode) }
            errorCode
        }
    }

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
    public func release(callback: AsyncCallback<Unit>): Unit {
        audioCapturerImpl.enqueueLifecycleOperation(callback) {
            let id = getID()
            var errorCode = SUCCESS_CODE
            unsafe { FfiMMAAudioCapturerRelease(id, inout errorCode) }
            if (errorCode == SUCCESS_CODE) {
                audioCapturerImpl.isReleased.store(true)
                releaseFFIData(id)
            }
            errorCode
        }
    }

    /**
     * Obtains a reasonable minimum buffer size in bytes for capturing. This API returns the result synchronously.
     *
     * @returns { ?UInt32 } Buffer size, in bytes, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func getBufferSizeSync(): ?UInt32 {
        var errorCode = SUCCESS_CODE
        let result = unsafe { FfiMMAAudioCapturerGetBufferSize(getID(), inout errorCode) }
        audioQueryResult(errorCode, result) { value => value }
    }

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
    public func getOverflowCountSync(): UInt32 {
        let count: UInt32
        unsafe {
            var errorCode = SUCCESS_CODE
            count = FfiMMAAudioCapturerGetOverflowCount(getID(), inout errorCode)
            // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
        }
        count
    }

    /**
     * Obtains the information of the current input devices. This API returns the result synchronously.
     *
     * @returns { ?AudioDeviceDescriptors } An array of the audio device descriptors.
     *     Returns Some([]) if the result is empty, and None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func getCurrentInputDevices(): ?AudioDeviceDescriptors {
        var errorCode = SUCCESS_CODE
        let result = unsafe { FfiMMAAudioCapturerGetInputDevicesSync(getID(), inout errorCode) }
        try {
            audioQueryResult(errorCode, result) { value => value.toAudioDeviceDescriptors() }
        } finally {
            freeCArrDeviceDescriptor(result)
        }
    }

    /**
     * Obtains the configuration changes of the current audio capturer. This API returns the result synchronously.
     *
     * @returns { ?AudioCapturerChangeInfo } Configuration changes of the audio capturer, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func getCurrentAudioCapturerChangeInfo(): ?AudioCapturerChangeInfo {
        var errorCode = SUCCESS_CODE
        let result = unsafe { FfiMMAAudioCapturerGetAudioCapturerChangeInfoSync(getID(), inout errorCode) }
        try {
            audioQueryResult(errorCode, result) { value => AudioCapturerChangeInfo(value) }
        } finally {
            result.free()
        }
    }

    /**
     * Subscribes to mark reached events. When the number of frames captured reaches the value of the frame parameter,
     * the callback is invoked.
     * A new registration replaces the previous callback and frame position.
     *
     * @param { Int64 } frame - Number of frames to trigger the event. The value must be greater than 0.
     * @param { Callback1Argument<Int64> } callback - Callback invoked when the event is triggered.
     * @throws { BusinessException } 6800101 - The frame value must be greater than 0.
     * @throws { BusinessException } 6800301 - Failed to register the callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func onMarkReach(frame: Int64, callback: Callback1Argument<Int64>): Unit {
        if (frame <= 0) {
            checkRet(ERR_INVALID_PARAM, "[AudioCapturer] onMarkReach:")
        }
        audioCapturerImpl.markSubscription.register(callback, true) { callbackId =>
            subscribe(CAPTURER_CALLBACK_MARK_REACH, frame, callbackId)
        }
    }

    /**
     * Unsubscribes from the mark reached events.
     *
     * @param { Callback1Argument<Int64> } [callback] - Callback invoked when the event is triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func offMarkReach(callback!: ?Callback1Argument<Int64> = None): Unit {
        audioCapturerImpl.markSubscription.unregister(callback) { =>
            var errorCode = SUCCESS_CODE
            unsafe { FfiMMAAudioCapturerOff(getID(), CAPTURER_CALLBACK_MARK_REACH, inout errorCode) }
            if (errorCode != SUCCESS_CODE) {
                AUDIO_LOG.error("AudioCapturer failed to unregister mark callback: ${errorCode}")
            }
        }
    }

    /**
     * Subscribes to period reached events. When the period of frame capturing reaches the value of frame parameter,
     * the callback is invoked.
     * Unsubscribe before registering another callback.
     *
     * @param { Int64 } frame - Period during which frame capturing is listened. The value must be greater than 0.
     * @param { Callback1Argument<Int64> } callback - Callback invoked when the event is triggered.
     * @throws { BusinessException } 6800101 - The frame value must be greater than 0.
     * @throws { BusinessException } 6800103 - A period reached callback is already registered.
     * @throws { BusinessException } 6800301 - Failed to register the callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func onPeriodReach(frame: Int64, callback: Callback1Argument<Int64>): Unit {
        if (frame <= 0) {
            checkRet(ERR_INVALID_PARAM, "[AudioCapturer] onPeriodReach:")
        }
        let registered = audioCapturerImpl.periodSubscription.register(callback, false) { callbackId =>
            subscribe(CAPTURER_CALLBACK_PERIOD_REACH, frame, callbackId)
        }
        if (!registered) {
            checkRet(ERR_ILLEGAL_STATE, "[AudioCapturer] onPeriodReach:")
        }
    }

    /**
     * Unsubscribes from period reached events.
     *
     * @param { Callback1Argument<Int64> } [callback] - Callback invoked when the event is triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func offPeriodReach(callback!: ?Callback1Argument<Int64> = None): Unit {
        audioCapturerImpl.periodSubscription.unregister(callback) { =>
            var errorCode = SUCCESS_CODE
            unsafe { FfiMMAAudioCapturerOff(getID(), CAPTURER_CALLBACK_PERIOD_REACH, inout errorCode) }
            if (errorCode != SUCCESS_CODE) {
                AUDIO_LOG.error("AudioCapturer failed to unregister period callback: ${errorCode}")
            }
        }
    }

    /**
     * Subscribes audio state change event callback.
     *
     * @param { Callback1Argument<AudioState> } callback - Callback used to listen for the audio state change event.
     * @throws { BusinessException } 6800301 - Thrown synchronously if registering the callback fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func onStateChange(callback: Callback1Argument<AudioState>): Unit {
        commonSubscribe1Arg(CAPTURER_CALLBACK_STATE_CHANGE, callback) {state: Int32 =>
            AudioState.parse(state)}
    }

    /**
     * Unsubscribes audio state change event callback.
     *
     * @param { Callback1Argument<AudioState> } [callback] - Callback used to listen for the audio state change event.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func offStateChange(callback!: ?Callback1Argument<AudioState> = None): Unit {
        commonUnsubscribe(CAPTURER_CALLBACK_STATE_CHANGE, callback)
    }

    /**
     * Listens for audio interrupt events. This method uses a callback to get interrupt events. The interrupt event is
     * triggered when audio recording is interrupted.
     *
     * @param { Callback1Argument<InterruptEvent> } callback - Callback used to listen for interrupt callback.
     * @throws { BusinessException } 6800301 - Thrown synchronously if registering the callback fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt",
        throwexception: true
    ]
    public func onAudioInterrupt(callback: Callback1Argument<InterruptEvent>): Unit {
        commonSubscribe1Arg(CAPTURER_CALLBACK_AUDIO_INTERRUPT, callback) {
            event: CInterruptEvent => event.toInterruptEvent()}
    }

    /**
     * Unsubscribes from the audio interruption event. This API uses an asynchronous callback to return the result.
     *
     * @param { Callback1Argument<InterruptEvent> } [callback] - Callback used to return the event information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt"
    ]
    public func offAudioInterrupt(callback!: ?Callback1Argument<InterruptEvent> = None): Unit {
        commonUnsubscribe(CAPTURER_CALLBACK_AUDIO_INTERRUPT, callback)
    }

    /**
     * Subscribes input device change event callback.
     * The event is triggered when input device change for this stream.
     * If the audio service cannot register the listener, the system logs the error.
     *
     * @param { Callback1Argument<AudioDeviceDescriptors> } callback - Callback used to listen device change event.
     * @throws { BusinessException } 6800301 - The native object or callback bridge is unavailable. Thrown synchronously.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onInputDeviceChange(callback: Callback1Argument<AudioDeviceDescriptors>): Unit {
        commonSubscribe1Arg(CAPTURER_CALLBACK_INPUT_DEVICE_CHANGE, callback) {
            devices: CArrDeviceDescriptor => devices.toAudioDeviceDescriptors()}
    }

    /**
     * Unsubscribes input device change event callback.
     *
     * @param { Callback1Argument<AudioDeviceDescriptors> } [callback] - Callback used in subscribe.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func offInputDeviceChange(callback!: ?Callback1Argument<AudioDeviceDescriptors> = None): Unit {
        commonUnsubscribe(CAPTURER_CALLBACK_INPUT_DEVICE_CHANGE, callback)
    }

    /**
     * Subscribes audio capturer info change event callback.
     * The event is triggered when input device change for this stream.
     * If the audio service cannot register the listener, the system logs the error.
     *
     * @param { Callback1Argument<AudioCapturerChangeInfo> } callback - Callback used to listen device change event.
     * @throws { BusinessException } 6800301 - The native object or callback bridge is unavailable. Thrown synchronously.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func onAudioCapturerChange(callback: Callback1Argument<AudioCapturerChangeInfo>): Unit {
        commonSubscribe1Arg(CAPTURER_CALLBACK_AUDIO_CAPTURER_CHANGE, callback) {
            info: CAudioCapturerChangeInfo => AudioCapturerChangeInfo(info)}
    }

    /**
     * Unsubscribes audio capturer info change event callback.
     *
     * @param { Callback1Argument<AudioCapturerChangeInfo> } [callback] - Callback used in subscribe.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func offAudioCapturerChange(callback!: ?Callback1Argument<AudioCapturerChangeInfo> = None): Unit {
        commonUnsubscribe(CAPTURER_CALLBACK_AUDIO_CAPTURER_CHANGE, callback)
    }

    /**
     * Subscribes to the audio data read event. The event is triggered when the audio buffer is available for reading
     * more data.
     *
     * @param { Callback1Argument<ArrayBuffer> } callback - Callback with the buffer to read.
     * @throws { BusinessException } 6800301 - Thrown if subscribing to audio data read events fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func onReadData(callback: Callback1Argument<ArrayBuffer>): Unit {
        commonSubscribe1Arg(CAPTURER_CALLBACK_READ_DATA, callback) {
            event: CArrUI8 =>
                let bytes = unsafe { cArr2cjArr<UInt8, UInt8>(event.size, event.head, {i => i}) }
                ArrayBuffer(bytes)
        }
    }

    /**
     * Unsubscribes from the audio data read event.
     *
     * @param { Callback1Argument<ArrayBuffer> } [callback] - Callback used in subscribe.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func offReadData(callback!: ?Callback1Argument<ArrayBuffer> = None): Unit {
        commonUnsubscribe(CAPTURER_CALLBACK_READ_DATA, callback)
    }

    private func commonSubscribe1Arg<CT, T>(callbackType: Int32, callback: Callback1Argument<T>,
        ctor: (CT) -> T) where CT <: CType {
        synchronized(audioCapturerImpl.mapMutex) {
            if (let Some(callbacks) <- audioCapturerImpl.callbackMap.get(callbackType)) {
                addListener(callbacks, callback)
                return
            }
            let wrapper = {ctype: CT => dispatch<T>(callbackType, ctor(ctype))}
            let callbackId = Callback1Param<CT, Unit>(wrapper).getID()
            let errorCode = subscribeNative(callbackType, INVALID_FRAME, callbackId)
            if (!audioCallbackRegistered(errorCode, "[AudioCapturer] on:")) {
                return
            }
            let callbacks = ArrayList<CallbackObject>()
            callbacks.add(callback)
            audioCapturerImpl.callbackMap[callbackType] = callbacks
        }
    }

    private func subscribe(callbackType: Int32, frame: Int64, callbackId: Int64): Unit {
        checkRet(subscribeNative(callbackType, frame, callbackId), "[AudioCapturer] on:")
    }

    private func subscribeNative(callbackType: Int32, frame: Int64, callbackId: Int64): Int32 {
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAAudioCapturerSubscribe(getID(), callbackType, callbackId, frame, inout errorCode) }
        errorCode
    }

    private func addListener(callbacks: ArrayList<CallbackObject>, callback: CallbackObject): Unit {
        if (indexOfCallback(callbacks, callback) < 0) {
            callbacks.add(callback)
        }
    }

    private func commonUnsubscribe<C>(callbackType: Int32, callback: ?C): Unit where C <: CallbackObject {
        synchronized(audioCapturerImpl.mapMutex) {
            let callbacks = audioCapturerImpl.callbackMap.get(callbackType) ?? return ()
            if (let Some(cb) <- callback) {
                let idx = indexOfCallback(callbacks, cb)
                if (idx >= 0) {
                    callbacks.remove(at: idx)
                }
            } else {
                callbacks.clear()
            }
        }
    }

    private func dispatch<T>(callbackType: Int32, value: T): Unit {
        let callbacks = synchronized(audioCapturerImpl.mapMutex) {
            (audioCapturerImpl.callbackMap.get(callbackType) ?? ArrayList<CallbackObject>()).toArray()
        }
        invokeListeners<T>(callbacks, value)
    }

    private func invokeListeners<T>(callbacks: Array<CallbackObject>, value: T): Unit {
        for (caller in callbacks) {
            if (let Some(cb) <- (caller as Callback1Argument<T>)) {
                cb.invoke(None, value)
            }
        }
    }
}

class AudioCapturerImpl <: RemoteDataLite {
    private let lifecycleMutex = Mutex()
    private var lastLifecycleOperation: ?SyncCounter = None
    let isReleased = AtomicBool(false)
    let mapMutex = Mutex()
    let markSubscription = AudioFrameSubscription()
    let periodSubscription = AudioFrameSubscription()
    let callbackMap = HashMap<Int32, ArrayList<CallbackObject>>()

    init(instanceId: Int64) {
        super(instanceId)
    }

    ~init() {
        if (!isReleased.load()) {
            releaseFFIData(myDataId)
        }
    }

    func enqueueLifecycleOperation(callback: AsyncCallback<Unit>, operation: () -> Int32): Unit {
        let complete = SyncCounter(1)
        let previous = synchronized(lifecycleMutex) {
            let pending = lastLifecycleOperation
            lastLifecycleOperation = Some(complete)
            pending
        }
        spawn {
            let errorCode = try {
                previous?.waitUntilZero()
                operation()
            } finally {
                // Let the next operation proceed before invoking application code.
                complete.dec()
            }
            if (errorCode == SUCCESS_CODE) {
                callback(None, Some(()))
            } else {
                callback(Some(BusinessException(errorCode, getErrorMsg(errorCode))), None)
            }
        }
    }

    func getId(): Int64 {
        getID()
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
    private let audioCapturerInfoImpl: AudioCapturerInfoImpl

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
    public init(source: SourceType, capturerFlags: Int32) {
        audioCapturerInfoImpl = AudioCapturerInfoImpl(source, capturerFlags)
    }

    init(cInfo: CAudioCapturerInfo) {
        audioCapturerInfoImpl = AudioCapturerInfoImpl(cInfo)
    }

    /**
     * Audio source type.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop source: SourceType {
        get() {
            audioCapturerInfoImpl._source
        }
        set(v) {
            audioCapturerInfoImpl._source = v
        }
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
            audioCapturerInfoImpl._capturerFlags
        }
        set(v) {
            audioCapturerInfoImpl._capturerFlags = v
        }
    }

    func toCAudioCapturerInfo(): CAudioCapturerInfo {
        let source = audioCapturerInfoImpl._source
        // Pass the native invalid source through creation so the error reaches the callback.
        let nativeSource = if (source == SourceType.SourceTypeInvalid) { -1i32 } else { source.getValue() }
        CAudioCapturerInfo(audioCapturerInfoImpl._capturerFlags, nativeSource)
    }
}

class AudioCapturerInfoImpl {
    var _source: SourceType
    var _capturerFlags: Int32

    init(source: SourceType, capturerFlags: Int32) {
        _source = source
        _capturerFlags = capturerFlags
    }

    init(cInfo: CAudioCapturerInfo) {
        _source = SourceType.parse(cInfo.source)
        _capturerFlags = cInfo.capturerFlags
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
    private let audioCapturerOptionsImpl: AudioCapturerOptionsImpl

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
    public init(capturerInfo: AudioCapturerInfo, streamInfo: AudioStreamInfo) {
        audioCapturerOptionsImpl = AudioCapturerOptionsImpl(capturerInfo, streamInfo)
    }

    /**
     * Audio stream information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public mut prop streamInfo: AudioStreamInfo {
        get() {
            audioCapturerOptionsImpl._streamInfo
        }
        set(v) {
            audioCapturerOptionsImpl._streamInfo = v
        }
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
            audioCapturerOptionsImpl._capturerInfo
        }
        set(v) {
            audioCapturerOptionsImpl._capturerInfo = v
        }
    }

    func toCAudioCapturerOptions(): CAudioCapturerOptions {
        CAudioCapturerOptions(audioCapturerOptionsImpl._capturerInfo.toCAudioCapturerInfo(),
            audioCapturerOptionsImpl._streamInfo.toCAudioStreamInfo())
    }
}

class AudioCapturerOptionsImpl {
    var _capturerInfo: AudioCapturerInfo
    var _streamInfo: AudioStreamInfo

    init(capturerInfo: AudioCapturerInfo, streamInfo: AudioStreamInfo) {
        _capturerInfo = capturerInfo
        _streamInfo = streamInfo
    }
}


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
public func createAudioCapturer(options: AudioCapturerOptions, callback: AsyncCallback<AudioCapturer>): Unit {
    // Box the native options so spawn can capture the snapshot.
    let cOptions = Box(options.toCAudioCapturerOptions())
    spawn {
        var errorCode = SUCCESS_CODE
        let id = unsafe { FfiMMACreateAudioCapturer(cOptions.value, inout errorCode) }
        if (errorCode == SUCCESS_CODE) {
            callback(None, Some(AudioCapturer(id)))
        } else {
            callback(Some(BusinessException(errorCode, getErrorMsg(errorCode))), None)
        }
    }
}
