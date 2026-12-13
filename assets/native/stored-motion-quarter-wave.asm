; Stored copy starts at the high byte of sample 191. The last eight words extend the peak.
StoredQuarterWaveCopySample191HighByte:
  incbin "../raw/00f000.bin":$0F24..$0F25
StoredQuarterWaveCopySamples192Through256:
  incbin "../raw/00f000.bin":$0F25..$0FA7
StoredQuarterWaveCopyMaximumPlateau:
  incbin "../raw/00f000.bin":$0FA7..$0FB7
