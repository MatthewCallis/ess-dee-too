; Generated bank 015.

org $D50000

; som.md ROM Map 150000-157FFF: Graphics / グラフィック; ランディ | som.md ROM Map 150000-1A0FFF: Graphics /
; グラフィック; キャラ画像 (4BPP)
; Region: Graphics_Boy
BoyFrameTileStrip:
  includeAsset("../assets/images/npc/party-shared-frames.png", "som.sprite.frames", layout: "../assets/images/npc/party-shared-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "boy-tiles")

; som.md ROM Map 158000-15FFFF: Graphics / グラフィック; プリム
; Region: Graphics_Girl
GirlFrameTileStrip:
  includeAsset("../assets/images/npc/party-shared-frames.png", "som.sprite.frames", layout: "../assets/images/npc/party-shared-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "girl-tiles")
