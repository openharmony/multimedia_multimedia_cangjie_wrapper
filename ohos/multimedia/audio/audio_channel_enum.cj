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

// Single source of truth mapping each AudioChannel variant to its numeric value.
// Used by both AudioChannel.getValue and AudioChannel.parse.
let AUDIO_CHANNEL_VALUES: Array<(AudioChannel, Int32)> = [
    (AudioChannel.Channel1, 1),
    (AudioChannel.Channel2, 2),
    (AudioChannel.Channel3, 3),
    (AudioChannel.Channel4, 4),
    (AudioChannel.Channel5, 5),
    (AudioChannel.Channel6, 6),
    (AudioChannel.Channel7, 7),
    (AudioChannel.Channel8, 8),
    (AudioChannel.Channel9, 9),
    (AudioChannel.Channel10, 10),
    (AudioChannel.Channel12, 12),
    (AudioChannel.Channel14, 14),
    (AudioChannel.Channel16, 16)
]

/**
 * Enumerates the audio channels.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioChannel {
    /**
     * One audio channel (mono).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel1
    |
    /**
     * Two audio channels (stereo).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel2
    |
    /**
     * Three audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel3
    |
    /**
     * Four audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel4
    |
    /**
     * Five audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel5
    |
    /**
     * Six audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel6
    |
    /**
     * Seven audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel7
    |
    /**
     * Eight audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel8
    |
    /**
     * Nine audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel9
    |
    /**
     * Ten audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel10
    |
    /**
     * Twelve audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel12
    |
    /**
     * Fourteen audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel14
    |
    /**
     * Sixteen audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel16
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in AUDIO_CHANNEL_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioChannel: unknown variant")
    }

    static func parse(value: Int32): AudioChannel {
        for ((item, itemValue) in AUDIO_CHANNEL_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioChannel: value ${value} is invalid")
    }
}

// Single source of truth mapping each AudioChannelLayout variant to its numeric value.
// Used by both AudioChannelLayout.getValue and AudioChannelLayout.parse.
let AUDIO_CHANNEL_LAYOUT_VALUES: Array<(AudioChannelLayout, Int64)> = [
    (AudioChannelLayout.ChLayoutUnknown, 0),
    (AudioChannelLayout.ChLayoutMono, 4),
    (AudioChannelLayout.ChLayoutStereo, 3),
    (AudioChannelLayout.ChLayoutStereoDownmix, 1610612736),
    (AudioChannelLayout.ChLayout2point1, 11),
    (AudioChannelLayout.ChLayout3point0, 259),
    (AudioChannelLayout.ChLayoutSurround, 7),
    (AudioChannelLayout.ChLayout3point1, 15),
    (AudioChannelLayout.ChLayout4point0, 263),
    (AudioChannelLayout.ChLayoutQuad, 51),
    (AudioChannelLayout.ChLayoutQuadSide, 1539),
    (AudioChannelLayout.ChLayout2point0point2, 206158430211),
    (AudioChannelLayout.ChLayoutAmbOrder1AcnN3d, 17592186044417),
    (AudioChannelLayout.ChLayoutAmbOrder1AcnSn3d, 17592186048513),
    (AudioChannelLayout.ChLayoutAmbOrder1Fuma, 17592186044673),
    (AudioChannelLayout.ChLayout4point1, 271),
    (AudioChannelLayout.ChLayout5point0, 1543),
    (AudioChannelLayout.ChLayout5point0Back, 55),
    (AudioChannelLayout.ChLayout2point1point2, 206158430219),
    (AudioChannelLayout.ChLayout3point0point2, 206158430215),
    (AudioChannelLayout.ChLayout5point1, 1551),
    (AudioChannelLayout.ChLayout5point1Back, 63),
    (AudioChannelLayout.ChLayout6point0, 1799),
    (AudioChannelLayout.ChLayoutHexagonal, 311),
    (AudioChannelLayout.ChLayout3point1point2, 20495),
    (AudioChannelLayout.ChLayout6point0Front, 1731),
    (AudioChannelLayout.ChLayout6point1, 1807),
    (AudioChannelLayout.ChLayout6point1Back, 319),
    (AudioChannelLayout.ChLayout6point1Front, 1739),
    (AudioChannelLayout.ChLayout7point0, 1591),
    (AudioChannelLayout.ChLayout7point0Front, 1735),
    (AudioChannelLayout.ChLayout7point1, 1599),
    (AudioChannelLayout.ChLayoutOctagonal, 1847),
    (AudioChannelLayout.ChLayout5point1point2, 206158431759),
    (AudioChannelLayout.ChLayout7point1Wide, 1743),
    (AudioChannelLayout.ChLayout7point1WideBack, 255),
    (AudioChannelLayout.ChLayoutAmbOrder2AcnN3d, 17592186044418),
    (AudioChannelLayout.ChLayoutAmbOrder2AcnSn3d, 17592186048514),
    (AudioChannelLayout.ChLayoutAmbOrder2Fuma, 17592186044674),
    (AudioChannelLayout.ChLayout5point1point4, 185871),
    (AudioChannelLayout.ChLayout7point1point2, 206158431807),
    (AudioChannelLayout.ChLayout7point1point4, 185919),
    (AudioChannelLayout.ChLayout10point2, 6442473271),
    (AudioChannelLayout.ChLayout9point1point4, 6442636863),
    (AudioChannelLayout.ChLayout9point1point6, 212601067071),
    (AudioChannelLayout.ChLayoutHexadecagonal, 6442710839),
    (AudioChannelLayout.ChLayoutAmbOrder3AcnN3d, 17592186044419),
    (AudioChannelLayout.ChLayoutAmbOrder3AcnSn3d, 17592186048515),
    (AudioChannelLayout.ChLayoutAmbOrder3Fuma, 17592186044675)
]

/**
 * Audio AudioChannel Layout.
 * A 64-bit integer indicates that the appearance and order of the speakers for recording or playback.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioChannelLayout {
    /**
     * Unknown Channel Layout.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutUnknown
    |
    /**
     * Channel Layout For Mono, 1 channel in total.
     * Speaker layout: front center(FC).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutMono
    |
    /**
     * Channel Layout For Stereo, 2 channels in total.
     * Speaker layout: front left(FL), front right(FR).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutStereo
    |
    /**
     * Channel Layout For Stereo-Downmix, 2 channels in total.
     * Speaker layout: Stereo left, stereo right.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutStereoDownmix
    |
    /**
     * Channel Layout For 2.1, 3 channels in total.
     * Speaker layout: Stereo plus low-frequency effects(LFE).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout2point1
    |
    /**
     * Channel Layout For 3.0, 3 channels in total.
     * Speaker layout: Stereo plus back center(BC).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout3point0
    |
    /**
     * Channel Layout For Surround, 3 channels in total.
     * Speaker layout: Stereo plus FC.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutSurround
    |
    /**
     * Channel Layout For 3.1, 4 channels in total.
     * Speaker layout: Surround plus LFE.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout3point1
    |
    /**
     * Channel Layout For 4.0, 4 channels in total.
     * Speaker layout: Surround plus BC.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout4point0
    |
    /**
     * Channel Layout For Quad, 4 channels in total.
     * Speaker layout: Stereo plus left and right back speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutQuad
    |
    /**
     * Channel Layout For Quad-Side, 4 channels in total.
     * Speaker layout: Stereo plus left and right side speakers(SL, SR).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutQuadSide
    |
    /**
     * Channel Layout For 2.0.2, 4 channels in total.
     * Speaker layout: Stereo plus left and right top side speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout2point0point2
    |
    /**
     * Channel Layout For ORDER1-ACN-N3D First Order Ambisonic(FOA), 4 channels in total.
     * First order, Ambisonic Channel Number(ACN) format, Normalization of three-D(N3D).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutAmbOrder1AcnN3d
    |
    /**
     * Channel Layout For ORDER1-ACN-SN3D FOA, 4 channels in total.
     * First order, ACN format, Semi-Normalization of three-D(SN3D).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutAmbOrder1AcnSn3d
    |
    /**
     * Channel Layout For ORDER1-FUMA FOA, 4 channels in total.
     * First order, Furse-Malham(FuMa) format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutAmbOrder1Fuma
    |
    /**
     * Channel Layout For 4.1, 5 channels in total.
     * Speaker layout: 4.0 plus LFE.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout4point1
    |
    /**
     * Channel Layout For 5.0, 5 channels in total.
     * Speaker layout: Surround plus two side speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout5point0
    |
    /**
     * Channel Layout For 5.0-Back, 5 channels in total.
     * Speaker layout: Surround plus two back speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout5point0Back
    |
    /**
     * Channel Layout For 2.1.2, 5 channels in total.
     * Speaker layout: 2.0.2 plus LFE.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout2point1point2
    |
    /**
     * Channel Layout For 3.0.2, 5 channels in total.
     * Speaker layout: 2.0.2 plus FC.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout3point0point2
    |
    /**
     * Channel Layout For 5.1, 6 channels in total.
     * Speaker layout: 5.0 plus LFE.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout5point1
    |
    /**
     * Channel Layout For 5.1-Back, 6 channels in total.
     * Speaker layout: 5.0-Back plus LFE.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout5point1Back
    |
    /**
     * Channel Layout For 6.0, 6 channels in total.
     * Speaker layout: 5.0 plus BC.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout6point0
    |
    /**
     * Channel Layout For Hexagonal, 6 channels in total.
     * Speaker layout: 5.0-Back plus BC.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutHexagonal
    |
    /**
     * Channel Layout For 3.1.2, 6 channels in total.
     * Speaker layout: 3.1 plus two top front speakers(TFL, TFR).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout3point1point2
    |
    /**
     * Channel Layout For 6.0-Front, 6 channels in total.
     * Speaker layout: Quad-Side plus left and right front center speakers(FLC, FRC).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout6point0Front
    |
    /**
     * Channel Layout For 6.1, 7 channels in total.
     * Speaker layout: 5.1 plus BC.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout6point1
    |
    /**
     * Channel Layout For 6.1-Back, 7 channels in total.
     * Speaker layout: 5.1-Back plus BC.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout6point1Back
    |
    /**
     * Channel Layout For 6.1-Front, 7 channels in total.
     * Speaker layout: 6.0-Front plus LFE.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout6point1Front
    |
    /**
     * Channel Layout For 7.0, 7 channels in total.
     * Speaker layout: 5.0 plus two back speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout7point0
    |
    /**
     * Channel Layout For 7.0-Front, 7 channels in total.
     * Speaker layout: 5.0 plus left and right front center speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout7point0Front
    |
    /**
     * Channel Layout For 7.1, 8 channels in total.
     * Speaker layout: 5.1 plus two back speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout7point1
    |
    /**
     * Channel Layout For Octagonal, 8 channels in total.
     * Speaker layout: 5.0 plus BL, BR and BC.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutOctagonal
    |
    /**
     * Channel Layout For 5.1.2, 8 channels in total.
     * Speaker layout: 5.1 plus two top side speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout5point1point2
    |
    /**
     * Channel Layout For 7.1-Wide, 8 channels in total.
     * Speaker layout: 5.1 plus left and right front center speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout7point1Wide
    |
    /**
     * Channel Layout For 7.1-Wide, 8 channels in total.
     * Speaker layout: 5.1-Back plus left and right front center speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout7point1WideBack
    |
    /**
     * Channel Layout For ORDER2-ACN-N3D Higher Order Ambisonics(HOA), 9 channels in total.
     * Second order, ACN format, N3D.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutAmbOrder2AcnN3d
    |
    /**
     * Channel Layout For ORDER2-ACN-SN3D HOA, 9 channels in total.
     * Second order, ACN format, SN3D.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutAmbOrder2AcnSn3d
    |
    /**
     * Channel Layout For ORDER2-FUMA HOA, 9 channels in total.
     * Second order, FuMa format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutAmbOrder2Fuma
    |
    /**
     * Channel Layout For 5.1.4, 10 channels in total.
     * Speaker layout: 5.1 plus four top speakers(TFL, TFR, TBL, TBR).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout5point1point4
    |
    /**
     * Channel Layout For 7.1.2, 10 channels in total.
     * Speaker layout: 7.1 plus two top side speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout7point1point2
    |
    /**
     * Channel Layout For 7.1.4, 12 channels in total.
     * Speaker layout: 7.1 plus four top speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout7point1point4
    |
    /**
     * Channel Layout For 10.2, 12 channels in total.
     * Speaker layout: FL, FR, FC, TFL, TFR, BL, BR, BC, SL, SR, wide left(WL), and wide right(WR).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout10point2
    |
    /**
     * Channel Layout For 9.1.4, 14 channels in total.
     * Speaker layout: 7.1.4 plus two wide speakers(WL, WR).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout9point1point4
    |
    /**
     * Channel Layout For 9.1.6, 16 channels in total.
     * Speaker layout: 9.1.4 plus two top side speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout9point1point6
    |
    /**
     * Channel Layout For Hexadecagonal, 16 channels in total.
     * Speaker layout: Octagonal plus two wide speakers, six top speakers(TFL, TFR, TFC, TBL, TBR, TBC).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutHexadecagonal
    |
    /**
     * Channel Layout For ORDER3-ACN-N3D HOA, 16 channels in total.
     * Third order, ACN format, N3D.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutAmbOrder3AcnN3d
    |
    /**
     * Channel Layout For ORDER3-ACN-SN3D HOA, 16 channels in total.
     * Third order, ACN format, N3D.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutAmbOrder3AcnSn3d
    |
    /**
     * Channel Layout For ORDER3-FUMA HOA, 16 channels in total.
     * Third order, FuMa format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutAmbOrder3Fuma
    | ...

    func getValue(): Int64 {
        for ((item, itemValue) in AUDIO_CHANNEL_LAYOUT_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioChannelLayout: unknown variant")
    }

    static func parse(value: Int64): AudioChannelLayout {
        for ((item, itemValue) in AUDIO_CHANNEL_LAYOUT_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "AudioChannelLayout: value ${value} is invalid")
    }
}

// Single source of truth mapping each ChannelBlendMode variant to its numeric value.
// Used by both ChannelBlendMode.getValue and ChannelBlendMode.parse.
let CHANNEL_BLEND_MODE_VALUES: Array<(ChannelBlendMode, Int32)> = [
    (ChannelBlendMode.ModeDefault, 0),
    (ChannelBlendMode.ModeBlendLr, 1),
    (ChannelBlendMode.ModeAllLeft, 2),
    (ChannelBlendMode.ModeAllRight, 3)
]

/**
 * Enumerates the audio channel blending modes.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum ChannelBlendMode {
    /**
     * No channel process.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ModeDefault
    |
    /**
     * Blends the left and right channels together.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ModeBlendLr
    |
    /**
     * Copies the left channel and applies it to both the left and right channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ModeAllLeft
    |
    /**
     * Copies the right channel and applies it to both the left and right channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ModeAllRight
    | ...

    func getValue(): Int32 {
        for ((item, itemValue) in CHANNEL_BLEND_MODE_VALUES) {
            if (item == this) {
                return itemValue
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "ChannelBlendMode: unknown variant")
    }

    static func parse(value: Int32): ChannelBlendMode {
        for ((item, itemValue) in CHANNEL_BLEND_MODE_VALUES) {
            if (itemValue == value) {
                return item
            }
        }
        throw BusinessException(ERR_INVALID_PARAM, "ChannelBlendMode: value ${value} is invalid")
    }
}
