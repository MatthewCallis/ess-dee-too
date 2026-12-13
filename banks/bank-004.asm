; Generated bank 004.

org $C40000

; Region: Audio_Waveform_13_bank_44
; Continuation of the violin BRR block split at $C40000.
  includeAsset("../assets/audio/brr/03fbcc-title-instrument-s13.wav", "som.brr.segment", startByte: 1076, byteLength: 5638)

; som.md Audio Waveforms 041606-041EA4: 波形 [14]
; Region: Audio_Waveform_14
dataStruct AudioSample14Header: AudioLengthHeader, {
  payload_bytes = AudioSample15Header - AudioSample14
}
AudioSample14:
  includeAsset("../assets/audio/brr/041608-waveform-14.wav", "som.brr.pcm")

; som.md Audio Waveforms 041EA5-04230B: 波形 [15]
; Region: Audio_Waveform_15
; High Hat
dataStruct AudioSample15Header, {
  payload_bytes = AudioSample16Header - AudioSample15
}
AudioSample15:
  includeAsset("../assets/audio/brr/041ea7-waveform-15.wav", "som.brr.pcm")

; som.md Audio Waveforms 04230C-043906: 波形 [16]
; Region: Audio_Waveform_16
; Ride Cymbal
dataStruct AudioSample16Header, {
  payload_bytes = AudioSample17Header - AudioSample16
}
AudioSample16:
  includeAsset("../assets/audio/brr/04230e-waveform-16.wav", "som.brr.pcm")

; som.md Audio Waveforms 043907-043F9B: 波形 [17]
; Region: Audio_Waveform_17
dataStruct AudioSample17Header: AudioLengthHeader, {
  payload_bytes = AudioSample18Header - AudioSample17
}
AudioSample17:
  includeAsset("../assets/audio/brr/043909-waveform-17.wav", "som.brr.pcm")

; som.md Audio Waveforms 043F9C-0447F2: 波形 [18]
; Region: Audio_Waveform_18
; Kick Drum
dataStruct AudioSample18Header, {
  payload_bytes = AudioSample19Header - AudioSample18
}
AudioSample18:
  includeAsset("../assets/audio/brr/043f9e-waveform-18.wav", "som.brr.pcm")

; som.md Audio Waveforms 0447F3-045988: 波形 [19]
; Region: Audio_Waveform_19
; Snare Drum
dataStruct AudioSample19Header, {
  payload_bytes = AudioSample1AHeader - AudioSample19
}
AudioSample19:
  includeAsset("../assets/audio/brr/0447f5-waveform-19.wav", "som.brr.pcm")

; som.md Audio Waveforms 045989-046254: 波形 [1A]
; Region: Audio_Waveform_1A
; Rim Hit
dataStruct AudioSample1AHeader, {
  payload_bytes = AudioSample1BHeader - AudioSample1A
}
AudioSample1A:
  includeAsset("../assets/audio/brr/04598b-waveform-1a.wav", "som.brr.pcm")

; som.md Audio Waveforms 046255-046CE2: 波形 [1B]
; Region: Audio_Waveform_1B
; Clap
dataStruct AudioSample1BHeader, {
  payload_bytes = TitleInstrumentS1CHeader - AudioSample1B
}
AudioSample1B:
  includeAsset("../assets/audio/brr/046257-waveform-1b.wav", "som.brr.pcm")

; som.md Audio Waveforms 046CE3-048E14: 波形 [1C]
; Region: Audio_Waveform_1C
; Crash Cymbal
dataStruct TitleInstrumentS1CHeader, {
  payload_bytes = AudioSample1DHeader - AudioSample1C
}
AudioSample1C:
  includeAsset("../assets/audio/brr/046ce5-title-instrument-s1c.wav", "som.brr.pcm")

; som.md Audio Waveforms 048E15-04954B: 波形 [1D]
; Region: Audio_Waveform_1D
; Vibraphone
dataStruct AudioSample1DHeader, {
  payload_bytes = AudioSample1EHeader - AudioSample1D
}
AudioSample1D:
  includeAsset("../assets/audio/brr/048e17-waveform-1d.wav", "som.brr.pcm")

; som.md Audio Waveforms 04954C-049FD9: 波形 [1E]
; Region: Audio_Waveform_1E
dataStruct AudioSample1EHeader: AudioLengthHeader, {
  payload_bytes = LogoWhaleBrrHeader - AudioSample1E
}
AudioSample1E:
  includeAsset("../assets/audio/brr/04954e-waveform-1e.wav", "som.brr.pcm")

; som.md Audio Waveforms 049FDA-04B058: 波形 [1F]
; Region: Audio_Waveform_1F
; Logo whale
dataStruct LogoWhaleBrrHeader, {
  payload_bytes = AudioSample20Header - AudioSample1F
}
AudioSample1F:
  includeAsset("../assets/audio/brr/049fdc-logo-whale-brr.wav", "som.brr.pcm")

; som.md Audio Waveforms 04B059-04BB88: 波形 [20]
; Region: Audio_Waveform_20
dataStruct AudioSample20Header: AudioLengthHeader, {
  payload_bytes = AudioSample21Header - AudioSample20
}
AudioSample20:
  includeAsset("../assets/audio/brr/04b05b-waveform-20.wav", "som.brr.pcm")

; som.md Audio Waveforms 04BB89-04D33C: 波形 [21]
; Region: Audio_Waveform_21
dataStruct AudioSample21Header: AudioLengthHeader, {
  payload_bytes = Song_SecretOfTheAridSands - AudioSample21
}
AudioSample21:
  includeAsset("../assets/audio/brr/04bb8b-waveform-21.wav", "som.brr.pcm")

Song_SecretOfTheAridSands:
  incsrc "../assets/native/songs/Song_SecretOfTheAridSands.asm"

Song_TheFairyChild:
  incsrc "../assets/native/songs/Song_TheFairyChild.asm"

Song_TheOrphanOfTheStorm:
  incsrc "../assets/native/songs/Song_TheOrphanOfTheStorm.asm"

Song_EightRingingBells:
  incsrc "../assets/native/songs/Song_EightRingingBells.asm"

Song_Danger:
  incsrc "../assets/native/songs/Song_Danger.asm"

Song_FarThunder:
  incsrc "../assets/native/songs/Song_FarThunder.asm"
