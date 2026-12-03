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
import ohos.ffi.*
import ohos.callback_invoke.{Callback1Argument, CallbackObject}
import std.collection.ArrayList
import std.sync.Mutex

/**
 * This interface implements audio stream management.
 *
 * Before calling any API in AudioStreamManager, you must use
 * getStreamManager to obtain an AudioStreamManager instance.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioStreamManager {
    private let audioStreamManagerImpl: AudioStreamManagerImpl

    init(instanceId: Int64) {
        audioStreamManagerImpl = AudioStreamManagerImpl(instanceId)
    }

    func getID(): Int64 {
        audioStreamManagerImpl.getId()
    }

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
    public func getCurrentAudioRendererInfoArraySync(): AudioRendererChangeInfoArray {
        var errorCode = SUCCESS_CODE
        let cInfoArray: CArrAudioRendererChangeInfo
        unsafe { cInfoArray = FfiMMAASMGetCurrentAudioRendererInfoArray(getID(), inout errorCode) }
        checkRet(errorCode, "[AudioStreamManager] getCurrentAudioRendererInfoArraySync:")
        let infoArray = cInfoArray.toAudioRendererChangeInfoArray()
        freeCArrAudioRendererChangeInfo(cInfoArray)
        infoArray
    }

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
    public func getCurrentAudioCapturerInfoArraySync(): AudioCapturerChangeInfoArray {
        var errorCode = SUCCESS_CODE
        let cInfoArray: CArrAudioCapturerChangeInfo
        unsafe { cInfoArray = FfiMMAASMGetCurrentAudioCapturerInfoArray(getID(), inout errorCode) }
        checkRet(errorCode, "[AudioStreamManager] getCurrentAudioCapturerInfoArraySync:")
        let infoArray = cInfoArray.toAudioCapturerChangeInfoArray()
        freeCArrAudioCapturerChangeInfo(cInfoArray)
        infoArray
    }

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
    public func getAudioEffectInfoArraySync(usage: StreamUsage): AudioEffectInfoArray {
        var errorCode = SUCCESS_CODE
        let cInfoArray: CArrI32
        unsafe { cInfoArray = FfiMMAASMGetAudioEffectInfoArray(getID(), usage.getValue(), inout errorCode) }
        checkRet(errorCode, "[AudioStreamManager] getAudioEffectInfoArraySync:")
        let ret = toAudioEffectInfoArray(cInfoArray)
        unsafe { LibC.free<Int32>(cInfoArray.head) }
        ret
    }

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
    public func onAudioRendererChange(callback: Callback1Argument<AudioRendererChangeInfoArray>): Unit {
        synchronized(audioStreamManagerImpl.rendererChangeMutex) {
            if (indexOfCallback(audioStreamManagerImpl.rendererChangeCallbacks, callback) >= 0) {
                return
            }
            if (!audioStreamManagerImpl.rendererChangeRegistered) {
                let wrapper = { infos: CArrAudioRendererChangeInfo =>
                    dispatchRendererChange(infos.toAudioRendererChangeInfoArray())
                }
                let lambdaData = Callback1Param<CArrAudioRendererChangeInfo, Unit>(wrapper)
                var errorCode = SUCCESS_CODE
                // 1: RENDERER_CHANGE
                unsafe { FfiMMAASMOn(getID(), 1, lambdaData.getID(), inout errorCode) }
                checkRet(errorCode, "[AudioStreamManager] onAudioRendererChange:")
                audioStreamManagerImpl.rendererChangeRegistered = true
            }
            audioStreamManagerImpl.rendererChangeCallbacks.add(callback)
        }
    }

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
    public func offAudioRendererChange(callback!: ?Callback1Argument<AudioRendererChangeInfoArray> = None): Unit {
        synchronized(audioStreamManagerImpl.rendererChangeMutex) {
            if (let Some(v) <- callback) {
                let idx = indexOfCallback(audioStreamManagerImpl.rendererChangeCallbacks, v)
                if (idx >= 0) {
                    audioStreamManagerImpl.rendererChangeCallbacks.remove(at: idx)
                }
            } else {
                audioStreamManagerImpl.rendererChangeCallbacks.clear()
            }
        }
    }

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
    public func onAudioCapturerChange(callback: Callback1Argument<AudioCapturerChangeInfoArray>): Unit {
        synchronized(audioStreamManagerImpl.capturerChangeMutex) {
            if (indexOfCallback(audioStreamManagerImpl.capturerChangeCallbacks, callback) >= 0) {
                return
            }
            if (!audioStreamManagerImpl.capturerChangeRegistered) {
                let wrapper = { infos: CArrAudioCapturerChangeInfo =>
                    dispatchCapturerChange(infos.toAudioCapturerChangeInfoArray())
                }
                let lambdaData = Callback1Param<CArrAudioCapturerChangeInfo, Unit>(wrapper)
                var errorCode = SUCCESS_CODE
                // 0: CAPTURER_CHANGE
                unsafe { FfiMMAASMOn(getID(), 0, lambdaData.getID(), inout errorCode) }
                checkRet(errorCode, "[AudioStreamManager] onAudioCapturerChange:")
                audioStreamManagerImpl.capturerChangeRegistered = true
            }
            audioStreamManagerImpl.capturerChangeCallbacks.add(callback)
        }
    }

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
    public func offAudioCapturerChange(callback!: ?Callback1Argument<AudioCapturerChangeInfoArray> = None): Unit {
        synchronized(audioStreamManagerImpl.capturerChangeMutex) {
            if (let Some(v) <- callback) {
                let idx = indexOfCallback(audioStreamManagerImpl.capturerChangeCallbacks, v)
                if (idx >= 0) {
                    audioStreamManagerImpl.capturerChangeCallbacks.remove(at: idx)
                }
            } else {
                audioStreamManagerImpl.capturerChangeCallbacks.clear()
            }
        }
    }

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
    public func isActiveSync(volumeType: AudioVolumeType): Bool {
        var errorCode = SUCCESS_CODE
        let isActive: Bool
        unsafe { isActive = FfiMMAASMIsActive(getID(), volumeType.getValue(), inout errorCode) }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
        isActive
    }

    private func dispatchRendererChange(infos: AudioRendererChangeInfoArray): Unit {
        let callbacks = synchronized(audioStreamManagerImpl.rendererChangeMutex) {
            audioStreamManagerImpl.rendererChangeCallbacks.toArray()
        }
        for (caller in callbacks) {
            if (let Some(cb) <- (caller as Callback1Argument<AudioRendererChangeInfoArray>)) {
                cb.invoke(None, infos)
            }
        }
    }

    private func dispatchCapturerChange(infos: AudioCapturerChangeInfoArray): Unit {
        let callbacks = synchronized(audioStreamManagerImpl.capturerChangeMutex) {
            audioStreamManagerImpl.capturerChangeCallbacks.toArray()
        }
        for (caller in callbacks) {
            if (let Some(cb) <- (caller as Callback1Argument<AudioCapturerChangeInfoArray>)) {
                cb.invoke(None, infos)
            }
        }
    }
}

class AudioStreamManagerImpl <: RemoteDataLite {
    let rendererChangeMutex = Mutex()
    let rendererChangeCallbacks = ArrayList<CallbackObject>()
    var rendererChangeRegistered = false
    let capturerChangeMutex = Mutex()
    let capturerChangeCallbacks = ArrayList<CallbackObject>()
    var capturerChangeRegistered = false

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
