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
import std.collection.{ArrayList, HashMap}
import std.sync.Mutex

// 0: VOLUME_CHANGE
const AVM_VOLUME_CHANGE: Int32 = 0

/**
 * This interface implements audio volume management.
 *
 * Before calling any API in AudioVolumeManager, you must use
 * getVolumeManager to obtain an
 * AudioVolumeManager instance.
 *
 * > **NOTE**
 * >
 * > - The initial APIs of this interface are supported since API version 9.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Volume"
]
public class AudioVolumeManager {
    private let audioVolumeManagerImpl: AudioVolumeManagerImpl

    init(instanceId: Int64) {
        audioVolumeManagerImpl = AudioVolumeManagerImpl(instanceId)
    }

    func getID(): Int64 {
        audioVolumeManagerImpl.getId()
    }

    /**
     * Obtains a VolumeGroupManager instance. This API returns the result synchronously.
     *
     * @param { Int32 } groupId - Volume group ID. The default value is **DEFAULT_VOLUME_GROUP_ID**.
     * @returns { AudioVolumeGroupManager } VolumeGroupManager instance.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume",
        throwexception: true
    ]
    public func getVolumeGroupManagerSync(groupId: Int32): AudioVolumeGroupManager {
        var errorCode = SUCCESS_CODE
        let id: Int64
        unsafe { id = FfiMMAAVMGetVolumeGroupManager(getID(), groupId, inout errorCode) }
        // errorCode is set to CJ_ERR_SYSTEM when the FFI fails to create the volume group manager instance.
        checkRet(errorCode, "[AudioVolumeManager] getVolumeGroupManagerSync:")
        AudioVolumeGroupManager(id)
    }

    /**
     * Subscribes to the system volume change event, which is triggered when the system volume is changed. This API uses
     * an asynchronous callback to return the result.
     *
     * @param { Callback1Argument<VolumeEvent> } callback - Callback used to return the changed volume.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core",
        throwexception: true
    ]
    public func onVolumeChange(callback: Callback1Argument<VolumeEvent>): Unit {
        synchronized(audioVolumeManagerImpl.callbackMutex) {
            var callbacks = audioVolumeManagerImpl.callbackMap.get(AVM_VOLUME_CHANGE) ?? ArrayList<CallbackObject>()
            if (indexOfCallback(callbacks, callback) >= 0) {
                return
            }
            if (!audioVolumeManagerImpl.volumeChangeRegistered) {
                let wrapper = { infos: CVolumeEvent => dispatchVolumeChange(infos.toVolumeEvent()) }
                let lambdaData = Callback1Param<CVolumeEvent, Unit>(wrapper)
                var errorCode = SUCCESS_CODE
                unsafe { FfiMMAAVMOn(getID(), AVM_VOLUME_CHANGE, lambdaData.getID(), inout errorCode) }
                checkRet(errorCode, "[AudioVolumeManager] onVolumeChange:")
                audioVolumeManagerImpl.volumeChangeRegistered = true
            }
            callbacks.add(callback)
            audioVolumeManagerImpl.callbackMap[AVM_VOLUME_CHANGE] = callbacks
        }
    }

    /**
     * Unsubscribes from the system volume change event. This API uses an asynchronous callback to return the result.
     *
     * @param { Callback1Argument<VolumeEvent> } [callback] - Callback used to return the changed volume.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core",
        throwexception: true
    ]
    public func offVolumeChange(callback!: ?Callback1Argument<VolumeEvent> = None): Unit {
        synchronized(audioVolumeManagerImpl.callbackMutex) {
            if (!audioVolumeManagerImpl.callbackMap.contains(AVM_VOLUME_CHANGE)) {
                return
            }
            let callbacks = audioVolumeManagerImpl.callbackMap[AVM_VOLUME_CHANGE]
            if (let Some(v) <- callback) {
                let idx = indexOfCallback(callbacks, v)
                if (idx >= 0) {
                    callbacks.remove(at: idx)
                }
            } else {
                callbacks.clear()
            }
        }
    }

    private func dispatchVolumeChange(event: VolumeEvent): Unit {
        let callbacks = synchronized(audioVolumeManagerImpl.callbackMutex) {
            (audioVolumeManagerImpl.callbackMap.get(AVM_VOLUME_CHANGE) ?? ArrayList<CallbackObject>()).toArray()
        }
        for (caller in callbacks) {
            if (let Some(cb) <- (caller as Callback1Argument<VolumeEvent>)) {
                cb.invoke(None, event)
            }
        }
    }
}

class AudioVolumeManagerImpl <: RemoteDataLite {
    let callbackMutex = Mutex()
    let callbackMap = HashMap<Int32, ArrayList<CallbackObject>>()
    var volumeChangeRegistered = false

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
