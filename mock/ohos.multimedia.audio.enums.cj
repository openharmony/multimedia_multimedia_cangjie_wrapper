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
import std.deriving.Derive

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
}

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
}

/**
 * Enumerates the audio concurrency modes.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioConcurrencyMode {
    /**
     * Uses the system strategy by default.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ConcurrencyDefault
    |
    /**
     * Concurrent with other audio streams, that is, audio mixing.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ConcurrencyMixWithOthers
    |
    /**
     * Ducks other audio streams.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ConcurrencyDuckOthers
    |
    /**
     * Pauses other audio streams.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ConcurrencyPauseOthers
    | ...
}

/**
 * Enumerates the audio data callback results.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioDataCallbackResult {
    /**
     * The callback data is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Invalid
    |
    /**
     * The callback data is valid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Valid
    | ...
}

/**
 * Enumerates the error codes available for audio management.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioErrors {
    /**
     * Unsupported state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorIllegalState
    |
    /**
     * Invalid parameter.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorInvalidParam
    |
    /**
     * Memory allocation failure.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorNoMemory
    |
    /**
     * Too many audio streams.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorStreamLimit
    |
    /**
     * System error.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorSystem
    |
    /**
     * Processing timeout.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorTimeout
    |
    /**
     * Unsupported parameter value.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorUnsupported
    | ...
}

/**
 * Enumerates whether an audio stream can be recorded by other applications.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.PlaybackCapture"
]
public enum AudioPrivacyType {
    /**
     * The audio stream can be recorded or screen-projected by other applications and is not privacy-related.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.PlaybackCapture"
    ]
    PrivacyTypePublic
    |
    /**
     * The audio stream cannot be recorded or screen-projected by other applications.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.PlaybackCapture"
    ]
    PrivacyTypePrivate
    | ...
}

/**
 * Enumerates the audio effect modes.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public enum AudioEffectMode {
    /**
     * The audio effect is disabled.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    EffectNone
    |
    /**
     * The default audio effect is used.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    EffectDefault
    | ...
}

/**
 * Enumerates the audio encoding types.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioEncodingType {
    /**
     * Invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    EncodingTypeInvalid
    |
    /**
     * PCM encoding.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    EncodingTypeRaw
    | ...
}

/**
 * Enumerates the audio renderer rates.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public enum AudioRendererRate {
    /**
     * Normal rate.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    RenderRateNormal
    |
    /**
     * Double rate.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    RenderRateDouble
    |
    /**
     * 0.5x rate.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    RenderRateHalf
    | ...
}

/**
 * Enumerates the audio sample formats.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioSampleFormat {
    /**
     * Invalid format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleFormatInvalid
    |
    /**
     * Unsigned 8-bit integer.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleFormatU8
    |
    /**
     * Signed 16-bit integer, little endian.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleFormatS16le
    |
    /**
     * Signed 24-bit integer, little endian.
     *
     * Due to system restrictions, only some devices support this sampling format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleFormatS24le
    |
    /**
     * Signed 32-bit integer, little endian.
     *
     * Due to system restrictions, only some devices support this sampling format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleFormatS32le
    |
    /**
     * Signed 32-bit floating-point number, little endian.
     *
     * Due to system restrictions, only some devices support this sampling format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleFormatF32le
    | ...
}

/**
 * Enumerates the audio sampling rates. The sampling rates supported vary according to the device in use.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioSamplingRate {
    /**
     * The sampling rate is 8000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate8000
    |
    /**
     * The sampling rate is 11025.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate11025
    |
    /**
     * The sampling rate is 12000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate12000
    |
    /**
     * The sampling rate is 16000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate16000
    |
    /**
     * The sampling rate is 22050.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate22050
    |
    /**
     * The sampling rate is 24000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate24000
    |
    /**
     * The sampling rate is 32000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate32000
    |
    /**
     * The sampling rate is 44100.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate44100
    |
    /**
     * The sampling rate is 48000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate48000
    |
    /**
     * The sampling rate is 64000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate64000
    |
    /**
     * The sampling rate is 88200.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate88200
    |
    /**
     * The sampling rate is 96000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate96000
    |
    /**
     * The sampling rate is 176400.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate176400
    |
    /**
     * The sampling rate is 192000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate192000
    | ...
}

/**
 * Enumerates the audio ring modes.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Communication"
]
public enum AudioRingMode {
    /**
     * Silent mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    RingerModeSilent
    |
    /**
     * Vibration mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    RingerModeVibrate
    |
    /**
     * Normal mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    RingerModeNormal
    | ...
}

/**
 * Enumerates the audio scenes.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Communication"
]
public enum AudioScene {
    /**
     * Default audio scene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    AudioSceneDefault
    |
    /**
     * Ringing audio scene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    AudioSceneRinging
    |
    /**
     * Phone call audio scene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    AudioScenePhoneCall
    |
    /**
     * Voice chat audio scene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    AudioSceneVoiceChat
    | ...
}

/**
 * Enumerates the reasons for deactivating an audio session.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioSessionDeactivatedReason {
    /**
     * The application focus is preempted.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    DeactivatedLowerPriority
    |
    /**
     * The audio session times out.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    DeactivatedTimeout
    | ...
}

/**
 * Enumerates the audio states.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioState {
    /**
     * Invalid state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StateInvalid
    |
    /**
     * Creating instance state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StateNew
    |
    /**
     * Prepared.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StatePrepared
    |
    /**
     * Running.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StateRunning
    |
    /**
     * Stopped.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StateStopped
    |
    /**
     * Released.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StateReleased
    |
    /**
     * Paused.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StatePaused
    | ...
}

/**
 * Enumerates the reasons for audio stream device changes.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public enum AudioStreamDeviceChangeReason {
    /**
     * Unknown reason.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    ReasonUnknown
    |
    /**
     * A new device is available.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    ReasonNewDeviceAvailable
    |
    /**
     * The old device is unavailable. When this reason is reported, consider pausing audio playback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    ReasonOldDeviceUnavailable
    |
    /**
     * Forcibly selected.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    ReasonOverrode
    |
    /**
     * The audio session has been activated.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    ReasonSessionActivated
    |
    /**
     * An audio stream with higher priority appears.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    ReasonStreamPriorityChanged
    | ...
}

/**
 * Enumerates the audio volume types.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Volume"
]
public enum AudioVolumeType {
    /**
     * Audio volume type for voice calls.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    VoiceCall
    |
    /**
     * Audio volume type for ringtones.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    Ringtone
    |
    /**
     * Audio volume type for media purpose.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    Media
    |
    /**
     * Audio volume type for alarming.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    Alarm
    |
    /**
     * Audio volume type for accessibility.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    Accessibility
    |
    /**
     * Audio volume type for voice assistant.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    VoiceAssistant
    | ...
}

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
}

/**
 * Enumerates the device connection statuses.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public enum DeviceChangeType {
    /**
     * Connected.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Connect
    |
    /**
     * Disconnected.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Disconnect
    | ...
}

/**
 * Enumerates the audio device flags.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public enum DeviceFlag {
    /**
     * Output devices.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    OutputDevicesFlag
    |
    /**
     * Input devices.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    InputDevicesFlag
    |
    /**
     * All devices.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    AllDevicesFlag
    | ...
}

/**
 * Enumerates the device roles.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public enum DeviceRole {
    /**
     * Input role.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    InputDevice
    |
    /**
     * Output role.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    OutputDevice
    | ...
}

/**
 * Enumerates the device types.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public enum DeviceType {
    /**
     * Invalid device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Invalid
    |
    /**
     * Built-in earpiece.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Earpiece
    |
    /**
     * Built-in speaker.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Speaker
    |
    /**
     * Wired headset with a microphone.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    WiredHeadset
    |
    /**
     * Wired headset without a microphone.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    WiredHeadphones
    |
    /**
     * Bluetooth device using Synchronous Connection Oriented (SCO) links.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    BluetoothSco
    |
    /**
     * Bluetooth device using Advanced Audio Distribution Profile (A2DP) links.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    BluetoothA2dp
    |
    /**
     * Built-in microphone.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Mic
    |
    /**
     * USB Type-C headset.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    UsbHeadset
    |
    /**
     * Display port (DP), which is used to connect to external devices.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    DisplayPort
    |
    /**
     * Remote cast device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    RemoteCast
    |
    /**
     * USB device (excluding USB headsets).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    UsbDevice
    |
    /**
     * HDMI device (such as HDMI, ARC, and eARC).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Hdmi
    |
    /**
     * Wired digital device (such as S/PDIF).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    LineDigital
    |
    /**
     * Distributed device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    RemoteDaudio
    |
    /**
     * Hearing aid audio device. This original device type can be obtained after it is declared via
     * **declareDeviceTypesCompatibility**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    HearingAid
    |
    /**
     * Nearlink device. This original device type can be obtained after it is declared via
     * **declareDeviceTypesCompatibility**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Nearlink
    |
    /**
     * System private device. This device is a private device within the system, and applications can ignore it.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    SystemPrivate
    |
    /**
     * Default device type.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Default
    | ...
}

/**
 * Enumerates the audio device types by usage.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public enum DeviceUsage {
    /**
     * Media output device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    MediaOutputDevices
    |
    /**
     * Media input device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    MediaInputDevices
    |
    /**
     * All media devices.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    AllMediaDevices
    |
    /**
     * Call output device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    CallOutputDevices
    |
    /**
     * Call input device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    CallInputDevices
    |
    /**
     * All call devices.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    AllCallDevices
    | ...
}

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
}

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
}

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
}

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
}

/**
 * Enumerates the types of audio streams captured.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum SourceType {
    /**
     * Invalid audio source.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SourceTypeInvalid
    |
    /**
     * Mic source.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SourceTypeMic
    |
    /**
     * Voice recognition source.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SourceTypeVoiceRecognition
    |
    /**
     * Voice communication source. (The 3A algorithm is not enabled if recording is started independently. It is enabled
     * when the AudioRenderer of the STREAM_USAGE_VOICE_COMMUNICATION or
     * STREAM_USAGE_VIDEO_COMMUNICATION type is also used to start playback.)
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SourceTypeVoiceCommunication
    |
    /**
     * Voice message source.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SourceTypeVoiceMessage
    |
    /**
     * Camcorder source type.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SourceTypeCamcorder
    | ...
}

/**
 * Enumerates the types of audio streams played.
 */
@Derive[Equatable, ToString]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum StreamUsage {
    /**
     * Unknown content.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageUnknown
    |
    /**
     * Music.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageMusic
    |
    /**
     * VoIP voice call. (The 3A algorithm is enabled when this stream starts.)
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageVoiceCommunication
    |
    /**
     * Voice assistant.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageVoiceAssistant
    |
    /**
     * Audio stream for alarming.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageAlarm
    |
    /**
     * Voice message.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageVoiceMessage
    |
    /**
     * Ringtone.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageRingtone
    |
    /**
     * Notification.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageNotification
    |
    /**
     * Accessibility.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageAccessibility
    |
    /**
     * Movie or video.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageMovie
    |
    /**
     * Gaming.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageGame
    |
    /**
     * Audiobooks (including crosstalks and storytelling), news radio, and podcasts.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageAudiobook
    |
    /**
     * Navigation.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageNavigation
    |
    /**
     * VoIP video call. (The 3A algorithm is enabled when this stream starts.)
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageVideoCommunication
    | ...
}
