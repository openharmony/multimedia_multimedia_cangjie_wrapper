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
import ohos.business_exception.BusinessException
import std.collection.ArrayList
import std.sync.Mutex

const AUDIO_MANAGER_CALLBACK_AUDIO_SCENE_CHANGE: Int32 = 0

/**
 * Obtains an {@link AudioManager} instance.
 *
 * @returns { AudioManager } this {@link AudioManager} object.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public func getAudioManager(): AudioManager {
    var errorCode = SUCCESS_CODE
    let id: Int64
    unsafe { id = FfiMMACreateAudioManager(inout errorCode) }
    if (errorCode != SUCCESS_CODE) {
        throw BusinessException(errorCode, "Create AudioManager failed")
    }
    AudioManager(id)
}

/**
 * This interface implements audio volume and device management.
 *
 * Before calling any API in AudioManager, you must use
 * getAudioManager to obtain an AudioManager instance.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioManager {
    private let audioManagerImpl: AudioManagerImpl

    init(instanceId: Int64) {
        audioManagerImpl = AudioManagerImpl(instanceId)
    }

    func getID(): Int64 {
        audioManagerImpl.getId()
    }

    /**
     * Subscribes to audio scene change events. When system changes communication scene status, registered clients
     * will receive the callback.
     *
     * @param { Callback1Argument<AudioScene> } callback - Callback used to obtain the latest audio scene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    public func onAudioSceneChange(callback: Callback1Argument<AudioScene>): Unit {
        synchronized(audioManagerImpl.sceneChangeMutex) {
            if (indexOfCallback(audioManagerImpl.sceneChangeCallbacks, callback) >= 0) {
                return
            }
            if (!audioManagerImpl.sceneChangeRegistered) {
                let wrapper = {scene: Int32 => dispatchAudioSceneChange(AudioScene.parse(scene))}
                let lambdaData = Callback1Param<Int32, Unit>(wrapper)
                var errorCode = SUCCESS_CODE
                unsafe {
                    FfiMMAAudioManagerOn(getID(), AUDIO_MANAGER_CALLBACK_AUDIO_SCENE_CHANGE, lambdaData.getID(),
                        inout errorCode)
                }
                checkRet(errorCode, "[AudioManager] onAudioSceneChange:")
                audioManagerImpl.sceneChangeRegistered = true
            }
            audioManagerImpl.sceneChangeCallbacks.add(callback)
        }
    }

    /**
     * Unsubscribes to audio scene change events.
     *
     * @param { Callback1Argument<AudioScene> } [callback] - Callback used in subscription.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    public func offAudioSceneChange(callback!: ?Callback1Argument<AudioScene> = None): Unit {
        synchronized(audioManagerImpl.sceneChangeMutex) {
            if (let Some(v) <- callback) {
                let idx = indexOfCallback(audioManagerImpl.sceneChangeCallbacks, v)
                if (idx >= 0) {
                    audioManagerImpl.sceneChangeCallbacks.remove(at: idx)
                }
            } else {
                audioManagerImpl.sceneChangeCallbacks.clear()
            }
        }
    }

    /**
     * Obtains an AudioVolumeManager instance.
     *
     * @returns { AudioVolumeManager } AudioVolumeManager instance.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    public func getVolumeManager(): AudioVolumeManager {
        var errorCode = SUCCESS_CODE
        let id: Int64
        unsafe { id = FfiMMAAudioManagerGetVolumeManager(getID(), inout errorCode) }
        // errorCode is set to CJ_ERR_SYSTEM when the FFI fails to create the manager instance.
        checkRet(errorCode, "[AudioManager] getVolumeManager:")
        AudioVolumeManager(id)
    }

    /**
     * Obtains an AudioRoutingManager instance.
     *
     * @returns { AudioRoutingManager } AudioRoutingManager instance.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func getRoutingManager(): AudioRoutingManager {
        var errorCode = SUCCESS_CODE
        let id: Int64
        unsafe { id = FfiMMAAudioManagerGetRoutingManager(getID(), inout errorCode) }
        // errorCode is set to CJ_ERR_SYSTEM when the FFI fails to create the manager instance.
        checkRet(errorCode, "[AudioManager] getRoutingManager:")
        AudioRoutingManager(id)
    }

    /**
     * Obtains an AudioSessionManager instance.
     *
     * @returns { AudioSessionManager } AudioSessionManager instance.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func getSessionManager(): AudioSessionManager {
        var errorCode = SUCCESS_CODE
        let id: Int64
        unsafe { id = FfiMMAAudioManagerGetSessionManager(getID(), inout errorCode) }
        // errorCode is set to CJ_ERR_SYSTEM when the FFI fails to create the manager instance.
        checkRet(errorCode, "[AudioManager] getSessionManager:")
        AudioSessionManager(id)
    }

    /**
     * Obtains an AudioStreamManager instance.
     *
     * @returns { AudioStreamManager } AudioStreamManager instance.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func getStreamManager(): AudioStreamManager {
        var errorCode = SUCCESS_CODE
        let id: Int64
        unsafe { id = FfiMMAAudioManagerGetStreamManager(getID(), inout errorCode) }
        // errorCode is set to CJ_ERR_SYSTEM when the FFI fails to create the manager instance.
        checkRet(errorCode, "[AudioManager] getStreamManager:")
        AudioStreamManager(id)
    }

    /**
     * Obtains the audio scene. This API returns the result synchronously.
     *
     * @returns { AudioScene } Audio scene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    public func getAudioSceneSync(): AudioScene {
        var errorCode = SUCCESS_CODE
        let val: Int32
        unsafe { val = FfiMMAAudioManagerGetAudioScene(getID(), inout errorCode) }
        // errorCode is only an FFI out parameter; this API does not throw, so it is ignored.
        AudioScene.parse(val)
    }

    private func dispatchAudioSceneChange(scene: AudioScene): Unit {
        let callbacks = synchronized(audioManagerImpl.sceneChangeMutex) {
            audioManagerImpl.sceneChangeCallbacks.toArray()
        }
        for (caller in callbacks) {
            if (let Some(cb) <- (caller as Callback1Argument<AudioScene>)) {
                cb.invoke(None, scene)
            }
        }
    }
}

class AudioManagerImpl <: RemoteDataLite {
    let sceneChangeMutex = Mutex()
    let sceneChangeCallbacks = ArrayList<CallbackObject>()
    var sceneChangeRegistered = false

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
