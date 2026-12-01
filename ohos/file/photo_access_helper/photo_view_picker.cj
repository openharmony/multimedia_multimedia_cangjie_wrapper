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

package ohos.file.photo_access_helper

import ohos.business_exception.{AsyncCallback, BusinessException}
import ohos.ffi.{SUCCESS_CODE}
import ohos.labels.APILevel

/**
 * PhotoViewPicker provides APIs for the user to select images and videos. Before using the APIs of PhotoViewPicker,
 * you need to create a PhotoViewPicker instance.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.FileManagement.PhotoAccessHelper.Core"
]
public class PhotoViewPicker {
    /**
     * A constructor used to create a PhotoViewPicker.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.FileManagement.PhotoAccessHelper.Core"
    ]
    public init() {}

    /**
     * Starts a **photoPicker** page for the user to select one or more images or videos. This API uses an asynchronous
     * callback to return the result. You can pass in **PhotoSelectOptions** to specify the media file type and the
     * maximum number of files to select.
     *
     * **NOTE**
     *
     * **photoUris** in the PhotoSelectResult object returned by this API has permanent authorization and can be used
     * only by calling the **photoAccessHelper.getAssets** API through temporary authorization.
     *
     * @param { PhotoSelectOptions } option - Options for selecting images or videos.
     * @param { AsyncCallback<PhotoSelectResult> } callback - Callback used to return information about the images
     *     or videos selected.
     * @throws { BusinessException } 13900042 - Unknown error
     * @throws { BusinessException } 23800151 - Scene parameters validate failed, possible causes: 1. An illegal
     *     enumeration value was passed to PhotoSelectOptions.globalMovingPhotoState. Only MOVING_PHOTO_ENABLED and
     *     MOVING_PHOTO_DISABLED are supported for configuration.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.FileManagement.PhotoAccessHelper.Core",
        throwexception: true
    ]
    public func select(option: PhotoSelectOptions, callback: AsyncCallback<PhotoSelectResult>): Unit {
        spawn {
            var errCode = 0i32
            let cOption = CPhotoSelectOptions(option)
            let pickResult = unsafe {
                FfiPhotoAccessHelperStartPhotoPickerV3(cOption, inout errCode)
            }
            cOption.free()
            if (errCode == SUCCESS_CODE) {
                let result = pickResult.toPhotoSelectResult()
                pickResult.free()
                callback(None, result)
            } else if (errCode == -1) {
                pickResult.free()
                callback(None, PhotoSelectResult([], false))
            } else {
                pickResult.free()
                PHOTO_ACCESS_HELPER_LOG.error("select: native launch failed, native errCode=${errCode}")
                callback(BusinessException(13900042, getErrorMsg(13900042)), None)
            }
        }
    }

    /**
     * Starts a **photoPicker** page for the user to select one or more images or videos. This API uses an asynchronous
     * callback to return the result.
     *
     * **NOTE**
     *
     * **photoUris** in the PhotoSelectResult object returned by this API has permanent authorization and can be used
     * only by calling the **photoAccessHelper.getAssets** API through temporary authorization.
     *
     * @param { AsyncCallback<PhotoSelectResult> } callback - Callback used to return information about the images
     *     or videos selected.
     * @throws { BusinessException } 13900042 - Unknown error
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.FileManagement.PhotoAccessHelper.Core",
        throwexception: true
    ]
    public func select(callback: AsyncCallback<PhotoSelectResult>): Unit {
        select(PhotoSelectOptions(), callback)
    }
}
