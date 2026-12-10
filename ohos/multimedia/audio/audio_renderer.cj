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
import ohos.array_buffer.ArrayBuffer
import ohos.labels.APILevel
import ohos.business_exception.{BusinessException, AsyncCallback}
import ohos.callback_invoke.{Callback1Argument, Callback1ArgumentWithReturn, CallbackObject}
import ohos.ffi.*

const MIN_PLAYBACK_SPEED: Float64 = 0.125
const MAX_PLAYBACK_SPEED: Float64 = 4.0

enum AudioRendererCallbackType {
    AudioInterrupt | MarkReach | PeriodReach | StateChange | OutputDeviceChange |
        OutputDeviceChangeWithInfo | WriteData

    func getValue(): Int32 {
        match (this) {
            case AudioInterrupt => 0
            case MarkReach => 1
            case PeriodReach => 2
            case StateChange => 3
            case OutputDeviceChange => 4
            case OutputDeviceChangeWithInfo => 5
            case WriteData => 6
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
    private let audioRendererImpl: AudioRendererImpl

    init(instanceId: Int64) {
        audioRendererImpl = AudioRendererImpl(instanceId)
    }

    func getID(): Int64 {
        audioRendererImpl.getId()
    }

    /**
     * Audio renderer state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public prop state: AudioState {
        get() {
            if (audioRendererImpl.isReleased) {
                return AudioState.StateReleased
            }
            var errorCode = SUCCESS_CODE
            let state: Int32
            unsafe { state = FfiMMAARGetState(getID(), inout errorCode) }
            // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
            AudioState.parse(state)
        }
    }

    /**
     * Obtains the information about this audio renderer. This API returns the result synchronously.
     *
     * @returns { ?AudioRendererInfo } Audio renderer information, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getRendererInfoSync(): ?AudioRendererInfo {
        var errorCode = SUCCESS_CODE
        let result = unsafe { FfiMMAARGetRendererInfo(getID(), inout errorCode) }
        audioQueryResult(errorCode, result) { value => AudioRendererInfo(value) }
    }

    /**
     * Obtains the stream information of this audio renderer. This API returns the result synchronously.
     *
     * @returns { ?AudioStreamInfo } Stream information, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getStreamInfoSync(): ?AudioStreamInfo {
        var errorCode = SUCCESS_CODE
        let result = unsafe { FfiMMAARGetStreamInfo(getID(), inout errorCode) }
        audioQueryResult(errorCode, result) { value => AudioStreamInfo(value) }
    }

    /**
     * Obtains the stream ID of this audio renderer. This API returns the result synchronously.
     *
     * @returns { ?UInt32 } Stream ID, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getAudioStreamIdSync(): ?UInt32 {
        var errorCode = SUCCESS_CODE
        let result = unsafe { FfiMMAARGetStreamId(getID(), inout errorCode) }
        audioQueryResult(errorCode, result) { value => value }
    }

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
    public func getAudioEffectMode(callback: AsyncCallback<AudioEffectMode>): Unit {
        var errorCode = SUCCESS_CODE
        let mode: Int32
        unsafe { mode = FfiMMAARGetAudioEffectMode(getID(), inout errorCode) }
        let code = errorCode
        spawn {
            if (code == SUCCESS_CODE) {
                callback(None, Some(AudioEffectMode.parse(mode)))
            } else {
                callback(Some(BusinessException(code, getErrorMsg(code))), None)
            }
        }
    }

    /**
     * Sets an audio effect mode. This API uses an asynchronous callback to return the result.
     *
     * @param { AudioEffectMode } mode - Audio effect mode to set.
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800101 - Reported through the callback if the audio effect mode is invalid.
     * @throws { BusinessException } 6800301 - Reported through the callback if setting the audio effect mode fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func setAudioEffectMode(mode: AudioEffectMode, callback: AsyncCallback<Unit>): Unit {
        let nativeMode = try {
            mode.getValue()
        } catch (_: BusinessException) {
            replyCallback(ERR_INVALID_PARAM, callback)
            return
        }
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAARSetAudioEffectMode(getID(), nativeMode, inout errorCode) }
        let callbackCode = if (errorCode == SUCCESS_CODE) { SUCCESS_CODE } else { ERR_SYSTEM }
        replyCallback(callbackCode, callback)
    }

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
    public func start(callback: AsyncCallback<Unit>): Unit {
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAARStartWithError(getID(), inout errorCode) }
        replyCallback(errorCode, callback)
    }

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
     * @returns { ?AudioTimestampInfo } Timestamp and frame position on success, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getAudioTimestampInfoSync(): ?AudioTimestampInfo {
        var framePos: Int64 = 0
        var timestamp: Int64 = 0
        let success = unsafe { FfiMMAARGetAudioTimestampInfo(getID(), inout framePos, inout timestamp) }
        if (!success) {
            return None
        }
        Some(AudioTimestampInfo(framePos, timestamp))
    }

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
    public func drain(callback: AsyncCallback<Unit>): Unit {
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAARDrain(getID(), inout errorCode) }
        replyCallback(errorCode, callback)
    }

    /**
     * Flushes the buffer. This API is available when AudioState is
     * **STATE_RUNNING**, **STATE_PAUSED**, or **STATE_STOPPED**. This API uses an asynchronous callback to return the
     * result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800103 - Reported through the callback if the current state does not allow
     *     flushing.
     * @throws { BusinessException } 6800301 - Reported through the callback if the audio renderer is unavailable.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func flush(callback: AsyncCallback<Unit>): Unit {
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAARFlushWithBufferSync(getID(), inout errorCode) }
        replyCallback(errorCode, callback)
    }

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
    public func pause(callback: AsyncCallback<Unit>): Unit {
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAARPause(getID(), inout errorCode) }
        replyCallback(errorCode, callback)
    }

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
    public func stop(callback: AsyncCallback<Unit>): Unit {
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAARStopWithError(getID(), inout errorCode) }
        replyCallback(errorCode, callback)
    }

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
    public func release(callback: AsyncCallback<Unit>): Unit {
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAARReleaseWithError(getID(), inout errorCode) }
        if (errorCode == SUCCESS_CODE) {
            audioRendererImpl.isReleased = true
            releaseFFIData(getID())
        }
        replyCallback(errorCode, callback)
    }

    /**
     * Obtains a reasonable minimum buffer size in bytes for rendering. This API returns the result synchronously.
     *
     * @returns { ?UInt32 } Buffer size, in bytes, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getBufferSizeSync(): ?UInt32 {
        var errorCode = SUCCESS_CODE
        let result = unsafe { FfiMMAARGetBufferSize(getID(), inout errorCode) }
        audioQueryResult(errorCode, result) { value => value }
    }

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
    public func setSpeed(speed: Float64): Unit {
        if (!(speed >= MIN_PLAYBACK_SPEED && speed <= MAX_PLAYBACK_SPEED)) {
            checkRet(ERR_INVALID_PARAM, "[AudioRenderer] setSpeed:")
        }
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAARSetSpeed(getID(), speed, inout errorCode) }
        if (errorCode == ERR_SYSTEM) {
            AUDIO_LOG.error("setSpeed: AudioRenderer is unavailable")
            return
        }
        checkRet(errorCode, "[AudioRenderer] setSpeed:")
    }

    /**
     * Obtains the playback speed.
     *
     * @returns { Float64 } Playback rate, which ranges from 0.25 to 4.0.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getSpeed(): Float64 {
        var errorCode = SUCCESS_CODE
        let speed: Float64
        unsafe { speed = FfiMMAARGetSpeed(getID(), inout errorCode) }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
        speed
    }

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
    public func setInterruptModeSync(mode: InterruptMode): Unit {
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAARSetInterruptMode(getID(), mode.getValue(), inout errorCode) }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
    }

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
    public func setVolume(volume: Float64, callback: AsyncCallback<Unit>): Unit {
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAARSetVolume(getID(), volume, inout errorCode) }
        replyCallback(errorCode, callback)
    }

    /**
     * Obtains the volume of the audio stream. This API returns the result synchronously.
     *
     * @returns { Float64 } Volume, in the range [0.0, 1.0].
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getVolume(): Float64 {
        var errorCode = SUCCESS_CODE
        let volume: Float64
        unsafe { volume = FfiMMAARGetVolume(getID(), inout errorCode) }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
        volume
    }

    /**
     * Sets a volume ramp. This API returns the result synchronously.
     *
     * @param { Float64 } volume - Target volume, within the range [0.0, 1.0].
     * @param { Int32 } duration - Time range during which the ramp applies, in ms.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     * @throws { BusinessException } 6800103 - State error. Operation is not permitted at current state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func setVolumeWithRamp(volume: Float64, duration: Int32): Unit {
        if (!(volume >= 0.0 && volume <= 1.0)) {
            checkRet(ERR_INVALID_PARAM, "[AudioRenderer] setVolumeWithRamp:")
        }
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAARSetVolumeWithRamp(getID(), volume, duration, inout errorCode) }
        if (errorCode == ERR_SYSTEM) {
            AUDIO_LOG.error("setVolumeWithRamp: AudioRenderer is unavailable")
            return
        }
        checkRet(errorCode, "[AudioRenderer] setVolumeWithRamp:")
    }

    /**
     * Obtains the minimum volume of the audio stream. This API returns the result synchronously.
     *
     * @returns { Float64 } Minimum volume of the audio stream, which ranges from 0.0 to 1.0.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getMinStreamVolumeSync(): Float64 {
        var errorCode = SUCCESS_CODE
        let volume: Float64
        unsafe { volume = FfiMMAARGetMinStreamVolume(getID(), inout errorCode) }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
        volume
    }

    /**
     * Obtains the maximum volume of the audio stream. This API returns the result synchronously.
     *
     * @returns { Float64 } Maximum volume of the audio stream, which ranges from 0.0 to 1.0.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getMaxStreamVolumeSync(): Float64 {
        var errorCode = SUCCESS_CODE
        let volume: Float64
        unsafe { volume = FfiMMAARGetMaxStreamVolume(getID(), inout errorCode) }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
        volume
    }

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
    public func getUnderflowCountSync(): UInt32 {
        var errorCode = SUCCESS_CODE
        let count: UInt32
        unsafe { count = FfiMMAARGetUnderflowCount(getID(), inout errorCode) }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
        count
    }

    /**
     * Obtains the output device information of the audio stream. This API returns the result synchronously.
     *
     * @returns { ?AudioDeviceDescriptors } Output device information.
     *     Returns Some([]) if the result is empty, and None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func getCurrentOutputDevicesSync(): ?AudioDeviceDescriptors {
        var errorCode = SUCCESS_CODE
        let result = unsafe { FfiMMAARGetCurrentOutputDevicesSync(getID(), inout errorCode) }
        try {
            audioQueryResult(errorCode, result) { value => value.toAudioDeviceDescriptors() }
        } finally {
            freeCArrDeviceDescriptor(result)
        }
    }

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
    public func setChannelBlendMode(mode: ChannelBlendMode): Unit {
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAARSetChannelBlendMode(getID(), mode.getValue(), inout errorCode) }
        if (errorCode == ERR_SYSTEM) {
            AUDIO_LOG.error("setChannelBlendMode: AudioRenderer is unavailable")
            return
        }
        checkRet(errorCode, "[AudioRenderer] setChannelBlendMode:")
    }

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
    public func setSilentModeAndMixWithOthers(on: Bool): Unit {
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAARSetSilentModeAndMixWithOthers(getID(), on, inout errorCode) }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
    }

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
    public func getSilentModeAndMixWithOthers(): Bool {
        var errorCode = SUCCESS_CODE
        let on: Bool
        unsafe { on = FfiMMAARGetSilentModeAndMixWithOthers(getID(), inout errorCode) }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
        on
    }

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
     * @throws { BusinessException } 6800101 - Thrown synchronously if the device type is invalid.
     * @throws { BusinessException } 6800103 - Reported through the callback if the stream usage is unsupported
     *     or the default output device cannot be set.
     * @throws { BusinessException } 6800301 - Reported through the callback if the audio renderer is unavailable.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func setDefaultOutputDevice(deviceType: DeviceType, callback: AsyncCallback<Unit>): Unit {
        if (deviceType != DeviceType.Earpiece && deviceType != DeviceType.Speaker && deviceType != DeviceType.Default) {
            checkRet(ERR_INVALID_PARAM, "[AudioRenderer] setDefaultOutputDevice:")
        }
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAARSetDefaultOutputDevice(getID(), deviceType.getValue(), inout errorCode) }
        replyCallback(errorCode, callback)
    }

    /**
     * Listens for audio interrupt events. This method uses a callback to get interrupt events. The interrupt event is
     * triggered when audio playback is interrupted.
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
        commonSubscribe<CInterruptEvent, InterruptEvent>(AudioRendererCallbackType.AudioInterrupt, callback,
            {info: CInterruptEvent => info.toInterruptEvent()})
    }

    /**
     * Unsubscribes audio interrupt events.
     *
     * @param { Callback1Argument<InterruptEvent> } [callback] - Callback used to listen for interrupt callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt"
    ]
    public func offAudioInterrupt(callback!: ?Callback1Argument<InterruptEvent> = None): Unit {
        off(AudioRendererCallbackType.AudioInterrupt, callback)
    }

    /**
     * Subscribes to mark reached events. When the number of frames rendered reaches the value of the frame parameter,
     * the callback is invoked.
     * A new registration replaces the previous callback and frame position.
     *
     * @param { Int64 } frame - Number of frames to trigger the event. The value must be greater than 0.
     * @param { Callback1Argument<Int64> } callback - Callback invoked when the event is triggered.
     * @throws { BusinessException } 6800301 - Failed to register the callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func onMarkReach(frame: Int64, callback: Callback1Argument<Int64>): Unit {
        if (frame <= 0) {
            checkRet(ERR_INPUT_INVALID, "[AudioRenderer] onMarkReach:")
        }
        audioRendererImpl.markSubscription.register(callback, true) { callbackId =>
            registerWithFrame(AudioRendererCallbackType.MarkReach, frame, callbackId)
        }
    }

    /**
     * Unsubscribes from mark reached events.
     *
     * @param { Callback1Argument<Int64> } [callback] - Callback invoked when the event is triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func offMarkReach(callback!: ?Callback1Argument<Int64> = None): Unit {
        audioRendererImpl.markSubscription.unregister(callback) { =>
            unsafe { FfiMMAARUnsubscribeFrame(getID(), AudioRendererCallbackType.MarkReach.getValue()) }
        }
    }

    /**
     * Subscribes to period reached events. When the period of frame rendering reaches the value of frame parameter,
     * the callback is invoked.
     * A nonpositive frame value is ignored. If already subscribed, the first callback and interval are kept.
     *
     * @param { Int64 } frame - Period during which frame rendering is listened. The value must be greater than 0.
     * @param { Callback1Argument<Int64> } callback - Callback invoked when the event is triggered.
     * @throws { BusinessException } 6800301 - Failed to register the callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func onPeriodReach(frame: Int64, callback: Callback1Argument<Int64>): Unit {
        if (frame <= 0) {
            AUDIO_LOG.error("AudioRenderer onPeriodReach requires a positive frame count")
            return
        }
        let registered = audioRendererImpl.periodSubscription.register(callback, false) { callbackId =>
            registerWithFrame(AudioRendererCallbackType.PeriodReach, frame, callbackId)
        }
        if (!registered) {
            AUDIO_LOG.debug("AudioRenderer periodReach is already subscribed")
        }
    }

    /**
     * Unsubscribes from period reached events.
     *
     * @param { Callback1Argument<Int64> } [callback] - Callback invoked when the event is triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func offPeriodReach(callback!: ?Callback1Argument<Int64> = None): Unit {
        audioRendererImpl.periodSubscription.unregister(callback) { =>
            unsafe { FfiMMAARUnsubscribeFrame(getID(), AudioRendererCallbackType.PeriodReach.getValue()) }
        }
    }

    /**
     * Subscribes audio renderer state change event callback.
     *
     * @param { Callback1Argument<AudioState> } callback - Callback invoked when state change.
     * @throws { BusinessException } 6800301 - Thrown synchronously if registering the callback fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func onStateChange(callback: Callback1Argument<AudioState>): Unit {
        commonSubscribe<Int32, AudioState>(AudioRendererCallbackType.StateChange, callback,
            {state: Int32 => AudioState.parse(state)})
    }

    /**
     * Unsubscribes audio state change event callback.
     *
     * @param { Callback1Argument<AudioState> } [callback] - Callback invoked when state change.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func offStateChange(callback!: ?Callback1Argument<AudioState> = None): Unit {
        off(AudioRendererCallbackType.StateChange, callback)
    }

    /**
     * Subscribes output device change event callback.
     * The event is triggered when output device change for this stream.
     *
     * @param { Callback1Argument<AudioDeviceDescriptors> } callback - Callback used to listen device change event.
     * @throws { BusinessException } 6800301 - The native object or callback bridge is unavailable. Thrown synchronously.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onOutputDeviceChange(callback: Callback1Argument<AudioDeviceDescriptors>): Unit {
        commonSubscribe<CArrDeviceDescriptor, AudioDeviceDescriptors>(AudioRendererCallbackType.OutputDeviceChange,
            callback,
            {devices: CArrDeviceDescriptor => devices.toAudioDeviceDescriptors()})
    }

    /**
     * Subscribes output device change event callback.
     * The event is triggered when output device change for this stream.
     *
     * @param { Callback1Argument<AudioStreamDeviceChangeInfo> } callback - Callback used to listen device change event.
     * @throws { BusinessException } 6800301 - The native object or callback bridge is unavailable. Thrown synchronously.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onOutputDeviceChangeWithInfo(callback: Callback1Argument<AudioStreamDeviceChangeInfo>): Unit {
        commonSubscribe<CAudioStreamDeviceChangeInfo, AudioStreamDeviceChangeInfo>(
            AudioRendererCallbackType.OutputDeviceChangeWithInfo, callback,
            {info: CAudioStreamDeviceChangeInfo => AudioStreamDeviceChangeInfo(info)})
    }

    /**
     * Unsubscribes output device change event callback.
     *
     * @param { Callback1Argument<AudioDeviceDescriptors> } [callback] - Callback used in subscribe.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func offOutputDeviceChange(callback!: ?Callback1Argument<AudioDeviceDescriptors> = None): Unit {
        off(AudioRendererCallbackType.OutputDeviceChange, callback)
    }

    /**
     * Unsubscribes output device change event callback.
     *
     * @param { Callback1Argument<AudioStreamDeviceChangeInfo> } [callback] - Callback used in subscribe.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func offOutputDeviceChangeWithInfo(callback!: ?Callback1Argument<AudioStreamDeviceChangeInfo> = None): Unit {
        off(AudioRendererCallbackType.OutputDeviceChangeWithInfo, callback)
    }

    /**
     * Subscribes to the audio data write event. The event is triggered when the audio buffer is available for writing
     * more data.
     *
     * @param { AudioRendererWriteDataCallback } callback - Audio renderer write data callback.
     * @throws { BusinessException } 6800301 - Thrown if subscribing to audio data write events fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func onWriteData(callback: AudioRendererWriteDataCallback): Unit {
        let key = AudioRendererCallbackType.WriteData.getValue()
        synchronized(audioRendererImpl.writeRegistrationMutex) {
            if (audioRendererImpl.addWriteDataListenerIfRegistered(key, callback)) {
                return
            }
            registerWriteData(writeDataCallbackId())
            let callbacks = ArrayList<CallbackObject>()
            callbacks.add(callback)
            synchronized(audioRendererImpl.listMutex) {
                audioRendererImpl.callbackMap[key] = callbacks
            }
        }
    }

    /**
     * Unsubscribes from the audio data write event.
     *
     * @param { AudioRendererWriteDataCallback } [callback] - Audio renderer write data callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func offWriteData(callback!: ?AudioRendererWriteDataCallback = None): Unit {
        off(AudioRendererCallbackType.WriteData, callback)
    }

    private func off<T>(callbackType: AudioRendererCallbackType, callback: ?T): Unit where T <: CallbackObject {
        let key = callbackType.getValue()
        synchronized(audioRendererImpl.listMutex) {
            if (!audioRendererImpl.callbackMap.contains(key)) {
                return
            }
            if (let Some(v) <- callback) {
                let idx = indexOfCallback(audioRendererImpl.callbackMap[key], v)
                if (idx >= 0) {
                    audioRendererImpl.callbackMap[key].remove(at: idx)
                }
            } else {
                audioRendererImpl.callbackMap[key].clear()
            }
        }
    }

    private func register(callbackType: AudioRendererCallbackType, callbackId: Int64): Unit {
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAAROn(getID(), callbackType.getValue(), callbackId, inout errorCode) }
        checkRet(errorCode, "[AudioRenderer] subscribe:")
    }

    private func registerWriteData(callbackId: Int64): Unit {
        var errorCode = SUCCESS_CODE
        unsafe { FfiMMAAROnWriteData(getID(), callbackId, inout errorCode) }
        checkRet(errorCode, "[AudioRenderer] subscribe:")
    }

    private func registerWithFrame(callbackType: AudioRendererCallbackType, frame: Int64, callbackId: Int64): Unit {
        let errorCode = unsafe { FfiMMAARSubscribeFrame(getID(), callbackType.getValue(), callbackId, frame) }
        checkRet(errorCode, "[AudioRenderer] subscribe:")
    }

    private func commonSubscribe<CT, T>(callbackType: AudioRendererCallbackType, callback: CallbackObject,
        ctor: (CT) -> T): Unit where CT <: CType {
        let key = callbackType.getValue()
        if (let Some(needRegister) <- audioRendererImpl.prepareSubscription(key, callback)) {
            if (needRegister) {
                audioRendererImpl.registerSubscription(key) { =>
                    register(callbackType, argWrapper<CT, T>(callbackType, ctor))
                }
            }
            synchronized(audioRendererImpl.listMutex) {
                audioRendererImpl.callbackMap[key].add(callback)
            }
        }
    }

    private func argWrapper<CT, T>(callbackType: AudioRendererCallbackType, ctor: (CT) -> T): Int64
        where CT <: CType {
        let wrapper: (CT) -> Unit = {ctype: CT =>
            let value = ctor(ctype)
            dispatch<T>(callbackType, value)
        }
        let param = Callback1Param<CT, Unit>(wrapper)
        param.getID()
    }

    private func writeDataCallbackId(): Int64 {
        let key = AudioRendererCallbackType.WriteData.getValue()
        let wrapper: (CArrUI8) -> Int32 = {buffer: CArrUI8 =>
            let callbacks = synchronized(audioRendererImpl.listMutex) {
                (audioRendererImpl.callbackMap.get(key) ?? ArrayList<CallbackObject>()).toArray()
            }
            let invalid = AudioDataCallbackResult.Invalid.getValue()
            if (callbacks.size == 0) {
                return invalid
            }
            let bytes = unsafe { cArr2cjArr<UInt8, UInt8>(buffer.size, buffer.head, {i => i}) }
            let value = ArrayBuffer(bytes)
            let result = audioRendererImpl.invokeWriteDataCallbacks(callbacks, value, invalid)
            if (result != invalid) {
                audioRendererImpl.copyWriteData(buffer, value)
            }
            result
        }
        Callback1Param<CArrUI8, Int32>(wrapper).getID()
    }

    private func dispatch<T>(callbackType: AudioRendererCallbackType, value: T): Unit {
        let callbacks = synchronized(audioRendererImpl.listMutex) {
            if (audioRendererImpl.callbackMap.contains(callbackType.getValue())) {
                audioRendererImpl.callbackMap[callbackType.getValue()].toArray()
            } else {
                ArrayList<CallbackObject>().toArray()
            }
        }
        for (caller in callbacks) {
            if (let Some(cb) <- (caller as Callback1Argument<T>)) {
                cb.invoke(None, value)
            }
        }
    }

    private func replyCallback(errorCode: Int32, callback: AsyncCallback<Unit>): Unit {
        let code = errorCode
        spawn {
            if (code == SUCCESS_CODE) {
                callback(None, Some(()))
            } else {
                callback(Some(BusinessException(code, getErrorMsg(code))), None)
            }
        }
    }
}

class AudioRendererImpl <: RemoteDataLite {
    let callbackMap = HashMap<Int32, ArrayList<CallbackObject>>()
    let registeredMap = HashMap<Int32, Bool>()
    let listMutex = Mutex()
    let writeRegistrationMutex = Mutex()
    let markSubscription = AudioFrameSubscription()
    let periodSubscription = AudioFrameSubscription()
    var isReleased: Bool = false

    func prepareSubscription(key: Int32, callback: CallbackObject): ?Bool {
        synchronized(listMutex) {
            if (let Some(callbacks) <- callbackMap.get(key)) {
                if (indexOfCallback(callbacks, callback) >= 0) {
                    return None
                }
            } else {
                callbackMap[key] = ArrayList<CallbackObject>()
            }
            if (registeredMap.get(key) ?? false) {
                return Some(false)
            }
            registeredMap[key] = true
            Some(true)
        }
    }

    func registerSubscription(key: Int32, registerCallback: () -> Unit): Unit {
        try {
            registerCallback()
        } catch (e: BusinessException) {
            // Roll back the registration flag so a later subscribe can retry.
            synchronized(listMutex) {
                registeredMap.remove(key)
            }
            throw e
        }
    }

    func addWriteDataListenerIfRegistered(key: Int32, callback: AudioRendererWriteDataCallback): Bool {
        synchronized(listMutex) {
            let callbacks = callbackMap.get(key) ?? return false
            if (indexOfCallback(callbacks, callback) < 0) {
                callbacks.add(callback)
            }
            true
        }
    }

    func invokeWriteDataCallbacks(callbacks: Array<CallbackObject>, value: ArrayBuffer, invalid: Int32): Int32 {
        var result = invalid
        for (caller in callbacks) {
            if (let Some(cb) <- (caller as AudioRendererWriteDataCallback)) {
                result = match (cb.invoke(None, value)) {
                    case Some(res) => res.getValue()
                    case None => AudioDataCallbackResult.Valid.getValue()
                }
            }
        }
        result
    }

    func copyWriteData(buffer: CArrUI8, value: ArrayBuffer): Unit {
        let bytes = value.getRawData()
        unsafe {
            var i = 0
            while (i < bytes.size && i < buffer.size) {
                buffer.head.write(i, bytes[i])
                i += 1
            }
        }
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


/**
 * Describes audio renderer information.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioRendererInfo {
    private let audioRendererInfoImpl: AudioRendererInfoImpl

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
    public init(usage: StreamUsage, rendererFlags: Int32) {
        audioRendererInfoImpl = AudioRendererInfoImpl(usage, rendererFlags)
    }

    init(cInfo: CAudioRendererInfo) {
        audioRendererInfoImpl = AudioRendererInfoImpl(cInfo)
    }

    func toCAudioRendererInfo(): CAudioRendererInfo {
        CAudioRendererInfo(audioRendererInfoImpl._usage.getValue(), audioRendererInfoImpl._rendererFlags)
    }

    /**
     * Audio stream usage.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop usage: StreamUsage {
        get() {
            audioRendererInfoImpl._usage
        }
        set(v) {
            audioRendererInfoImpl._usage = v
        }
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
            audioRendererInfoImpl._rendererFlags
        }
        set(v) {
            audioRendererInfoImpl._rendererFlags = v
        }
    }
}

class AudioRendererInfoImpl {
    var _usage: StreamUsage
    var _rendererFlags: Int32

    init(usage: StreamUsage, rendererFlags: Int32) {
        _usage = usage
        _rendererFlags = rendererFlags
    }

    init(cInfo: CAudioRendererInfo) {
        _usage = StreamUsage.parse(cInfo.usage)
        _rendererFlags = cInfo.rendererFlags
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
    private let audioRendererOptionsImpl: AudioRendererOptionsImpl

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
    public init(rendererInfo: AudioRendererInfo, streamInfo: AudioStreamInfo,
        privacyType!: ?AudioPrivacyType = None) {
        audioRendererOptionsImpl = AudioRendererOptionsImpl(rendererInfo, streamInfo, privacyType)
    }

    /**
     * Describes audio stream information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public mut prop streamInfo: AudioStreamInfo {
        get() {
            audioRendererOptionsImpl._streamInfo
        }
        set(v) {
            audioRendererOptionsImpl._streamInfo = v
        }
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
            audioRendererOptionsImpl._rendererInfo
        }
        set(v) {
            audioRendererOptionsImpl._rendererInfo = v
        }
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
            audioRendererOptionsImpl._privacyType
        }
        set(v) {
            audioRendererOptionsImpl._privacyType = v
        }
    }
}

class AudioRendererOptionsImpl {
    var _streamInfo: AudioStreamInfo
    var _rendererInfo: AudioRendererInfo
    var _privacyType: AudioPrivacyType

    init(rendererInfo: AudioRendererInfo, streamInfo: AudioStreamInfo, privacyType: ?AudioPrivacyType) {
        _rendererInfo = rendererInfo
        _streamInfo = streamInfo
        if (let Some(v) <- privacyType) {
            _privacyType = v
        } else {
            _privacyType = AudioPrivacyType.PrivacyTypePublic
        }
    }
}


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
public func createAudioRenderer(options: AudioRendererOptions, callback: AsyncCallback<AudioRenderer>): Unit {
    // Box the native options so spawn can capture the snapshot.
    let createOption = Box(CAudioRendererOptions(options.rendererInfo.toCAudioRendererInfo(),
        options.streamInfo.toCAudioStreamInfo(), options.privacyType.getValue()))
    spawn {
        var errorCode = SUCCESS_CODE
        let instanceId = unsafe { FfiMMACreateAudioRenderer(createOption.value, inout errorCode) }
        if (errorCode == SUCCESS_CODE) {
            callback(None, Some(AudioRenderer(instanceId)))
        } else {
            callback(Some(BusinessException(errorCode, getErrorMsg(errorCode))), None)
        }
    }
}
