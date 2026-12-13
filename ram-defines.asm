; RAM and SRAM addresses identify bytes; multi-byte values occupy consecutive addresses.

; Save SRAM - Persistent zero-based file selection, 0-3 for displayed files 1-4; outside the
; mirrored 700-byte save records. SaveMenu_BuildFileList ($C75273) reads this byte and replaces
; values >= 4 with 0 before copying it to RAM_SAVE_SELECTED_SLOT. SaveMenu_ConfirmAndWrite ($C02E7D)
; writes the selected slot after serializing both record copies; get-spear observed $C02E8E store 0.
; The no-valid-files path of FileMenu_Initialize clears it at $C7525C. FileMenu_ActivateSelection
; reads it at $C75F4D and clears values >= 4 at $C75F57; adjacent file/load paths also store the
; selected slot at $C02EAF and $C7557D. CPU address $30:7FFF, offset $1FFF from the $30:6000 SRAM
; window; not a ROM file offset or WRAM mirror. The save-record checksum does not cover it.
; get-spear.act2 session 06ac7ee03e72c3beff5e31f02322c1ed Kingdom inn confirms slot 0; explicit
; stores at instructions 16623879 and 18058683 both write 0. This separate persistent byte is not in
; the mirrored record checksum. Continue remembers slot 0 through C7557D without writing either save
; record.
SRAM_LAST_SELECTED_FILE = $307FFF

; System - Zero disables the effect. Setup uses $20; bit 6 includes sprite colors, bit 7 selects
; return toward zero. In this capture: $00 -> $20 -> $A0 -> $00. Research from Luka first seed Watts
; proves setup 60 includes BG and OBJ colors, reversal E0, then 00; the earlier seed ceremony used
; BG-only 20/A0. The map-refresh caller-work sentinel makes this byte nonzero during real NMI,
; selecting the 7EBE00 palette for a 512-byte CGRAM upload. Final scratch restoration does not
; suppress the intermediate palette side effect.
RAM_PALETTE_TINT_FLAGS = $7E002A
RAM_EASTER_EGG_COUNTER = $7E002B ; System - Easter egg counter.

; Maps - Packed background strip request/status byte: BG1 command in bits 0..1, BG2 in bits 2..3;
; command 1 selects the far edge and command 2 the near edge. Bit 80/40 marks the corresponding
; staged buffer ready. The channel 7 consumer clears the byte after upload. $C0C608 stores BG1's
; units from Y; $C0C685-$C0C68A shifts the second layer's units left two and ORs them in. $C0C679
; clears both bytes when bit 2 of $7E0029 is set.
RAM_BG_PENDING_TILEMAP_EDGE_UNITS_V = $7E002E
; Maps - Packed background strip request/status byte: BG1 command in bits 0..1, BG2 in bits 2..3;
; command 1 selects the far edge and command 2 the near edge. Bit 80/40 marks the corresponding
; staged buffer ready. The channel 7 consumer clears the byte after upload. $C0C606 stores BG1's
; units from X; $C0C67E-$C0C683 shifts the second layer's units left two and ORs them in.
RAM_BG_PENDING_TILEMAP_EDGE_UNITS_H = $7E002F
RAM_MAP_LAYER2_TRANSPARENCY_ENABLED = $7E0030 ; Maps - Controls the map layer 2 transparency effect.

; System - Talking NPC's Character-array displacement in multiples of 0200. High-bit event actor
; selectors use this word; selector zero instead uses D4. Valid actor selection depends on the
; caller's current scene and does not establish presence. Size: 2 bytes.
RAM_TALKING_NPC_OFFSET = $7E003A
RAM_BG3_SCROLL_X = $7E003E ; System - BG3 H scroll Size: 2 bytes.
RAM_BG3_SCROLL_Y = $7E0040 ; System - BG3 V scroll Size: 2 bytes.
RAM_BUTTONS_HELD = $7E0042 ; System - Buttons held (3 words) Size: 6 bytes.
RAM_TEXT_ACTIVE = $7E0048 ; System - In text.
; System - Screen shake: bit 7 vertical (clear horizontal), bit 6 BG1, bit 5 BG2, low five bits
; optional countdown. Zero disables; E0 has no countdown and needs explicit stop.
RAM_SCREEN_SHAKE_FLAGS = $7E0049
RAM_SCRIPT_TIMER = $7E004F ; System - Script timer.
; System - Five-phase gameplay scheduler, values 0..4. Phase 3 services the event interpreter; timed
; event waits decrement once per eligible event update, approximately 12 Hz in the full intro.
RAM_UPDATE_CYCLE_COUNTER = $7E0056
RAM_BOSS_FLAG = $7E005C ; System - Boss flag.
; System - Per-update horizontal XOR mask: bit 1 for BG1, bit 2 for BG2. Cleared every update;
; C0C170 converts each selected bit to scroll-low bit 1.
RAM_SCREEN_SHAKE_X_MASK = $7E005E
; System - Per-update vertical XOR mask: bit 1 for BG1, bit 2 for BG2. E0 earthquake alternates
; 00/06 by frame parity, giving XOR-2 scroll-low values.
RAM_SCREEN_SHAKE_Y_MASK = $7E005F

; Maps - Last serviced tile-aligned BG1 horizontal scroll: RAM_BG1_ROOM_SCROLL_X masked with $FFF0.
; A mismatch schedules a tilemap column transfer. Size: 2 bytes. $C0C5A6-$C0C5D5 caches, compares
; and rewrites it. Haunted forest crossed this boundary twice in 583 frames.
RAM_BG1_SERVICED_TILE_SCROLL_X = $7E0088
; Maps - Last serviced tile-aligned BG1 vertical scroll: RAM_BG1_ROOM_SCROLL_Y masked with $FFF0. A
; mismatch schedules a tilemap row transfer. Size: 2 bytes. $C0C5D6-$C0C605 caches, compares and
; rewrites it. Haunted forest crossed this boundary ten times in 583 frames.
RAM_BG1_SERVICED_TILE_SCROLL_Y = $7E008A
; Maps - Last serviced tile-aligned BG2 horizontal scroll: RAM_BG2_ROOM_SCROLL_X masked with $FFF0.
; Only tracked while RAM_MAP_SECOND_LAYER_ACTIVE is nonzero. Size: 2 bytes. $C0C611-$C0C640 caches,
; compares and rewrites it. Haunted forest crossed this boundary 23 times in 583 frames.
RAM_BG2_SERVICED_TILE_SCROLL_X = $7E008C
; Maps - Last serviced tile-aligned BG2 vertical scroll: RAM_BG2_ROOM_SCROLL_Y masked with $FFF0.
; Only tracked while RAM_MAP_SECOND_LAYER_ACTIVE is nonzero. Size: 2 bytes. $C0C641-$C0C670 caches,
; compares and rewrites it. Haunted forest crossed this boundary 40 times in 583 frames.
RAM_BG2_SERVICED_TILE_SCROLL_Y = $7E008E

; System - Number of active animated screen-effect records at RAM_SCREEN_EFFECT_RECORDS. Zero skips
; the whole driver. Unrelated to RAM_MAP_EXIT_SCREEN_EFFECT, which selects a map transition style.
; $C2BADD reads it on every even frame and walks that many 16-byte records; haunted forest held one
; for all 292 loop passes.
RAM_SCREEN_EFFECT_RECORD_COUNT = $7E009B
; System - Room width; sprite-layout X pointer during cannon flight.
RAM_ROOM_WIDTH_TILES_SPRITE_POINTER_X = $7E009C
; System - Room height; sprite-layout Y pointer during cannon flight.
RAM_ROOM_HEIGHT_TILES_SPRITE_POINTER_Y = $7E009D
; System - BG1 room-relative camera origin word in pixels, wrapped with one layer dimension
; adjustment. It selects map cells and is subtracted from actor world coordinates. Size: 2 bytes.
RAM_BG1_ROOM_SCROLL_X = $7E00A8
; System - BG1 room-relative camera origin word in pixels, wrapped with one layer dimension
; adjustment. It selects map cells and is subtracted from actor world coordinates. Size: 2 bytes.
RAM_BG1_ROOM_SCROLL_Y = $7E00AA
; System - BG2 room-relative camera origin word in pixels, wrapped with one layer dimension
; adjustment. It selects map cells and is subtracted from actor world coordinates. Size: 2 bytes.
RAM_BG2_ROOM_SCROLL_X = $7E00AC
; System - BG2 room-relative camera origin word in pixels, wrapped with one layer dimension
; adjustment. It selects map cells and is subtracted from actor world coordinates. Size: 2 bytes.
RAM_BG2_ROOM_SCROLL_Y = $7E00AE
; System - BG1 hardware scroll shadow word in pixels, wrapped to nine bits by the camera movers. The
; NMI writes low/high bytes and XORs the applicable shake bit into low-byte bit 1. Size: 2 bytes.
RAM_BG1_SCROLL_X = $7E00B0
; System - BG1 hardware scroll shadow word in pixels, wrapped to nine bits by the camera movers. The
; NMI writes low/high bytes and XORs the applicable shake bit into low-byte bit 1. Size: 2 bytes.
RAM_BG1_SCROLL_Y = $7E00B2
; System - BG2 hardware scroll shadow word in pixels, wrapped to nine bits by the camera movers. The
; NMI writes low/high bytes and XORs the applicable shake bit into low-byte bit 1. Size: 2 bytes.
RAM_BG2_SCROLL_X = $7E00B4
; System - BG2 hardware scroll shadow word in pixels, wrapped to nine bits by the camera movers. The
; two-layer NMI writes its low byte followed by zero, ignoring this word's high byte. Size: 2 bytes.
RAM_BG2_SCROLL_Y = $7E00B6

; Maps - Nonzero when the room draws a second map layer with its own scroll position. It enables the
; BG2 tile-boundary trackers and selects the separate BG2 scroll path in the NMI handler. $C0C60A
; loads it and $C0C60C skips the BG2 trackers when it is zero. Never read by the haunted-forest
; collectors; that branch fell through on all 583 frames, so the byte was nonzero throughout while
; BG2 crossed 63 tile boundaries against 12 for BG1.
RAM_MAP_SECOND_LAYER_ACTIVE = $7E00B9

RAM_ROOM_WIDTH_PIXELS = $7E00C0 ; System - Room width in pixels Size: 2 bytes.
RAM_ROOM_HEIGHT_PIXELS = $7E00C2 ; System - Room height in pixels Size: 2 bytes.
; System - Loaded-room tile-ID origin as a byte offset in bank 7F; subsequent rows are 128 bytes
; apart. Not a ROM pointer or PPU tilemap address. Size: 2 bytes.
RAM_MAP_LAYER1_TILE_ORIGIN = $7E00C8
; System - Loaded-room tile-ID origin as a byte offset in bank 7F; subsequent rows are 128 bytes
; apart. Not a ROM pointer or PPU tilemap address. Size: 2 bytes.
RAM_MAP_LAYER2_TILE_ORIGIN = $7E00CA
; System - Buttons pressed (3 bytes) Size: 3 bytes. Replacement commit clears only
; CC+controllerIndex. A failed search leaves this input byte unchanged. This array remains three
; bytes; controlled raw controller indexes do not expand its ownership.
RAM_BUTTONS_PRESSED = $7E00CC
; System - State $85 waits for actor actions; $C1F348 resumes state 1 when all eligible present
; actors have busy flag zero. State $83 waits for a button press; retained from the original
; reference. Opcode $08 advances its script pointer before waiting. Looping actions can continue
; visually with busy already clear. Observed in both rescue ACT2 captures.
RAM_SCRIPT_STATE = $7E00D0
; System - Script address Size: 3 bytes. ACT2 session 06ac7ee03e72c3beff5e31f02322c1ed. All 42
; interpreter fetch pointers resolve and match the ROM; call $041B selects $CA0F12.
RAM_SCRIPT_ADDRESS = $7E00D1
; System - Talking party member's $0200-byte actor displacement: 0 boy, $0200 girl, $0400 sprite.
; Size: 2 bytes. Opcode 38 compares the high byte at D5 shifted right once with its zero-based
; party-index argument. Both inn tests (1 and 2) fail with D5=0, skipping the girl/sprite branch
; jumps. This is an actor displacement, not a party index stored directly.
RAM_TALKING_PLAYER_OFFSET = $7E00D4
; System - Script return address Size: 3 bytes. ACT2 session 06ac7ee03e72c3beff5e31f02322c1ed. Call
; 24 1B at C93D04 stores return $C93D06; opcode 02 restores it after the HP/status helper.
RAM_SCRIPT_RETURN_ADDRESS = $7E00D6
; System - Currently controlled characters (3 bytes) Size: 3 bytes. Controller assignment bytes
; encode Boy/Girl/Sprite as 01/02/04; controller recovery writes 0 before selecting a replacement.
; Event 2C derives an unchecked X8 index from the removed actor live-owner low nibble, separate from
; actor slot selection.
RAM_CONTROLLED_CHARACTERS = $7E00D9
; System - Current or pending destination room ID; low 9 bits loaded from the exit record. Size: 2
; bytes. Room 000F selects the debug room at C89010; entry event 064F is empty.
RAM_MAP_EXIT_DESTINATION = $7E00DC

RAM_MAP_EXIT_DESTINATION_X = $7E00DE ; Maps - X coordinate at the destination map entrance.
; Maps - Packed destination Y coordinate: tile Y is value >> 1; bit 0 is transferred to $BF bit 7.
; USA ROM C0/CA3D-C0/CA42. The low-bit purpose remains unresolved.
RAM_MAP_EXIT_DESTINATION_Y = $7E00DF
; Maps - Packed fourth byte of the ROM exit record; used to derive entrance direction/style. USA ROM
; C1/E7F2-C1/E7F6; C1/DD77-C1/DDA6.
RAM_MAP_EXIT_PACKED_ENTRANCE_FLAGS = $7E00E0
RAM_MAP_EXIT_ENTRANCE_STYLE = $7E00E1 ; Maps - Character entrance style for the pending map exit.
RAM_MAP_EXIT_SCREEN_EFFECT = $7E00E2 ; Maps - Screen effect for the pending map exit.
RAM_MAP_SCREEN_FADE_WAIT_TIMER = $7E00E4 ; Maps - Delay timer used before a map screen fade.
; Maps - Duration timer for a map screen fade. Higher values produce a longer fade.
RAM_MAP_SCREEN_FADE_TIMER = $7E00E5
RAM_MAP_SCREEN_BRIGHTNESS = $7E00E6 ; Maps - Brightness used by map screen transitions.

; System - Map transition state, including special entrance/Flammie handling.
RAM_MAP_ENTRANCE_STYLE = $7E00E8

; Graphics synchronization - System-DP request bits shared by main-thread graphics work and
; interrupts. Gameplay NMI clears all bits at C0C166 after its services; bit 1 can request a barrier
; without the bit 0 regular-frame work. Opcode 35 writes 02, polls 6987 times and observes the
; physical 02->00 acknowledgment. One polling BNE is interrupted through native NMI vector 0100.
; Other mask meanings and the separate world-map acknowledgment policy retain their individual code
; contracts.
RAM_VBLANK_WORK_REQUESTS = $7E00EC

; System - Combat/weapon-use flag. Bit $80 enables map combat and selects three nonparty combat
; graphics slots; clear selects nine noncombat NPC slots. $80 means usable; $00 means disabled. Room
; $85 writes $00; room $10 writes $80. Party slots remain separate. Boss paths have additional
; rules. Observed in both rescue ACT2 captures.
RAM_MAP_WEAPONS_USABLE = $7E00ED
RAM_BUTTON_CONFIGURATION = $7E00EE ; System - Button configuration (3 bytes) Size: 3 bytes.
; System - Shared actor/effect flags. Bit 7 suppresses actor number/result and spell setup paths;
; the level-8 spell selector sets bit 6. World-flight initialization clears the byte.
RAM_ACTOR_EFFECT_STATE_FLAGS = $7E00F1
; System - 16-bit frame counter incremented by NMI; not elapsed hours. Size: 2 bytes. USA ROM
; C0/88CF selects a 16-bit accumulator; C0/88EE increments $F4. Replaces the tentative hours label
; in som.md.
RAM_SYSTEM_FRAME_COUNTER = $7E00F4
; System - Native NMI trampoline; Boot installs RTI; native NMI vector points here boot-screen.
RAM_NATIVE_NMI_TRAMPOLINE = $7E0100
; System - Native IRQ trampoline; Boot installs JML $7EA266 Size: 4 bytes. boot-screen.
RAM_NATIVE_IRQ_TRAMPOLINE = $7E0104
; System - Word room return-exit index at 0108..0109. Room permission changes save current exit 010E
; or clear it; commands 0B/0C also copy or clear it. Opcode 0D ORs 0800 into the entire word without
; validation. The effect kind 06 return consumer treats zero as unavailable. Save payload 2B9
; preserves both bytes. Separate from the event return cursor at D6..D8. Size: 2 bytes.
RAM_RETURN_EXIT_ID = $7E0108
; System - Current packed RGB offset: red bits 0-4, green 5-9, blue 10-14. It is added to or
; subtracted from each source color with component saturation. It is not the final palette color.
; Size: 2 bytes. Research from Luka first seed.
RAM_PALETTE_TINT_CURRENT_RGB = $7E010A
; System - Target RGB offset in bits 0-14; bit 15 selects subtraction rather than addition. In this
; capture it is $7669: R=9, G=19, B=29, addition. Size: 2 bytes. Research from Luka first seed Watts
; target is 43FF (R31,G31,B16, additive). Reversal starts with current RGB9,9,9 before the target is
; reached.
RAM_PALETTE_TINT_TARGET_RGB_FLAGS = $7E010C

; Maps - Tagged 16-bit room-entry selector. Ordinary event exits store a ten-bit exit-table index.
; World-map landing stores the nine-bit destination room with bit 15 set. Consumers can copy the
; entire word to the saved return selector. Size: 2 bytes. USA ROM C1/E7D6-C1/E7DE.
RAM_MAP_EXIT_ID = $7E010E

; System - Previous value of 011F captured by the room helper's word store at 011E. Paired with
; current 011F for the bit 20 transition test; exact entrance style 83 leaves both bytes unchanged.
RAM_PREVIOUS_ALLOWED_ITEMS = $7E011E
; System - Room/mode item-control byte. Room-header byte 4 is installed through the high byte of a
; word store at 011E, while its previous value moves to 011E. Low five header bits also seed room
; motion selection. Menus/file loading can install FF/FE; style 83 skips the room-helper update.
RAM_ALLOWED_ITEMS = $7E011F

; Boss workspace - Bank-7E actor base saved by the boss scheduler; nested helpers restore X from
; D=0200 plus 87. Size: 2 bytes.
RAM_BOSS_CURRENT_ACTOR = $7E0287
; Boss workspace - Near bank-7E frame work-list pointer, F800 plus allocation slot times 80 hex.
; Size: 2 bytes.
RAM_BOSS_CURRENT_FRAME_WORK = $7E0289

; System - 8x55 bit LFSR state Size: 55 bytes. The notes call this an LFSR; storage is mapped
; without endorsing that algorithm label. C0/38A0 uses addition for the 15-byte generator.
RAM_RNG_55_BYTE_STATE = $7E0306
RAM_RNG_55_BYTE_INDEX = $7E033D ; System - 8x55 bit LFSR offset.
RAM_RNG_55_BYTE_TAP_INDEX = $7E033E ; System - 8x55 bit LFSR tap offset.

; Boss - Segmented-serpent head wave center X, in integer map-coordinate units; initialized from
; head position and advanced by signed X speed. Size: 2 bytes.
RAM_SERPENT_ORIGIN_X = $7E0358
; Boss - Segmented-serpent head wave center Y, in integer map-coordinate units; initialized from
; head position and advanced by signed Y speed. Size: 2 bytes.
RAM_SERPENT_ORIGIN_Y = $7E035C

; System - During $C055EC, direct-page-$0300 scratch holds caller X masked with $1FFF, the selected
; actor's $200-byte slot offset. Size: 2 bytes. Routine-local identity only; other direct-page-$0300
; consumers may reuse it. Do not confuse the operand $83 here with actor-relative field +$83.
; Observed in both rescue ACT2 captures. Also reused by Chest_ResolveOpen at D=0300 for opener
; displacement 0000 (instruction 503400), while D+85 holds chest displacement 0600. This scratch
; name describes its earlier enemy-init scope, not every consumer.
RAM_ENEMY_INIT_SLOT_OFFSET_WORK = $7E0383

; Shared scratch / ring menu - Shared scratch, including stat modifier shift byte and zero-extended
; defense component. Size: 2 bytes. D=$0300 stat work uses A4; other lifetimes include the existing
; five-digit message buffer at 03A4..03A8. C04CB8 uses the low byte for the candidate weapon rank
; after masking owner bits; no new global word interpretation is implied.
RAM_SHARED_WORK_03A4 = $7E03A4

; System - Shared scratch: low-word money subtraction result at DP $0300; low byte holds the
; selected weapon-table ID during party weapon refresh. Size: 2 bytes. C03A15 stages $00B6 after
; subtracting 10 from 192; C03A2C/C03A31 copy its separate bytes into party money. Shared
; direct-page scratch outside this routine is not assigned a permanent role. The five-digit message
; converter also overlaps this scratch with encoded digits at 03A4..03A8. It is not always a money
; subtraction result. Also shared stat work: C04B94 uses the low byte as a four-stat counter;
; C04AAF/C04AD4 hold zero-extended head-armor defense components. This is not persistent money.
RAM_SHARED_WORK_03A6 = $7E03A6

; Shared scratch / ring menu - Shared scratch; body armor defense/magic-defense component during
; stat recalculation. Size: 2 bytes. High byte is cleared before 16-bit sums; earlier message
; conversion also overlaps this word. C04CB8 uses the low byte for category*9+rank, a weapon-table
; ID; Watts computes 0A from category 1 and rank 1.
RAM_SHARED_WORK_03A8 = $7E03A8
; Shared scratch / ring menu - Shared scratch; signed armor stat adjustment during C04B90. Observed
; +5; static alternate value FE means -2. Absolute BIT $0040 controls the branch, not a proven
; immediate flag.
RAM_SHARED_WORK_03AA = $7E03AA

; System - Actor weapon graphics/category byte during C04CB8; compared with the candidate weapon
; table graphics_0. DP 0300 scratch outside this routine is unassigned.
RAM_WEAPON_REFRESH_TYPE = $7E03AC
; System - Unsigned 16-bit amount during script money subtraction with direct page $0300. Size: 2
; bytes. C03A0D stores the command-37 argument, 10 GP here. This is a scratch operand, not the inn
; price-tier selector.
RAM_SCRIPT_MONEY_AMOUNT = $7E03AE
; System - Remaining party slots during C04CB8, initialized to 3 and decremented to zero; includes
; absent actors.
RAM_WEAPON_REFRESH_ACTORS_LEFT = $7E03B0
; System - During $C055EC, direct-page-$0300 scratch preserves the requested type byte while the
; routine initializes enemy or NPC stats. The low byte selects enemy IDs below $80 or the NPC path
; at/above $80. Captured examples include $06, $8B, $04, $D3 and $00. This documents the initializer
; lifetime, not a permanent actor type. Observed in both rescue ACT2 captures.
RAM_ENEMY_INIT_TYPE_WORK = $7E03B2

; Character scratch - During party initialization/stat recalculation with D=$0300, zero-based
; character index (0 boy, 1 girl, 2 sprite); named initialization increments it to a one-based
; inventory owner before granting equipment. C04D8D stores 1 for the girl; C04DE8 increments it and
; C04DFE/C04E1B read the word starting here as owner 2. The adjacent high byte is observed zero in
; those reads but has no separately established identity. Other scratch lifetimes may reuse this
; address.
RAM_PARTY_STAT_INDEX_WORK = $7E03BA
; Character scratch - Saved $0200-byte actor displacement during party initialization and stat
; recalculation with D=$0300. Word-sized; name-girl observes $0200. Not a global pointer or a
; permanent party selection. Size: 2 bytes. C04D81 saves X; C04D86, C04DC0 and C04E21 restore it
; around clearing, level computation and equipment grants. Nested C0464F/C04530 consumers use the
; same scoped workspace.
RAM_PARTY_STAT_ACTOR_OFFSET_WORK = $7E03BD

; Shared scratch / ring menu - Scoped long weapon record displacement pointer during stat
; recalculation. Size: 3 bytes. Bank D0 with weapon ID*12 low word; Y adds weapon table field base
; $1000+offset. Not a final record address.
RAM_STAT_WEAPON_RECORD_POINTER = $7E03C0
; Shared scratch / ring menu - Scoped long arm armor record displacement pointer during stat
; recalculation. Size: 3 bytes. Bank D0 with armor ID*10 low word; Y adds $3ED0+field. Observed
; Wristband/Power Wrist.
RAM_STAT_ARM_ARMOR_RECORD_POINTER = $7E03C3
; Shared scratch / ring menu - Scoped long body armor record displacement pointer during stat
; recalculation. Size: 3 bytes. Bank D0 with armor ID*10 low word; Y adds $3ED0+field. Observed
; Spiky Suit/Kung Fu Suit.
RAM_STAT_BODY_ARMOR_RECORD_POINTER = $7E03C6
; Shared scratch / ring menu - Scoped long head armor record displacement pointer during stat
; recalculation. Size: 3 bytes. Bank D0 with armor ID*10 low word; Y adds $3ED0+field. Observed Head
; Gear/Bare Head.
RAM_STAT_HEAD_ARMOR_RECORD_POINTER = $7E03C9

; System - Party displacement during C04CB8: 0000,0200,0400; low byte remains zero, high byte
; advances twice per slot. Size: 2 bytes.
RAM_WEAPON_REFRESH_ACTOR_OFFSET = $7E03CC
; System - Shared two-byte scratch: staged money-addition low word; during party weapon refresh the
; low byte scans categories 7 down to 0 and the high byte is cleared for word indexing. Size: 2
; bytes. Source-derived: C039ED stages the low word and C039A4 clamps the staged value to 9,999,999.
; The inn capture takes subtraction and does not write this addition scratch. Refund addition
; scratch is observed: low words 03F7 then 0429 (1015 then 1065).
RAM_SHARED_WORK_03D0 = $7E03D0
; System - High byte of the staged 24-bit money addition, during C039CF's add path. Source-derived
; companion to $03D0. C039A4 compares against $98:$967F; this capture does not exercise the addition
; or clamp branch. Refund addition scratch high byte is observed as zero for both credits; no
; saturation/overflow path is captured.
RAM_SCRIPT_MONEY_ADD_HIGH = $7E03D2
; System - 15 byte LFSR offset The random-byte engine replaces the state cell preceding the current
; index, then advances the index modulo 15. Its D+CC scratch is scoped to the call.
RAM_RNG_15_BYTE_INDEX = $7E03F0
; System - 15 byte LFSR state Size: 15 bytes. The notes call this an LFSR; storage is mapped without
; endorsing that algorithm label. C0/38A0 uses addition for the 15-byte generator. The random-byte
; engine replaces the state cell preceding the current index, then advances the index modulo 15. Its
; D+CC scratch is scoped to the call.
RAM_RNG_15_BYTE_STATE = $7E03F1
; System - 256 little-endian palette words, also used directly for CGRAM DMA while the effect is
; disabled. Size: 512 bytes. Research from Luka first seed.
RAM_BASE_PALETTE = $7E0600

; Boss workspace - Nine allocation bytes, zero=free. Slot i maps to actor E600+i*0200 and frame
; workspace F800+i*0080. Size: 9 bytes.
RAM_BOSS_ALLOCATED_SLOTS = $7E0E60

RAM_BOSS_SUBPIXEL_GRAVITY = $7E0FC0 ; System - Boss subpixel gravity Size: 2 bytes.
RAM_BOSS_GRAVITY = $7E0FC2 ; System - Boss gravity Size: 2 bytes.

; Ring menu - Controller input word used by the ring menu. Size: 2 bytes. C0696F/C06973 copy the
; selected controller word from $000042 + controller*2; the high byte at $1801 includes confirm $80
; and cancel $40.
RAM_RING_MENU_INPUT = $7E1800
; Ring menu - Ring setup, controller and refresh flags; partial bit interpretation. C06A6E sets bit
; $01 on the captured controller path, C06A9B packs the controller mask into bits 5-7, and C0761E
; requests display refresh with $04.
RAM_RING_MENU_CONTROL_FLAGS = $7E1802
; Ring menu - Ring selection/transition flags; partial bit interpretation. Bit $40 brackets
; confirmation/equipment handling; $02 is set after equipment changes and affects automatic
; equipped-item centering; $08 guards remembered category updates.
RAM_RING_MENU_SELECTION_FLAGS = $7E1803
; Ring menu - Ring action/message flags; partial bit interpretation. Shop selection sets $40;
; confirmation sets $80, which makes C07ED3 preserve the confirmation result instead of following
; normal message dismissal.
RAM_RING_MENU_ACTION_FLAGS = $7E1804

; Shared scratch / ring menu - Controller's initiating party index, distinct from the remotely
; selected menu actor. Set by C06A21; remains boy 0 while girl index 1 is selected. C06817 restores
; this actor on cancel.
RAM_RING_MENU_INITIATING_ACTOR_INDEX = $7E1805

; Ring menu - Party member selected by the ring: 0 boy, 1 girl, 2 sprite. C0749A converts this index
; to the $0200-byte actor stride. Captured value is 0. equip-armor selects boy 0 then girl 1, and
; cancel restores initiating boy 0. Y's high byte can still contain the ring category before SEP
; #$30.
RAM_RING_MENU_ACTOR_INDEX = $7E1808
; Ring menu - Active ring category. 0-2 select main ring lists; 3 weapons, 4 head armor, 5 body
; armor, 6 arm armor. This capture visits 2,4,5,6 after the shop.
RAM_RING_MENU_CATEGORY = $7E1809
; Ring menu - Zero-based visible selection within the current ring. C07ADF adds this byte to the
; stock pointer; equipment maps it through the rotation base at $182E.
RAM_RING_MENU_SELECTION_INDEX = $7E180A
; Ring menu - Number of elements in the current ring menu. C07160 scans $FFFF-terminated icon words
; and stores the count. Captured shop has six items; armor rings include an unequip entry.
RAM_RING_MENU_ITEM_COUNT = $7E180B
; Ring menu - Bank-D8 offset of the angle list for the current item count. Size: 2 bytes. C0717B
; reads D8FF18 + 2*(count-1); six items select $FF4E. This is a pointer, not an angular step.
RAM_RING_MENU_ANGLE_LIST_OFFSET = $7E180E
; Ring menu - Ring center X in screen pixels. Size: 2 bytes. C07134/C0713C use actor screen X minus
; 8; shop setup selects the shopkeeper actor.
RAM_RING_MENU_CENTER_X = $7E181A
; Ring menu - Ring center Y in screen pixels. Size: 2 bytes. C07140/C07147 add a caller-provided
; signed offset to actor screen Y; shop setup supplies -49.
RAM_RING_MENU_CENTER_Y = $7E181C
; Ring menu - Shared ring scratch word, with byte uses. Size: 2 bytes. Includes controller setup,
; graphics transfer work and equipment inventory base/scan state. C074AD stores $003C before
; wristband selection; C076CC later reuses its low byte. Inventory award reuses 1820 as
; raw/normalized item or weapon rank and 1821 as owner code. Consumable scans clear the owner byte.
; Phase-specific InventoryAwardWork operands retain the shared ring identity. Shared initialization
; first saves the field palette-context byte here. C06A5B sets control flag 01 for zero and clears
; it for nonzero; later scratch lifetimes retain the shared identity.
RAM_RING_MENU_WORK_20 = $7E1820
; Ring menu - Shared ring price/rendering scratch word. Size: 2 bytes. C07CD4 stores the adjusted
; shop price (45 here), consumed by affordability and debit. D0CB30/D0CBC7 also use it as a
; rendering cursor; it is not persistent money.
RAM_RING_MENU_WORK_22 = $7E1822
; Ring menu - Category base offset used to construct ring icons. Size: 2 bytes. D0CFA5 reads the
; category-indexed word at D8FD60; categories 4/5/6 use $0112/$013C/$0166.
RAM_RING_MENU_CATEGORY_ICON_OFFSET = $7E1828
; Ring menu - Equipment field address or field-relative offset, depending on phase. Size: 2 bytes.
; C074A9 stores $E1E2 for the selected boy arm field. D0D239/C07980 instead store $0062 relative to
; actor+$180; C079C3 restores the saved absolute low word.
RAM_RING_MENU_EQUIPMENT_FIELD_WORK = $7E182A
; Ring menu - Inventory byte offset relative to $7ECC00 during equipment work. Size: 2 bytes. List
; builders store a class base; C07694 stores the selected slot. Wristband resolves $003C. Shared
; menu work may reuse this location.
RAM_RING_MENU_INVENTORY_OFFSET_WORK = $7E182C
; Ring menu - Inventory-to-visible-ring rotation base. Size: 2 bytes. D0CF4A clears it; D0D2DB
; records the equipped item's index. C0763B adds it to the visible selection before wrapping.
; Nonzero rotation moves icon and owner arrays together; refreshed owner positions wrap by count
; minus the unequip entry. Observed girl Elbow Pad wraps after replacement.
RAM_RING_MENU_ROTATION_BASE = $7E182E
; Ring menu - Controller word index for ring input sampling. C06AA1 sets it; C06967 masks to one
; byte and doubles it for the controller word array.
RAM_RING_MENU_CONTROLLER_INDEX = $7E1836
; Ring menu - Shop stock pointer or equipment-class base, depending on ring phase. Size: 2 bytes.
; Shop setup stores bank-D8 offset $FC64. Armor list construction later stores global armor bases
; $0000/$0015/$002A here.
RAM_RING_MENU_LIST_BASE_WORK = $7E183C
; Ring menu - Actor-slot displacement supplied to ring initialization. Size: 2 bytes. Captured shop
; uses $0600; normal boy menu supplies 0. Shopkeeper positioning and type lookup use this
; displacement. Normal menu setup also supplies girl displacement $0200. The historical shopkeeper
; name describes the shop use; this initialization parameter is shared with party menu positioning.
; Shopkeeper palette loading reads this saved actor displacement, then reads its type at actor +
; 0180. It is separate from the field palette-context argument at DP 99.
RAM_RING_MENU_SHOPKEEPER_ACTOR_OFFSET = $7E183E
; Ring menu - Shop ID at initialization; armor class base during equip handling. Size: 2 bytes.
; C066B1 stores shop ID 2; C06AC9 selects its stock pointer. C07496 later overwrites it with
; arm-armor base $002A.
RAM_RING_MENU_CONTEXT_WORK = $7E1840
; Ring menu - Low word of the actor+$180 view used by ring display. Size: 2 bytes. C06A4F sets $E180
; + selected actor*$0200. C07154 temporarily selects the shopkeeper's $E780 view.
RAM_RING_MENU_ACTOR_STATS_POINTER = $7E1844
; Ring menu - Selected magic category or weapon being forged in the sub-ring menu. $00 Gnome or
; glove; $01 Undine or sword; $02 Salamando or axe; $03 Sylphid or spear; $04 Luna or whip; $05
; Dryad or bow; $06 Shade or boomerang; $07 Lumina or javelin.
RAM_RING_MENU_SUBMENU_SELECTION = $7E1846
; Ring menu - Operation performed by the current ring menu. $00 use or equip; $01 buy; $02 sell; $03
; forge. buy-stuff.act2 enters mode 1 at C06621 and later mode 0 for equipment. Modes 2/3 dispatch
; to sell/forge but are not executed here. Shared initialization preserves this byte. Sell tests
; selectable inventory using the inherited mode before assigning mode 2: mode 0 scans 36 armor
; bytes, mode 2 scans 48 armor/item bytes, other modes bypass the scan. Values outside an active
; menu lifetime need not be valid menu modes.
RAM_RING_MENU_MODE = $7E1847
; Ring menu - Selected party member's $0200-byte actor displacement. Size: 2 bytes. C07182-C0718D
; derive it from $1808; captured boy value is 0.
RAM_RING_MENU_ACTOR_OFFSET = $7E1849

; Shared scratch / ring menu - Armor-preview equipment-field offset relative to actor+$180,
; including selected actor displacement. Size: 2 bytes. D0D72A stores field offset plus 1849; long
; base $7EE180 then addresses current head/body/arm equipment.
RAM_RING_MENU_PREVIEW_EQUIPMENT_OFFSET = $7E184B
; Shared scratch / ring menu - Armor-preview inventory class byte offset relative to $7ECC00. Size:
; 2 bytes. D0D72D saves X from the equipment-class resolver before mapping the visible selection.
RAM_RING_MENU_PREVIEW_INVENTORY_BASE = $7E184D

; Ring menu - Shopkeeper type byte copied from actor+$180. D0CDB9/D0CDBD copy $CF from actor offset
; $0600. Price adjustment compares against $99; that alternate-price path is not exercised here.
; Palette loading resolves C81000 + type * 30 with mode-7 multiplication and copies 16 words. The
; 30-byte record stride and 32-byte copy length are distinct; the destination also depends on the
; ring palette-index mapper.
RAM_RING_MENU_SHOPKEEPER_TYPE = $7E185B
; Ring menu - Visible selection saved before equipment confirmation. C071E1 saves selection 0 before
; entering the wristband action.
RAM_RING_MENU_SELECTION_BACKUP = $7E185C
; Ring menu - Owner/empty-selection state saved before equipment confirmation. C071E7 saves $FF for
; the unowned wristband. C074D2 maps saved/current states into the 4-by-4 equipment action matrix;
; $FF maps to 1.
RAM_RING_MENU_OWNER_STATE_BACKUP = $7E185D
; Ring menu - Shared icon-position and equipment-class scratch word. Size: 2 bytes. Rendering
; repeatedly writes X coordinates here (D9FC58). C07490 saves inventory class offset $003C for the
; subsequent equipment scan.
RAM_RING_MENU_WORK_6A = $7E186A
; Ring menu - Shared icon-position and equipment-field scratch word. Size: 2 bytes. C06C72 copies
; ring center Y. C07493 later stores arm field offset $0062 for the actor+$180 view.
RAM_RING_MENU_WORK_6C = $7E186C
; Ring menu - Three remembered ring categories, indexed by party member. Size: 3 bytes. C06A36
; restores the selected member's byte; C06B68 updates it. Shop close restores a four-byte saved
; block, also covering the adjacent setting at $1873.
RAM_RING_MENU_REMEMBERED_CATEGORIES = $7E1870
; Ring menu - The Girl's remembered visible magic-family ordinal before resolution to the raw
; elemental family.
RAM_RING_MENU_GIRL_MAGIC_FAMILY_SELECTION = $7E1874
; Ring menu - The Sprite's remembered visible magic-family ordinal before resolution to the raw
; elemental family.
RAM_RING_MENU_SPRITE_MAGIC_FAMILY_SELECTION = $7E1875

; Shared scratch / ring menu - Remembered party index 0..2 for another character's menu. C06BDC
; writes only when selection differs from initiating actor; girl 1 is retained. C06AEB/C0698B use it
; as a candidate, not proof of presence.
RAM_RING_MENU_REMEMBERED_REMOTE_ACTOR = $7E1877

; Ring menu - One byte per raw elemental family. Bits 4-5 remember the Girl's spell ordinal and bits
; 0-1 remember the Sprite's spell ordinal. Size: 8 bytes.
RAM_RING_MENU_SPELL_ORDINALS_BY_FAMILY = $7E1878
; Ring menu - Ring icon words terminated by $FFFF; room for 12 icons plus terminator. Size: 26
; bytes. D0CF71 limits stock to 12 entries, D0CF96 appends the terminator, and C07160 counts the
; resulting icons.
RAM_RING_MENU_ICON_LIST = $7E1880
; Ring menu - Sixteen ring-entry metadata words. Size: 32 bytes. D0D308 clears all 32 bytes. Low
; owner indices and high availability flags guide selection; C071A2 tests $4000. Only a subset of
; bits is identified.
RAM_RING_MENU_ENTRY_FLAGS = $7E18A0
; Ring menu - Ring result/category byte with sentinel values. C06938 resets it to $80; C071FA saves
; main category 2 and C073F1 sets $C0 for armor handling. Do not interpret every value as a
; category.
RAM_RING_MENU_RESULT_CATEGORY = $7E19F0
; Ring menu - Result payload selected by the adjacent category byte. Consumables store an item ID.
; Spell selection starts with the spell ID and replaces it with the casting actor index on
; confirmation. The reset writes $80 via the high byte of the category word.
RAM_RING_MENU_RESULT_VALUE = $7E19F1
; Ring menu - Ring result actor mask, with $80 reset sentinel. C075FE writes 1 for the boy; index
; conversion gives 1/2/4 for boy/girl/sprite. C0693B resets the containing word to $8080.
RAM_RING_MENU_RESULT_ACTOR_MASK = $7E19F2

; Menu - Selected menu controller; Menu_GetControllerWordOffset returns twice this byte in X.
; Observed index 0. menu.act2 session 2c229c33fde7582fcb35ea85f1f1cb01.
RAM_MENU_CONTROLLER_INDEX = $7E19FD

; Menu and dialogue tile graphics - Pending menu/dialogue tile destination measured in 16-bit VRAM
; words. The normal NMI consumer writes it toVMADDL; for example 4910 maps to physical byte 9220.
; Save-menu request 7 has a separate transfer path. Size: 2 bytes.
RAM_MENU_TILE_UPLOAD_VRAM_WORD_ADDRESS = $7E1D06
; Menu and dialogue tile graphics - Pending menu/dialogue tile transfer length measured in bytes.
; Normal NMI writes it to DAS7; the recorded lengths are 32,272 and 896. Publishing this word alone
; does not enable the gated NMI service. Size: 2 bytes.
RAM_MENU_TILE_UPLOAD_BYTE_COUNT = $7E1D08

; System - Command, sequence ID, parameter 2, parameter 3 Size: 512 bytes. boot-screen.
RAM_AUDIO_REQUEST = $7E1E00

; Menu - Money conversion overlay: 24-bit binary input, then seven most-significant-first decimal
; digits. Size: 7 bytes. C754DB shifts only A136..A138 for 24 iterations and overwrites A136..A13C
; with digits 0-9. Callers copy four input bytes, but the fourth is not part of the converted money
; value. Used by both live-money and stored-file rendering.
RAM_MENU_MONEY_DIGITS_WORK = $7EA136
; Menu - Four little-endian packed-BCD work bytes for 24-bit money conversion. Size: 4 bytes. C754DB
; clears all four, doubles them in decimal mode while shifting 24 input bits, then unpacks seven
; display digits to A136..A13C. The game's 9,999,999 cap keeps the highest byte a single digit.
RAM_MENU_MONEY_BCD_WORK = $7EA146
; Menu - Shared menu/text tilemap row. Name entry uses row 3 with a 64-byte row stride; other
; rendering routines reuse this coordinate. menu.act2 session 2c229c33fde7582fcb35ea85f1f1cb01.
RAM_MENU_NAME_ROW = $7EA156
; Menu - Shared menu/text horizontal tilemap byte offset. Name entry starts at $0012 and advances or
; retreats two bytes per letter; its high byte is zero here. Other text rendering also reuses this
; coordinate. Size: 2 bytes. menu.act2 session 2c229c33fde7582fcb35ea85f1f1cb01.
RAM_MENU_NAME_BYTE_OFFSET = $7EA157
; Menu - Menu cursor horizontal position in pixels during naming. Portrait setup temporarily uses
; tile coordinates, so the unit depends on the active routine. menu.act2 session
; 2c229c33fde7582fcb35ea85f1f1cb01.
RAM_MENU_CURSOR_X = $7EA159
; Menu - Menu cursor vertical position in pixels during naming; observed $60. Portrait setup
; temporarily uses tile coordinates. menu.act2 session 2c229c33fde7582fcb35ea85f1f1cb01.
RAM_MENU_CURSOR_Y = $7EA15A
; Menu - Shared menu item/row index. Save-file rendering walks slots 0-3 here; confirmation copies
; the selected slot into it. $C75979 initializes the save-file row loop; SaveMenu_RenderFileRow
; ($C75D68) indexes the four destination words with this byte. $C75D00 derives the SRAM slot offset
; from it. NameEntry_Initialize clears it, and bank C0 ring-menu selection code also reads and
; writes it. It is separate from RAM_SAVE_SELECTED_SLOT and is not permanently a save-file index.
; Word reads mask with $00FF; the adjacent byte is not part of this index. corroborated by the menu
; capture and generated bank C0/C7 consumers.
RAM_MENU_ITEM_INDEX = $7EA162

; Menu scratch - Shared menu scratch word for counts and offsets, with routine-local byte uses; not
; a persistent checksum field. Size: 2 bytes. Save_ComputePayloadChecksum ($C75CDC) initializes the
; word to $02B8 and decrements it once per payload byte, ending at 0. $C7530C and the
; saved-character preview helpers preserve a SRAM slot offset here while calculating a character
; address. Rendering loops reuse its low byte as a tile/text counter. NameEntry_CheckOtherPartyNames
; ($C75162) clears and sets the low byte as a name-difference flag. Consumers must establish the
; active routine and accumulator width before interpreting the value. Kingdom inn preview
; additionally stages the selected SRAM record offset at C7539A/C75B2B/C75B4E/C75B6D before adding
; name or saved-stat offsets.
RAM_MENU_COUNT_OR_OFFSET = $7EA171
; Menu scratch - Shared menu scratch word for arithmetic, coordinates and accumulated values; its
; interpretation changes between routines. Size: 2 bytes. Save_ComputePayloadChecksum ($C75CDC)
; clears the word, adds the 696 payload bytes modulo $10000 and returns the sum here, preserving X.
; The captured saved record sums to $64D6. Name-entry cursor movement uses the two bytes as
; temporary coordinates; name comparisons and saved-character previews reuse the word for multiplied
; offsets. Text/tile rendering also uses this storage for counters and intermediate arithmetic.
; $7EA174 is the high byte, not a separately owned variable. C753A5 temporarily holds
; 4*preview-party-index while deriving the 12-byte stored name stride; later routines reuse this
; word, including the checksum accumulator.
RAM_MENU_VALUE_WORK = $7EA173
; Menu scratch - Shared byte-sized menu loop/counter work, including the pending save sequence
; number during counter assignment. Save_AssignNextCounter ($C75618) obtains a valid record's latest
; counter (or 0 when none is valid), increments it with a 100-to-0 wrap, and uses this byte to
; update the selected record and other valid slots. Save_PackStoryNibbles ($C756F6) uses it as a
; 128-pair countdown. Record-validation passes use a four-slot countdown; name comparison uses it as
; a party-member index. Bank C0 rendering loops also reuse it. Word reads in the name comparator
; mask off the adjacent byte; $7EA176 is independent storage. Also controls decimal conversion and
; 12-byte stored-name loops. It has no permanent inn- or save-only value.
RAM_MENU_BYTE_COUNTER = $7EA175
; Menu scratch - Shared byte-sized outer rendering-loop counter, independent of the counter at
; $7EA175. Bank C0 tile-copy/fill loops decrement it around an inner loop that uses $7EA171,
; including $C01F97 and $C02169. $C0272B copies the high byte of the temporary dimensions at
; $7EA173/$7EA174 here, then the row loop decrements it. Units and initial count depend on the
; caller. get-spear follow-up: static review of regenerated bank-000.asm; no single permanent save
; meaning is assigned.
RAM_MENU_OUTER_COUNTER = $7EA176

; Save menu - Saved-character preview index, 0-2 in the confirmation preview's three-member loop;
; shared menu work storage. SaveMenu_BuildConfirmation initializes this byte to 0 and advances it
; until 3. $C7530C multiplies it by 6 to select a saved actor header at record offset $283. The
; file-list preview path initializes it to 0; saved-character data helpers at
; $C75B25/$C75B48/$C75B67 also consume it. Their word reads mask with $00FF, so $7EA178 remains
; independent. only the documented preview lifetime is established.
RAM_SAVE_PREVIEW_PARTY_INDEX = $7EA177
; Save menu - Temporary backup of the selected save slot while counter helpers reuse
; RAM_SAVE_SELECTED_SLOT as a scan index. Save_AssignNextCounter ($C75618) saves
; RAM_SAVE_SELECTED_SLOT here before finding/incrementing the latest counter, restores it before
; writing the selected record, then restores it again after updating the other slots. Valid slot
; values are 0-3 during this routine. This is scratch for that call, not an additional persistent
; selection or part of the saved record. get-spear.act2 session 06ac7ee03e72c3beff5e31f02322c1ed
; Kingdom inn saves/restores slot 0 through the existing selection backup; this is separate from the
; selected record data offset.
RAM_SAVE_SELECTED_SLOT_BACKUP = $7EA178

; Menu - Byte offset into three parallel four-word save-preview tables. Size: 2 bytes. C7542D/C75430
; clear both bytes; C75433 loads the word as X. Low-byte increments step through 0,2,4,6 and stop at
; 8. Selects handler, VRAM word destination and transfer byte count.
RAM_SAVE_PREVIEW_SECTION_OFFSET = $7EA17A

; Menu and dialogue tile graphics - Byte offset into D2D480 backdrop patterns, loaded again for each
; 16-byte mask run. Selector arithmetic multiplies the selected A24F byte by 128; all 31 recorded
; outlined lines use 0200. Size: 2 bytes.
RAM_DIALOGUE_BACKDROP_PATTERN_BYTE_OFFSET = $7EA182
; Menu and dialogue tile graphics - 16-bit source address in WRAM bank 7E for glyph-pair staging.
; Initialized to 9000 and incremented by 32 bytes for each pair; the workspace's producer/format
; changes during the text lifecycle. Size: 2 bytes.
RAM_DIALOGUE_GLYPH_SOURCE_ADDRESS = $7EA189

; Menu - Naming-phase scratch word for the upper glyph tile. Text preparation reuses this storage as
; a counter; this is not a permanent glyph buffer. Size: 2 bytes. menu.act2 session
; 2c229c33fde7582fcb35ea85f1f1cb01.
RAM_MENU_NAME_TOP_GLYPH = $7EA1A0
; Menu - Naming-phase scratch word for the lower glyph tile, paired with MENU_NAME_TOP_GLYPH. Size:
; 2 bytes. menu.act2 session 2c229c33fde7582fcb35ea85f1f1cb01.
RAM_MENU_NAME_BOTTOM_GLYPH = $7EA1A2
; Menu - Name editor length in the low byte, range 0-6. Commit clears the high byte, temporarily
; decrements the word as a conversion counter, then restores the low-byte length. Size: 2 bytes.
; menu.act2 session 2c229c33fde7582fcb35ea85f1f1cb01.
RAM_MENU_NAME_LENGTH = $7EA1CC
; Menu - Shared menu construction counter; after selectable rows are built, bounds file-selection
; wrap. File menu builds two choices and Continue builds four file rows. C024B3 uses the low-byte
; index while constructing row descriptors and C024C8 increments it; C02D18 compares the incremented
; selection with this byte. Other text/menu builders reuse it.
RAM_MENU_SELECTION_COUNT = $7EA200
; Menu - Input poll and direction-repeat counter: poll when increment reaches 4; idle returns it to
; 3. Direction movement writes $F2 to introduce a repeat delay. menu.act2 session
; 2c229c33fde7582fcb35ea85f1f1cb01.
RAM_MENU_INPUT_POLL_COUNTER = $7EA201
; Menu - Active menu mode: 0 New Game/Continue choice, 1 save-file selection, 2 Continue/load-file
; selection, 3 name entry, 10 save confirmation. Mode 6 is also used temporarily by a helper; other
; meanings remain unassigned. menu.act2 session 2c229c33fde7582fcb35ea85f1f1cb01 ACT2 session
; 06ac7ee03e72c3beff5e31f02322c1ed. Menu request 7 translates through C02A60 to active mode 1;
; selecting a save file changes it to $0A. reset-continue-menu: mode transitions 0 -> 2 -> 0 -> 2 ->
; exit, with primary slot 0 loaded.
RAM_MENU_MODE = $7EA202
; Menu - Three previous raw controller words, copied from RAM_BUTTONS_HELD after menu dispatch. The
; selected word supports edge detection and direction repeat. Size: 6 bytes. menu.act2 session
; 2c229c33fde7582fcb35ea85f1f1cb01.
RAM_MENU_PREVIOUS_BUTTONS = $7EA203
; Menu - Button scan index 0-11: A, X, L, R, B, Y, Select, Start, Up, Down, Left, Right. Handler
; byte offset is 2 * (ordinal * 11 + menu mode). menu.act2 session 2c229c33fde7582fcb35ea85f1f1cb01.
RAM_MENU_BUTTON_ORDINAL = $7EA209
; Menu - Menu work flags: $01 transition, $02 tilemap refresh, $04 cursor/OAM refresh. Bit $80
; participates in the transient blanked-update path; its full lifetime is not yet assigned.
; menu.act2 session 2c229c33fde7582fcb35ea85f1f1cb01.
RAM_MENU_UPDATE_FLAGS = $7EA20A
; Menu - Bank-C7 near pointer to the active six-byte menu descriptor; $780A for New Game/Continue,
; $7816 for loading, and $781C for naming. Size: 2 bytes. menu.act2 session
; 2c229c33fde7582fcb35ea85f1f1cb01 reset-continue-menu: mode transitions 0 -> 2 -> 0 -> 2 -> exit,
; with primary slot 0 loaded.
RAM_MENU_DESCRIPTOR_OFFSET = $7EA20D
; Menu - Index into the 24-bit help-text pointer table; observed IDs 0 and 3. Pointer-byte
; displacement is three times this value. menu.act2 session 2c229c33fde7582fcb35ea85f1f1cb01.
RAM_MENU_HELP_TEXT_ID = $7EA20F
; Menu - Requested menu transition: $00 returns to the file menu, $02 enters Continue/load
; selection, $03 enters naming, $0A enters save confirmation, and $FF requests exit when transition
; processing runs. menu.act2 session 2c229c33fde7582fcb35ea85f1f1cb01 ACT2 session
; 06ac7ee03e72c3beff5e31f02322c1ed. C02E65 requests mode $0A; confirmation C02E7D exits after
; writing SRAM. reset-continue-menu: mode transitions 0 -> 2 -> 0 -> 2 -> exit, with primary slot 0
; loaded.
RAM_MENU_NEXT_MODE = $7EA210
; Menu - Shared file-menu selection: mode 0 uses 0 for New Game and 1 for Continue; save/load lists
; use slots 0-3. Counter helpers temporarily reuse it as a scan index and restore the selected file
; afterward. ACT2 session 06ac7ee03e72c3beff5e31f02322c1ed reset-continue-menu: mode transitions 0
; -> 2 -> 0 -> 2 -> exit, with primary slot 0 loaded.
RAM_SAVE_SELECTED_SLOT = $7EA211
; Menu - Shared menu operation flags. Bit $04 marks a selected file with both SRAM copies invalid;
; load aborts while it is set, and the confirmation handler clears it afterward. Other bits belong
; to shared drawing/menu work. C75874 sets $04, C75584/C75589 gates restoration, C02EC5 checks
; failure and C02EDC clears it. The observed successful load has flags $01. Do not treat this byte
; as the per-copy validity mask at A215.
RAM_MENU_OPERATION_FLAGS = $7EA212
; Menu - Save validation result: two bits per file, primary then mirror; a set bit marks an invalid
; copy. All eight bits are set for the empty files in get-spear.act2. ACT2 session
; 06ac7ee03e72c3beff5e31f02322c1ed reset-continue-menu: completed validation returns $FC (both
; copies of slot 0 valid; slots 1-3 invalid). Intermediate $FD rotations are not the completed
; result.
RAM_SAVE_COPY_INVALID_FLAGS = $7EA215
; Menu - Save-copy marker flags and shifted working copy used during validation, file rendering and
; slot selection; not an immutable second validation result. ACT2 session
; 06ac7ee03e72c3beff5e31f02322c1ed.
RAM_SAVE_COPY_FLAGS_WORK = $7EA216
; Menu - Shared menu entry argument: incoming X is preserved on the stack, restored into Y and
; stored here. Naming interprets it as a zero-based party index. Size: 2 bytes. menu.act2 session
; 2c229c33fde7582fcb35ea85f1f1cb01 C01DCE stores Y after restoring the entry's saved X. Inn save
; entry records $003E and confirmation records $0004; these are not party indices. The earlier
; naming capture used 0, and naming-specific consumers apply 12-byte name and $0200-byte actor
; strides. At C01DCE the shared entry restores its saved incoming X into Y, then stores this word.
; Name-girl enters with X=1, preserves 1 here, and uses it for name offset $0C and actor
; displacement $0200; 'argument Y' describes the store register, not the public entry register.
RAM_MENU_ENTRY_ARGUMENT_Y = $7EA22B
; Menu - Thirteen-byte cleared scratch area for right-aligned numeric menu glyphs. Size: 13 bytes.
; C75D17 converts unsigned Y by division by 10, storing up to five digits at offsets 6..10
; (A235..A239), with glyph $B5 for zero. A238/A239 feed the two-digit formatter; zero bytes are
; unused padding. The clear loop ends at A23B.
RAM_MENU_DECIMAL_GLYPHS = $7EA22F

; Save menu - Stored payload checksum cached from the selected save after restore; word-sized,
; distinct from checksum accumulation scratch A173. Lifetime outside this load/menu path is not
; established. Size: 2 bytes. C7593E reads selected record+$01 and C75942 writes A23C. Slot 0
; restores $66B2 at instruction 8789243.
RAM_LOADED_SAVE_CHECKSUM = $7EA23C

; Menu - Map exit ID supplied to SaveMenu_Run and serialized at save-record offset $2AA. Size: 2
; bytes. ACT2 session 06ac7ee03e72c3beff5e31f02322c1ed Also initialized to $0075 by
; NewGame_InitializePartyState and consumed by NewGame_EnterFileMenu when entering gameplay; its
; exit-ID meaning is shared across those menu paths. Inn passes $006D; Luka previously passed $0097.
; New-game initialization uses $0075. The saved inn record contains $006D, so this value is not a
; fixed Water Palace return.
RAM_SAVE_RETURN_EXIT_ID = $7EA25A

; System - Effect/output palette selected for CGRAM DMA while $002A is nonzero. Initialized from the
; full base palette before partial updates begin. Size: 512 bytes. Research from Luka first seed.
RAM_TINTED_PALETTE = $7EBE00

RAM_ROOM_NPC_SLOT1_STATE = $7EC800 ; Room NPC - $00 absent, $01 not loaded, $81 loaded.
; Room NPC - Bank-$7E address of the loaded character slot. Size: 2 bytes.
RAM_ROOM_NPC_SLOT1_LOADED_CHARACTER = $7EC802
RAM_ROOM_NPC_SLOT1_FLAGS = $7EC807 ; Room NPC - $40 always loaded; $80 stationary.
RAM_ROOM_NPC_SLOT1_STORY_VARIABLE = $7EC808 ; Room NPC - Story variable.
; Room NPC - Low nibble inclusive maximum; high nibble inclusive minimum.
RAM_ROOM_NPC_SLOT1_STORY_RANGE = $7EC809
RAM_ROOM_NPC_SLOT1_X_TILE = $7EC80A ; Room NPC - X tile.
RAM_ROOM_NPC_SLOT1_Y_TILE = $7EC80B ; Room NPC - Y tile.
RAM_ROOM_NPC_SLOT1_DIRECTION = $7EC80C ; Room NPC - Direction.
RAM_ROOM_NPC_SLOT1_TYPE = $7EC80D ; Room NPC - Type.
; Room NPC - Packed trigger/script data; internal bit allocation remains unresolved. Size: 2 bytes.
RAM_ROOM_NPC_SLOT1_TRIGGER_AND_SCRIPT = $7EC80E

; Party - Three 12-byte player-name slots (boy, girl, sprite); total $24 bytes. Size: 36 bytes.
; menu.act2: NameEntry_CommitName and NameEntry_CheckOtherPartyNames confirm three 12-byte slots.
; The editor permits six letters; accepted DE is $9E,$9F followed by ten zero bytes. Other two slots
; remain $FF in this capture. name-girl writes LYDIA to the girl slot at $7ECC0C: A6 B3 9E A3 9B,
; then seven zero bytes. Twelve explicit clears precede five conversions; no boy/sprite name write
; occurs. The editor sequence is L,Y,D,I,I,backspace,A,Start.
RAM_CHARACTER_NAMES = $7ECC00
; Party - Hats Size: 12 bytes. Equipped character: $40 boy, $80 girl, $C0 sprite. Direct edits can
; unequip or remove the item. Armor inventory encodes a global six-bit armor ID plus owner bits. $FF
; means empty; do not treat the low six bits as a class-local price-table index.
RAM_INVENTORY_HEAD_ARMOR = $7ECC24
; Party - Vests Size: 12 bytes. Equipped character: $40 boy, $80 girl, $C0 sprite. Direct edits can
; unequip or remove the item. Armor inventory encodes a global six-bit armor ID plus owner bits. $FF
; means empty; body price-table indices subtract $15 from the global armor ID.
RAM_INVENTORY_BODY_ARMOR = $7ECC30
; Party - Bracelets Size: 12 bytes. Equipped character: $40 boy, $80 girl, $C0 sprite. Direct edits
; can unequip or remove the item. Captured wristband purchase changes $FF to $3E; equip changes $3E
; to $7E ($40 boy owner). Global armor ID remains $3E; class-local arm price index is $14 after
; subtracting $2A.
RAM_INVENTORY_ARM_ARMOR = $7ECC3C
; Party - Twelve packed item slots; FF is empty, bits 0..4 are the item type and bits 5..7 encode
; quantity. Size: 12 bytes. get-rope: C06531 reads 40/64/FF; C06589 stores 26 at CC4A at instruction
; 5036014 (type 6, quantity 1). Later D0D9C4 reads the same byte; type >=6 bypasses the
; quantity-description path.
RAM_INVENTORY_ITEMS = $7ECC48
; Party - Eight weapon rank/owner bytes; index 3 is the spear. Low bits select rank, upper two bits
; identify the equipped character. Size: 8 bytes. Ranks are 0 through 8; 63 means not acquired.
; Equipped character: $40 boy, $80 girl, $C0 sprite. Direct edits can reset a rank or unequip a
; weapon. ACT2 session 06ac7ee03e72c3beff5e31f02322c1ed. Item $9B reaches index 3 ($7ECC57); C0656D
; reads $FF and C06589 writes rank 0 with no owner bits. Do not create an overlapping spear
; variable.
RAM_WEAPON_RANKS_AND_OWNERS = $7ECC54
; Party - Money Size: 3 bytes. Documented range is 0 through 9,999,999. buy-stuff.act2 pays 45 GP:
; low word $00ED (237) becomes $00C0 (192) at C07D1E. High byte was read as zero; this purchase does
; not exercise high-byte borrow. Enemy chest: 808 + 28 = 836; low word 0344 and high byte 00 are
; written at instructions 503555/503558. Consecutive binary ADC states prove the prior money
; operands (808 and 0); these are arithmetic deductions, not explicit loads. No carry or saturation
; occurs.
RAM_PARTY_MONEY = $7ECC6A
RAM_SAVED_BUTTON_CONFIGURATION = $7ECC6D ; Party - Button configuration x 3 Size: 6 bytes.
RAM_ACTION_GRID_QUADRANTS = $7ECC73 ; Party - Action grid quadrant x 3 Size: 3 bytes.
; Party - Byte bonus added to the boy attack_level during physical-attack work. Recomputed only for
; boy stats: weapon 1 and both Mana Magic timers must be active; otherwise zero.
RAM_MANA_SWORD_POWER = $7ECC76
RAM_MANA_SWORD_PREVIOUS_WEAPON = $7ECC77 ; Party - Man's old weapon when using Mana sword.
RAM_GIRL_MANA_MAGIC_TIMER = $7ECC78 ; Party - Woman's mana magic timer.
RAM_SPRITE_MANA_MAGIC_TIMER = $7ECC79 ; Party - Sprite's mana magic timer.
RAM_ACTION_GRID_CONFIGURATION = $7ECC7A ; Party - Action grid configuration x 3 Size: 3 bytes.
RAM_AUTO_CHARGE_CONFIGURATION = $7ECC7D ; Party - Auto charge configuration x 3 Size: 3 bytes.

; Story - Sword progression byte. In the first sword scene, command 29 index 0 first enables ED bit
; 7 while preserving zero; its second invocation increments this byte to 1 and runs the extraction
; light/particle effect. Later nonzero values use ordinary low-nibble progression. Event values are
; source-reported hexadecimal states; they are not all independent bit masks. Earlier note predates
; this capture's runtime verification.
RAM_MANA_SWORD_STORY_STAGE = $7ECF00
; Story - Script-controlled collision/shadow state: source notes assign $01 pass-through, $02 party
; shadows off, $04 talker shadow off. The Mana Tree scene temporarily uses bit zero while the
; overlook is active and clears it after loading the landing room. Inn scripts set 1 before bed
; entry, combine it with 2 as state 3 during sleep, and restore 0 after waking. Trace proves this
; sequence; exact visible effects retain their source-reported interpretation.
RAM_EVENT_COLLISION_AND_SHADOW_FLAGS = $7ECF01
; Story - Persistent world geography phase. Zero is the original world, one the revived Mana
; Fortress, and two the surfaced Lost Continent. Later world initialization places this two-bit
; state in travel flags 6..7.
RAM_WORLD_GEOGRAPHY_PHASE = $7ECF02
; Story - On jump tile Event values are source-reported hexadecimal states; they are not all
; independent bit masks. No runtime verification of story progression. Whip crossing observes
; 0->1->0; identical boundary values do not imply inactivity.
RAM_JUMP_TILE_INTERACTION_STATE = $7ECF03
; Story - Gaia's Navel and Elinee route stage. Event $01C6 writes 1 when the Girl separates. Event
; $01E5 advances it when she rejoins. Event $01FD writes 3 after the blacksmith route dialogue.
; Events $01BD and $01DA test the whole byte. The native commands here update the low nibble while
; preserving the existing high nibble.
RAM_GIRL_GAIAS_NAVEL_ROUTE_STAGE = $7ECF04
; Story - Dwarf Village event stage. The Elder's welcome, Event $01C9, writes low nibble 1. The
; Sprite slideshow refund sequence writes 0 before advancing its separate payment and refund stage.
; The native commands here update the low nibble while preserving the existing high nibble.
RAM_DWARF_VILLAGE_EVENT_STAGE = $7ECF05
; Story - Potos chest/farewell progression. Event 0680 sets 0->1 after the 50 GP chest reward; Elder
; farewell event 04E7 increments 1->2. At 2, event 0114 repeats only the apology and skips the
; childhood farewell. Event values are source-reported hexadecimal states; they are not all
; independent bit masks. No runtime verification of story progression.
RAM_POTOS_FAREWELL_STAGE = $7ECF09
; Story - Shared event phase byte reused by unrelated scripts. The first sword apparition and goblin
; rescue use temporary stages. Luka clears the low nibble at choice entry, advances it 0->1->2 on
; the refusal loop and clears it again at the Water Seed ceremony. Her loop predicates compare the
; entire byte. Research from Luka first seed Reference also associates this byte with the bridge
; ghost and Luka dialogue; these remain context-dependent uses. Keep its general identity: the Luka
; conversation also uses this byte. Observed values do not establish a global goblin-only variable.
; Part 1 sequence 1545825; part 2 sequences 14077625 and 25547189. Observed in both rescue ACT2
; captures.
RAM_SHARED_EVENT_PHASE = $7ECF0A
; Story - Opening boss phase: event 010C writes 1 as Mantis Ant combat begins; after victory and
; rescue, death event 0112 writes 2. Other source-reported values remain outside this route. Event
; values are source-reported hexadecimal states; they are not all independent bit masks. No runtime
; verification of story progression.
RAM_MANTIS_ANT_STORY_STAGE = $7ECF0B
; Story - Opening clone eligibility stage: room 0100 entity 8A requires the whole byte to equal
; zero. Event 0106 changes 0 to 1 after the first boy dialogue, making that clone ineligible on the
; next room-actor refresh. Earlier source wording "Man present" is not a verified general contract.
; Event values are source-reported hexadecimal states; they are not all independent bit masks. The
; full intro verifies the opening 0-to-1 transition; later progression remains source-reported.
RAM_OPENING_BOY_CLONE_STAGE = $7ECF0C
; Story - Early story stage used to select the Girl's availability. Pandora house and ruins
; conversations test the whole byte for 1. Event $01C6 clears the low nibble when the Girl
; separates. Event $01E5 advances it when she rejoins. The native commands here update the low
; nibble while preserving the existing high nibble.
RAM_GIRL_AVAILABILITY_STAGE = $7ECF0D
; Story - Sprite story state: observed 1 during recruitment, before the separate actor activation.
; State 8=imprisoned is source-reported; this byte is not the actor-presence field. Event values are
; source-reported hexadecimal states; they are not all independent bit masks. Earlier source-only
; note; the observed state is now documented below.
RAM_SPRITE_RECRUITMENT_STORY_STATE = $7ECF0E
; Story - Shared event-operation result byte with operation-specific zero and failure codes. Shared
; event/item-operation result: Shop_AddPurchasedItem reads it after inventory insertion and clears
; it before returning. Captured success is zero; retain the existing broader event identity. Inn
; dispatcher clears this before payment. Script money subtraction sets 1 on a 24-bit underflow and
; leaves party money unchanged (source-derived). Captured successful 10-GP debit leaves it 0 and
; selects script 0485. Inventory award writes 0 after a commit or an invalid ID with no inventory
; store, 1 for the first-eleven equipment scan failure and 2 for item capacity. A zero result alone
; does not prove an item was added.
RAM_EVENT_OPERATION_RESULT = $7ECF0F
; Story - Opening village progression: 1 before the first Rabite, 3 on arrival, 5 at confrontation,
; 6 when the hole appears, 7 after Mantis Ant, 9 after Jema departs, A on banishment, B after
; accepting the exit guard's escort. The guard then repeats the banishment line and blocks return
; even after a room change. Event values are source-reported hexadecimal states; they are not all
; independent bit masks. Earlier note predates this capture's runtime verification.
RAM_POTOS_STORY_STAGE = $7ECF10
; Story - Water Palace storyline stage shared by Jema, Luka and room actor gates. The original Water
; Seed capture writes 03, 04, 07, 08, 09 and 0A before the ceremony. Event $0204 advances 0A->0B
; before reloading the room pieces and jumping to Luka's recovery selector. The later stolen-Seed
; warning admits whole-byte 0D and the recovery aftermath reaches 0E.
RAM_WATER_PALACE_STORY_STAGE = $7ECF11
; Story - Pandora/Phanna progression byte. Reference-reported hexadecimal states: 1=Talked to Luka;
; 3=Talked to Elman; 4=Woman going to find Dyluck; 5=Dad asked the king; 6=Tiger defeated; 7=Phanna
; at ruins; 8=Phanna inside ruins; 9=Ruins clear; A=Pandora guards moved. Runtime observations: 5:
; Recruitment command 30 12 05 at C90FB4 sets the low nibble to 5; this does not prove the reference
; cause. 6: Before the Pandora encounter; whole-byte bounds admit Phanna in town only at 6. 7: After
; Phanna disappears outside; room 00A0 admits her only at whole-byte state 7. 8: After Phanna leaves
; the ruins entrance hall. States are values, not independent bit masks. Event updates affect the
; low nibble; entity bounds compare the whole byte. Runtime verified: Jema event 0173 commits state
; 9 during the post-battle conversation, after the earlier boss victory and Thanatos departure.
; Runtime verified: Pandora King's treasury conversation assigns state 0A, replacing 9 before entry
; to the treasury. Progression states are byte values rather than independent bit masks.
; Runtime-verified states and later reference-reported states are distinguished in the description.
; Runtime verified by name-girl: command 30 12 05 at C90FB4 sets low nibble 5 after joining.
RAM_PANDORA_PHANNA_STORY_STAGE = $7ECF12
; Story - 1=Marriage being arranged, 2=Met woman, 3=Woman hates dad, 5=Jema at ruins, 6=King has
; headache, 7=Jema at underground palace Runtime verified: event 0173 sets state 7 while Jema is
; still in the ruins chamber; this records his next progression destination rather than an observed
; visit to the Underground Palace. Event values are source-reported hexadecimal states; they are not
; all independent bit masks. States outside the name-girl observations remain source-reported.
; Runtime verified by name-girl: low nibble becomes 2 at instruction 657635, then 3 at 15385535
; through shared helper 003F. Other listed states remain source-reported.
RAM_PANDORA_DIALOGUE_STAGE = $7ECF13
; Story - Dwarf Village progression: observed 1=Watts greeted, 2=first sword forged, 3=Tropicallo
; entered, 4=post-battle reward, 6=Sprite recruitment sequence, 7=axe purchased and Watts shortcut
; opened. These captures explicitly prove 2->3->4. The former source note assigned defeat to 5; 4
; already selects Sprite/Elder arena records. No Sprite recruitment occurs.
RAM_DWARF_VILLAGE_STORY_STAGE = $7ECF14
; Story - Sprite-show progression: source states 1=Rabite on stage, 2=Sprite on stage, 3=paid,
; 4=show ended; observed 4->5 refund and later 6 during recruitment, before actor activation. Also
; advances to 7 during Jema's Pandora ruins aftermath event 0173; this byte is shared story
; progression beyond the sprite show. Captured 4 to 5 marks refund; Sprite party presence stays
; zero. State 6 was unobserved in that earlier capture. Sideshow writes 1,2,3,4; no 5/6 or
; refund/recruitment. Values are states, not independent bits.
RAM_SPRITE_SHOW_STORY_STAGE = $7ECF15
; Story - Girl recruitment stage. Event $01DA advances the low nibble before calling the Girl's
; naming event $0040. Event $01C6 clears it on separation. Event $01E5 advances it before
; reactivating the Girl. The native commands here update the low nibble while preserving the
; existing high nibble.
RAM_GIRL_RECRUITMENT_STAGE = $7ECF16
; Story - Captured whole-byte/nibble-compatible progression: 0 entrance gate closed, 1 gate opened,
; 2 soldier conversation completed, 3 Elinee first audience, 4 Dyluck dispatch choreography, 5
; Spikey Tiger summoned. The summoning toggles 3/4 during choreography. Victory proves 5->6; Elinee
; transformation pulses 6/7 three times, then retains 7. Teleport acceptance proves 7->8. Whole-byte
; map/entity conditions and low-nibble event updates remain distinct.
RAM_ELINEE_CASTLE_PROGRESS = $7ECF17
; Story - Underground Palace progression: 1 before lava removal; 2 cleared passage; 3 Gnome
; confrontation; 4 Gnome retreat; 5 Fire Gigas battle; 6 victory; 7 Gnome magic granted, followed by
; Earth Seed activation; 8 sprite memory restored. Map conditions compare the whole byte; event
; increments modify its low nibble. Event values are source-reported hexadecimal states; they are
; not all independent bit masks. Earlier source-only note; the observed state is now documented
; below.
RAM_UNDERGROUND_PALACE_PROGRESS = $7ECF18
; Story - Pandora ruins progression byte. Reference-reported hexadecimal states: 1=Phanna in ruins;
; 2=Man said watch out; 3=Phanna appeared; 4=Dyluck appeared; 5=Hole appeared; 6=Defeated evil wall;
; 7=Dyluck and Phanna gone; 8=Talked to Jema. Runtime observations: 1: Low nibble 0->1 follows the
; entrance-hall scene. 2: Low nibble 1->2 follows Watch out in room 00A1; residents bounded by
; whole-byte 0..1 stop qualifying. Dungeon enemies remain eligible through 6. States are values, not
; independent bit masks. Event updates affect the low nibble; entity bounds compare the whole byte.
; Runtime verified in the boss sequence: 2->3 Phanna appears, 3->4 Dyluck appears, 4->5 floor
; collapse, 5->6 victory, 6->7 the two depart, 7->8 Jema conversation. The platform's layer-2 piece
; is absent only at state 5. Progression states are byte values rather than independent bit masks.
; Runtime-verified states and later reference-reported states are distinguished in the description.
RAM_PANDORA_RUINS_STORY_STAGE = $7ECF1A
; Story - Stolen Water Seed recovery stage. Luka's initial ceremony and spear award take the
; ordinary path with whole-byte 00. Values 01-03 select her stolen-Seed reply. Jema sets 01 after
; the ruins, then the Scorpion introduction, robot malfunction, battle return and recovered-Seed
; presentation advance the low nibble to 02, 03, 04 and 05.
RAM_WATER_SEED_RECOVERY_STAGE = $7ECF1B
; Story - Room 0138 left switch progression: 0 untouched, 1 pressed, 2 paired completion. Whole-byte
; values 0..1 retain the closed northern passage; state 2 removes it. Event 022B increments both
; switch bytes after the paired test.
RAM_UNDERGROUND_PALACE_LEFT_SWITCH_STATE = $7ECF1C
; Story - Room 0138 right switch progression: 0 untouched, 1 pressed, 2 paired completion. Its
; pressed overlay is selected at tile (38,40). Event 022B advances it with the left switch byte.
RAM_UNDERGROUND_PALACE_RIGHT_SWITCH_STATE = $7ECF1D
; Story - Shared early story milestone. The captured Dwarf Village return writes 1 after the Water
; Seed recovery presentation. Event $020C sets 5 in the Evil Wall aftermath. Water Palace actor
; conditions read the whole byte for later milestones. The native commands here update the low
; nibble while preserving the existing high nibble.
RAM_EARLY_STORY_MILESTONE = $7ECF1E
; Story - Upper Lands/Moogle route stage: 1 landed, 2 crying-Moogle conversation, 3 Pebbler rescue,
; 4 after the Sylphid crystal-orb route opens. Whole-byte event guards remain distinct from
; nibble-preserving assignments.
RAM_UPPER_LANDS_MOOGLE_STATE = $7ECF20
; Story - Upper Lands/Sprite route stage: 1 remembered route, 2 seasonal passage open, 3 Spring Beak
; defeated, 4 Sylphid summoned, 5 Sylphid magic received. Source-reported later stage 0D belongs to
; the Empire progression. Conditions read the whole byte.
RAM_UPPER_LANDS_SPRITE_ROUTE_STATE = $7ECF21
; Story - 1=Sprite is back, 2=Defeated boss Observed whole-byte states: 1 at Sprite Village return
; and 2 after Spring Beak.
RAM_SPRITE_VILLAGE_BOSS_STATE = $7ECF22
; Story - Whole-byte Matango route stage; range guards use inclusive bounds. The first Truffle
; audience assigns 3 from 0. Later observed stages: 4 after the earth-orb route opens, 5 after the
; Great Viper return, 6 on reaching the dragon chamber, 7 during the rescue conversation, 8 after
; Truffle takes Flammie. Later A/F values remain source-reported.
RAM_MATANGO_ROUTE_STAGE = $7ECF24
; Story - Tonpole arena completion counter. Setup assigns low nibble 0; each completion increments
; it with saturation at 15 and preserves the high nibble. The whole-byte [0,2] guard ends the first
; two completion events; value 3 advances the route and requests the post-arena exit.
RAM_ICE_PALACE_TONPOLE_DEFEAT_COUNT = $7ECF25
; Story - Ice Country route stage: Rudolph conversation 1, Boreal Face completion 2, third Tonpole
; completion 3, Frost Gigas victory 4, Rudolph/Santa reunion 5, and completed Fire Seed conversation
; 6. Low-nibble writes preserve high bits; story conditions compare the whole byte. Source-reported
; later meanings: 4 Santa room, 5 Rudolph appeared, 6 fire seed received. The corresponding later
; scenes remain unverified.
RAM_ICE_COUNTRY_ROUTE_STAGE = $7ECF26
; Story - Heated-village progression: 0 initial, 1 stove instructions given, 2 opening choreography,
; 3 Salamando presentation, 4 powers received, 5 gang departure complete. Event increments preserve
; the high nibble; entity and event conditions compare the whole byte.
RAM_HEATED_VILLAGE_STAGE = $7ECF27
; Story - Whole-byte sandship route stage; guards use inclusive packed bounds. Observed assignments:
; 1 desert pickup; 2 Sergo introduction; 3 escape plan; 4 guard diversion; 5 sprite encounter; 6
; sprite reunion; 7 rats/food alarm; 8 Meria/Morie confrontation; 9 girl reunion; A Empire alarm; B
; deck confrontation; C after Mech Rider defeat; E rescue departure. D and later values remain
; unverified.
RAM_SANDSHIP_STAGE = $7ECF28
; Story - Low-nibble tail-exchange and water-restoration progression. Value one admits the Sea Hare
; tail exchange; King Amar's completion increments to two. Event updates preserve the high nibble,
; while room predicates compare the whole byte.
RAM_KAKKARA_WATER_STAGE = $7ECF29
; Story - Fire Palace mechanism progression. Orb/passage events advance stages 0 through 4; the
; final passage animation increments 4 through 10. Whole-byte room conditions remain separate from
; nibble-preserving event updates.
RAM_FIRE_PALACE_MECHANISM_STAGE = $7ECF2B
; Story - Fire Palace route stage: 0 before flame removal, 1 after the flame-orb event, 2 during the
; Minotaur encounter, and 3 after victory. Whole-byte room/entity guards are distinct from
; low-nibble event assignments.
RAM_FIRE_PALACE_ROUTE_STAGE = $7ECF2C
; Story - Northern ruins progression. Repeated mechanism events advance low-nibble stages 0 through
; 3; Doom's Wall victory advances to 4. Dyluck/Thanatos events advance through 5, 6 and 7, and
; Vampire victory to 8. Room predicates compare the entire byte; event updates preserve the high
; nibble.
RAM_NORTHTOWN_RUINS_STAGE = $7ECF2D
; Story - Girl-rescue story progress: 0 permits this rescue, and 1 records its completion after the
; farewell. Part 1 sequence 1545685 reads 0 in the trigger condition; part 2 sequence 25742500
; writes 1. Existing state 2 (met girl again) remains reference-only; this capture does not exercise
; it. Observed in both rescue ACT2 captures.
RAM_GIRL_RESCUE_COMPLETION = $7ECF2E
; Story - Number of times you watched the show Admission refund counter: 1 to 0 after a 50-GP
; credit. Script 01D1 tests 1..15 and loops; only one iteration is observed. The successful 50-GP
; admission is followed by an increment to 1 at instruction 10656139; no refund is implied.
RAM_SPRITE_SHOW_ADMISSION_COUNT = $7ECF2F
; Story - Southtown/Mara progression: 0 before the first encounter, 1 after its initial transition,
; and 2 after the password conversation. The sewer guard's eligibility branch requires whole-byte
; stage 2 or higher. The Gold City key lead requires exactly 2 and advances to 3. Mara's key
; conversation requires exactly 3 and advances to 4.
RAM_SOUTHTOWN_MARA_STAGE = $7ECF30
; Story - Sewer guard interaction stage. The first exchange advances the low nibble from 0 to 1 and
; refreshes room actors, switching the guard from the introduction event to the password-admission
; event.
RAM_SOUTHTOWN_SEWER_GUARD_STAGE = $7ECF31
; Story - Resistance progression. The first Krissie meeting advances 0 to 1; the ruins departure
; assigns 2 after Dyluck disappears; the return conversation assigns 3 while accepting the Emperor's
; truce. Event assignments preserve the high nibble; room NPC conditions compare the whole byte.
RAM_NORTHTOWN_RESISTANCE_STAGE = $7ECF32
; Story - Imperial Castle progression byte. Truce sets the low nibble to zero; Emperor audience and
; imprisonment advance it to one and two; the prison guard sets three and the boss-completion event
; increments to four. Room records select soldiers/audience at 0..3 and later enemies at 4..14.
; Shared initializer 0E selects the later enemy population; castle approach pieces use 2..14. Event
; writes preserve the high nibble, while room predicates compare the whole byte.
RAM_IMPERIAL_CASTLE_STAGE = $7ECF34
; Story - Low-nibble prison and rooftop-escape event phase. Zero/one gate prison activity; later
; phases two through eight order the Emperor, Geshtar and Truffle setpieces. Event updates preserve
; the high nibble; room conditions compare the whole byte.
RAM_IMPERIAL_CASTLE_EVENT_PHASE = $7ECF35
; Story - Desert and Sandship progression. Event $0289 advances 0 to 1 after the desert landing.
; Event $028A tests for 1 and advances to 2 when the party spots the Sandship. Both transitions are
; retained as original event fetches and physical WRAM writes. The native commands here update the
; low nibble while preserving the existing high nibble.
RAM_DESERT_AND_SANDSHIP_STORY_STAGE = $7ECF36
; Story - Gold Tower progression byte. Mara sets the low nibble to one for the key. The tower door
; checks whole-byte values zero and four. The Blue Spike death sequence advances the low nibble from
; one to four and the Gorgon Bull death sequence advances it from four to seven, with same-room
; reloads during the two sequences.
RAM_GOLD_TOWER_STAGE = $7ECF37
; Story - Ordered Dark Palace switch progression. Guards check the full byte and the switch
; increment preserves its high nibble. Rooms 0172 and 0176 select conditional pieces from this
; progression.
RAM_DARK_PALACE_SWITCH_STAGE = $7ECF38
; Story - Independent switch progression for room 0170. The switch changes the low nibble from 0 to
; 1 and requests a room refresh. Three conditional map-piece records admit whole-byte values 1
; through 15.
RAM_DARK_PALACE_ENTRY_SWITCH_STAGE = $7ECF39
; Story - Phanna recovery stage. Event $03CE tests the entire byte and skips the remaining recovery
; dialogue when the value is in 3 through 15. The legacy notes identify 2 as examined and 3 as
; cured.
RAM_PHANNA_RECOVERY_STAGE = $7ECF3A
; Story - Moon Palace route progress. Value 0 precedes the ferry trip, event 02C3 advances it to 1,
; and event 02C5 advances it to 2 before loading the palace approach. Byte-valued progress state.
; The observed writer sequence and event owners appear in the route capture.
RAM_MOON_PALACE_ROUTE_STAGE = $7ECF3B
; Story - Tasnica plot progress. The spy warning advances it to 1, the confrontation to 2,
; evacuation to 3, the spy defeat to 4, the Sword's Orb event to 5, and the follow-up lead about
; Joch to 6. Byte-valued progress state. The observed writer sequence and event owners appear in the
; route capture.
RAM_TASNICA_STORY_STAGE = $7ECF3C
; Story - Sage Joch's trial progress. Event 03DD advances it to one as Jehk admits the party. Event
; 03DA stages the opening through two, three and four. The post-trial event 04E5 advances four to
; six. Byte-valued progress state. The observed writer sequence and event owners appear in the route
; capture.
RAM_SAGE_JOCH_TRIAL_STAGE = $7ECF3F
; Story - Underground route stage used by the Hydra approach and aftermath. Two approach triggers
; increment 0 to 2. The aftermath sets 3 before reloading the arena and increments to 4 before
; departure.
RAM_UNDERGROUND_HYDRA_ROUTE_STAGE = $7ECF40
; Story - Continent story and exterior dialogue phase. State one precedes surfacing, and Jema
; advances it to two. The re-sinking event sets three to admit the post-sink NPC group. The exterior
; follow-up sets four and keeps this NPC group eligible.
RAM_LOST_CONTINENT_STORY_STAGE = $7ECF41
; Story - Underground City switch progression byte. The switch event increments its low nibble while
; preserving the high nibble. Ordered trigger guards and conditional room pieces compare the whole
; byte.
RAM_UNDERGROUND_CITY_SWITCH_STAGE = $7ECF42
; Story - Underground City color-password input stage. Correct buttons advance the low nibble
; through 1, 2 and 3. Success advances the main switch stage and clears this byte. The stored reset
; event also clears it.
RAM_UNDERGROUND_CITY_PASSWORD_STAGE = $7ECF43
; Story - Shared audience-chamber and boss route stage. One admits Snap Dragon, and its victory
; advances to two. States three through six select the throne-room exchange, Hexas admission and
; aftermath. Seven starts the Mech Rider III route, eight selects its victory aftermath, and nine
; marks the completed re-sinking event.
RAM_GRAND_PALACE_BOSS_ROUTE_STAGE = $7ECF44
; Story - Mana Palace encounter phase. One admits the Aegagropilon encounter, two follows defeat,
; and three follows the Dryad sequence before the world rise.
RAM_MANA_PALACE_AEGAGROPILON_STAGE = $7ECF45
; Story - One-byte story page shared by Pure Land arena placement guards and the Mana Fortress
; exterior event. Boss completion events advance it in the Pure Land. The fortress reads values 0
; through 7 to select refusal or special travel. Blue Dragon completion advances phase five to six.
; The Mana Tree script sets seven before its first room-actor refresh and eight before the second.
; The landing room uses eight to select the aftermath layout.
RAM_PURE_LAND_MANA_TREE_PHASE = $7ECF46
; Story - Underground City robot encounter progression. State 2 marks Kettle Kin combat, state 1
; marks victory, and state 3 opens the shortcut. The arena can reload without exiting. Event values
; are source-reported hexadecimal states; they are not all independent bit masks. No runtime
; verification of story progression.
RAM_UNDERGROUND_CITY_ROBOT_STAGE = $7ECF47
; Story - Grand Palace switch stage incremented by event 04BE. The event advances the low nibble
; while preserving the high nibble.
RAM_GRAND_PALACE_SWITCH_STAGE_CF48 = $7ECF48
; Story - Grand Palace switch stage incremented by event 04BD and advanced by the later 04C6 gate
; event.
RAM_GRAND_PALACE_SWITCH_STAGE_CF49 = $7ECF49
; Story - Phanna's apology state. Event 0030 takes the longer apology branch at zero, sets the byte
; to one, and uses event 002F on a later conversation when the stored value is one. Event values are
; source-reported hexadecimal states; they are not all independent bit masks. No runtime
; verification of story progression.
RAM_PHANNA_APOLOGY_STAGE = $7ECF4D
; Story - Mana Fortress boss progression byte. Set to one to begin Buffy, then two on victory; three
; begins Dread Slime and four records its victory.
RAM_STORY_FORTRESS_BOSS_PHASE = $7ECF4E
; Story - Mana Fortress switch progression byte; numbered switch events advance it and map piece and
; entity conditions compare its full value.
RAM_STORY_FORTRESS_SWITCH_SEQUENCE = $7ECF4F
; Story - Water Seed recovery story stage. A captured return conversation sets 0 to 1 after
; recovery; Water Palace room records use the whole byte in the inclusive range 1 through 3. Event
; values are source-reported hexadecimal states; they are not all independent bit masks. No runtime
; verification of story progression.
RAM_WATER_SEED_POST_RECOVERY_STAGE = $7ECF50
; Story - Castle platform/wall stage: 0 to 1 after three-person platform; later 1 to 7 during six
; moving-wall increments, then 7 to 10 while the boss-room route opens. Map pieces compare the
; complete byte; event increments modify its low nibble. Victory return additionally proves 10->11.
; This is separate from the boss/Elinee progress byte CF17.
RAM_ELINEE_CASTLE_MECHANISM_STAGE = $7ECF53
; Story - Event 0122 gates Elinee Castle whip advice on the whole byte. Event 0123 clears the low
; nibble. Events 0240-0247 clear, test or advance the same state for map transitions, with staged
; tests for 0, 1, 2 and 3. The native range test reads the full byte. Observed command operands
; clear or increment the low nibble and preserve the existing high nibble.
RAM_WHIP_ADVICE_AND_UPPER_LAND_TRANSITION_STAGE = $7ECF54
; Story - Ice Palace stage: Tonpole entrance 3, arena setup 4, third Tonpole completion 5, and Frost
; Gigas victory 6. Low-nibble assignments preserve high bits; conditions compare the whole byte.
RAM_ICE_PALACE_STAGE = $7ECF56
; Story - Cannon launch smoke state. Captured Event $00FC advances 0 to 1 at $C924C7 and resets it
; to 0 at $C924EF. Room $009F uses the whole byte to select the idle component or its two
; smoke-effect actors. The native commands here update the low nibble while preserving the existing
; high nibble.
RAM_CANNON_LAUNCH_SMOKE_STATE = $7ECF57
; Story - Gave money to sprite Donation flag: starts 1, selects the 100-GP credit helper, then
; clears to 0. Sideshow sets low nibble to 1 after the successful 100-GP debit.
RAM_SPRITE_SHOW_DONATION_FLAG = $7ECF58
; Story - Stage for Jema's post-Ruins Upper Land guidance. Event $0212 tests the whole byte at
; $C993A6 and routes values 1 through 15 to the farewell event $0213. The guidance path increments
; its low nibble at $C9952E after explaining the Cannon Travel route. The native commands here
; update the low nibble while preserving the existing high nibble.
RAM_JEMA_UPPER_LAND_GUIDANCE_STAGE = $7ECF59
; Story - Ordered sewer password progress: 0 before entry, 1 after digit 6, 2 after digit 3, and 3
; after digit 4. Whole-byte guards enforce order; the guard's passage latch is separate.
RAM_SOUTHTOWN_PASSWORD_DIGITS_ACCEPTED = $7ECF5A
; Story - Event 020A jumps to Event 0440 when the full byte is in 01-0F. Otherwise it advances the
; low nibble before Luka tells the party that the Empire broke the Water Seed seal. The native range
; test reads the full byte. Observed command operands clear or increment the low nibble and preserve
; the existing high nibble.
RAM_LUKA_SEED_THEFT_DIALOGUE_STAGE = $7ECF5B
; Story - Got Midge Mallet Observed event assignment of 1 during the Dwarf Elder's Midge Mallet
; gift.
RAM_MIDGE_MALLET_RECEIVED = $7ECF5C
; Story - Whole-byte condition for room 001D overlay 009F at tile (14,18): enabled for 1..15. No
; write observed in the axe-hint capture; association with successful cutting remains static, not a
; captured transition.
RAM_HAUNTED_WOODS_AXE_GATE_STATE = $7ECF5E
; Story - Whole-byte conditional-piece state for room 001E. Script 06DA calls 06D9 three times: low
; nibble 0->1->2->3, each followed by command 0A map reload. State 3..15 enables final path piece
; 009C; first two states select 009A/009B.
RAM_HAUNTED_WOODS_SWITCH_STAGE = $7ECF5F
; Story - Gaia Navel switch progression. The first switch increments the low nibble 0 to 1; room
; 011D includes five pieces when the entire byte is in 1..15. C1EC94 writes 1 at instruction 5812570
; through shared helper 01BF. Higher nibble preservation belongs to the event command; the map
; condition compares the entire byte. Later progression values are not observed here. Second switch:
; CF60 starts at 1, increments to 2/3/4 with three room-011E refreshes, then opcode 30 sets 7
; without another refresh. Exit 00F4 later loads room 011F, whose range 4..15 piece is active. Elder
; event 01D4 sets the whole byte to 9 after the bow; it selects village piece 0060 on exit.
RAM_GAIA_NAVEL_SWITCH_PROGRESS = $7ECF60
; Story - Gaia Navel event-route selector read by script 01AF. The captured value one reaches
; first-switch script 01AC; the byte's writers and other gameplay meanings remain unverified.
; First-switch evidence reads 1 (the old zero claim was corrected); second-switch evidence reads 2
; twice. Script 01AF compares whole-byte selectors 1/2/3/4; only 1 and 2 are observed across these
; two captures. Selector writers remain outside the retained proof.
RAM_GAIA_NAVEL_SWITCH_ROUTE = $7ECF61
; Story - Boy death-state snapshot used by the shared inn choreography. Script 0332 clears
; CF70..CF72; helper 0334 tests actor+$191 mask $80 and conditionally increments CF70. The alive boy
; leaves this zero. It is a temporary inn snapshot, not the authoritative actor status.
RAM_INN_BOY_DEATH_STATE = $7ECF70
; Story - Girl death-state snapshot used by the shared inn choreography. Inn dispatch clears it,
; then conditionally calls helper 0335 for a present girl. The helper tests actor+$191 mask $80.
; Girl is absent here; only the clear executes.
RAM_INN_GIRL_DEATH_STATE = $7ECF71
; Story - Sprite death-state snapshot used by the shared inn choreography. Inn dispatch clears it,
; then conditionally calls helper 0336 for a present sprite. The helper tests actor+$191 mask $80.
; Sprite is absent here; only the clear executes.
RAM_INN_SPRITE_DEATH_STATE = $7ECF72
; Story - Event 0008 skips the revival sequence when the full byte is in 01-0F. Otherwise it
; advances the low nibble before the scene calls Event 000B for the revived Mana Sword message. The
; native range test reads the full byte. Observed command operands clear or increment the low nibble
; and preserve the existing high nibble.
RAM_MANA_SWORD_REVIVAL_STAGE = $7ECF7F
; Story - Water Seed interaction state at index 0 of the eight-byte Seed state group. Values 0
; absent, 1 restored, 2 broken, and special 15 during theft progression are distinct. The original
; base symbol remains at CF90; each following byte has a separate identity. Party total Seed power
; is maintained separately. Research from Luka first seed Saved form is four packed bytes at SRAM
; record+$CB..$CE. C02A14 counts each nibble equal to 1 for the Mana Power preview; the captured old
; file has bytes 10 00 00 00 and displays 1.
RAM_MANA_SEED_STATES = $7ECF90
; Story - Earth Seed interaction state. The Gnome ceremony writes 0 to 1 at CF91, separately from
; the party total Seed power update. Research from Luka first seed Saved form is four packed bytes
; at SRAM record+$CB..$CE. C02A14 counts each nibble equal to 1 for the Mana Power preview; the
; captured old file has bytes 10 00 00 00 and displays 1.
RAM_EARTH_SEED_INTERACTION_STAGE = $7ECF91
; Story - Wind Seed interaction state. The Wind ceremony writes 0 to 1 at CF92; room records
; distinguish intact/restored states 0 through 1 from broken state 2. Research from Luka first seed
; Saved form is four packed bytes at SRAM record+$CB..$CE. C02A14 counts each nibble equal to 1 for
; the Mana Power preview; the captured old file has bytes 10 00 00 00 and displays 1.
RAM_WIND_SEED_INTERACTION_STAGE = $7ECF92
; Story - Fire Seed object/interaction state. The palace route assigns 15; the sword ceremony
; assigns 0 before receiving power and 1 afterward. This state is separate from the party's total
; activated seed-power count.
RAM_FIRE_SEED_INTERACTION_STAGE = $7ECF93
; Story - Light Seed progression byte. The seed ceremony checks whole-byte value one and sets the
; low nibble to one after restoring Mana Power. The write preserves the high nibble. Room 0078 uses
; inclusive whole-byte ranges to distinguish seed appearance states. Research from Luka first seed
; Saved form is four packed bytes at SRAM record+$CB..$CE. C02A14 counts each nibble equal to 1 for
; the Mana Power preview; the captured old file has bytes 10 00 00 00 and displays 1.
RAM_LIGHT_SEED_INTERACTION_STAGE = $7ECF94
; Story - Dark Palace seed progression byte. Event 058D sets the low nibble to one after the power
; ceremony and checks whole-byte state one on entry. The event preserves the high nibble when
; writing. Research from Luka first seed Saved form is four packed bytes at SRAM record+$CB..$CE.
; C02A14 counts each nibble equal to 1 for the Mana Power preview; the captured old file has bytes
; 10 00 00 00 and displays 1.
RAM_DARK_SEED_INTERACTION_STAGE = $7ECF95
; Story - Moon Seed interaction state. The Moon Palace seed ceremony sets this byte to one while the
; separate party Seed count advances from six to seven. Research from Luka first seed Saved form is
; four packed bytes at SRAM record+$CB..$CE. C02A14 counts each nibble equal to 1 for the Mana Power
; preview; the captured old file has bytes 10 00 00 00 and displays 1.
RAM_MOON_SEED_INTERACTION_STAGE = $7ECF96
; Story - Dryad chamber Seed interaction state. Room 01AF selects Seed placement/event 058F for
; values zero through one and placement/event 04B5 for value two; this identifies the room contract
; without claiming an observed transition. Research from Luka first seed Saved form is four packed
; bytes at SRAM record+$CB..$CE. C02A14 counts each nibble equal to 1 for the Mana Power preview;
; the captured old file has bytes 10 00 00 00 and displays 1.
RAM_DRYAD_SEED_INTERACTION_STAGE = $7ECF97
; Story - Eight orb-event result bytes. CF98 is the Gnome-orb result used by event 0350; CF9A is the
; Sylphid-orb result used by 0352. The Sylphid handler maps Air Blast, Thunderbolt and Silence to 1,
; 2 and 3; Analyzer reveals the element instead. These are per-handler outputs, not raw spell IDs or
; a universal elemental enum. Other array indices retain their existing unresolved meanings. Size: 8
; bytes.
RAM_ORB_EVENT_RESULTS = $7ECF98
; Story - Shared room mechanism byte. Elinee first side gate uses 0->1; Water Palace resets 1->0
; then writes 1. Conditional map records compare the whole byte. Mana Fortress event $06F0
; increments this byte before requesting its local tile change.
RAM_ROOM_MECHANISM_STATE_A4 = $7ECFA4
; Story - Shared room mechanism byte. Elinee second side gate uses 0->1; Water Palace stairs use
; 0->1 before same-room reload. Whole-byte state, not independent bits. Luka's stolen-seed audience
; clears state 1 to 0 before a same-room map-piece reload; this write does not advance CF11 or CF1B.
RAM_ROOM_MECHANISM_STATE_A5 = $7ECFA5
; Story - Shared room mechanism byte. Room initializers reset it; low-nibble increment selects the
; pressed-floor overlay in Underground Palace rooms. Conditional map records compare the whole byte,
; so this is not a bit mask.
RAM_ROOM_MECHANISM_STATE_A6 = $7ECFA6
; Story - Shared room mechanism byte, reset by room initialization and incremented in its low
; nibble. In Water Palace room 0087, values 1..15 select the open gate overlay. In Underground
; Palace room 0139, zero selects the closed-bridge piece 0088 at (37,32); incrementing to 1 removes
; it.
RAM_ROOM_MECHANISM_STATE_A7 = $7ECFA7
; Story - Shared room mechanism byte. In Earth Seed room 0114: 0 before entry choreography, 1 Gnome
; present, 2 after the magic-grant conversation. Conditions compare the whole byte; increments
; operate on the low nibble.
RAM_ROOM_MECHANISM_STATE_A8 = $7ECFA8
; Story - Waterfall/Undine room state: room 0115 changes 0->1 after the glove orb and reloads its
; exit; room 0116 admits Undine while the whole byte is in [0,1]. Magic receipt alternates
; 1->2->1->2->1->2 with actor refreshes, leaving her absent. Other room lifetimes remain unresolved.
RAM_ROOM_MECHANISM_STATE_A9 = $7ECFA9
; Story - Shared room/scene mechanism byte. Salamando's spell-grant event assigns low nibble 2
; before writing either player's learned-spell mask. The state alone does not establish completed
; magic receipt; other values and room lifetimes remain unresolved.
RAM_ROOM_MECHANISM_STATE_AA = $7ECFAA
; Story - Wind Palace conversation state. Sylphid spell-grant event 0583 assigns 2 after both
; learned-spell bytes; Grandpa's routing reads the whole byte. Meanings of other values remain
; unresolved.
RAM_WIND_PALACE_CONVERSATION_STATE = $7ECFAB
; Story - Dark Palace boss and Shade progression. State zero admits the Lime Slime route. The boss's
; defeat event increments the low nibble to one. Shade's event writes two to the low nibble before
; awarding the elemental powers.
RAM_DARK_PALACE_SHADE_STAGE = $7ECFAD
; Story - Eight forged weapon ranks in weapon-slot order; independent of orb capacity and packed
; inventory ownership. Watts increments the selected rank after admission and pricing, then
; increments the matching packed inventory rank. Valid forge inputs are 0..7; 8 is the maximum.
; Size: 8 bytes. Watts script C9667F writes sword level byte CFB1=1 separately from packed inventory
; CC55=41; the scene later sets CF14=2.
RAM_WEAPON_LEVELS = $7ECFB0
; Story - Eight weapon orb/forge-capacity counters, separate from inventory rank and ownership;
; spear index 3 is CFBB. Bow index 5 changes 0->1 in reward event 0505; this grants forge capacity
; without changing the forged inventory rank. Size: 8 bytes. Values 0 through 8 determine the
; maximum rank Watts can forge. Spear-orb helper 0503 reads CFBB=0 and increments its low nibble to
; 1, then increments CFC3 from 1 to 2. CC57 is unchanged; the orb does not forge the spear. Glove
; index 0 changes 0->1 during reward event 0500; this counter is not a standalone boss-defeat flag.
RAM_WEAPON_POWER_LEVELS = $7ECFB8
; Story - Eight weapon acquisition/orb progression values; index 3 is the spear. Weapon receipt and
; later orb receipt increment this separately from rank and ownership. Bow index 5 changes 1->2
; after its orb/forge-capacity increment in event 0505; this remains distinct from a forged weapon
; rank. The Mana Tree aftermath assigns nine at seven offsets and eight at index one without writing
; the forged-rank bytes. Size: 8 bytes. ACT2 session 06ac7ee03e72c3beff5e31f02322c1ed. Command 29 C3
; at C94071 writes $01 to $7ECFC3 while preserving the upper nibble. The get-spear capture does not
; exercise forging or the other seven capacities. name-girl also observes slot 0 (CFC0) change from
; 0 to 1 through command 29 C0 at C90FB2. The preceding 42 C0 00 test succeeds only for low nibble
; zero, guarding the increment; this does not award a weapon directly. Luka's spear changed CFC3
; 0->1; Tropicallo's spear orb changes 1->2. This is progression/capacity evidence, not a direct
; inventory or party-presence flag. Glove index 0 changes 1->2 after event 0500's orb increment; the
; inventory glove is not forged by this event. Undine increments index 7 (CFC7) 0->1 immediately
; before awarding Pole Dart. The inventory javelin byte CC5B changes FF->00 separately; this is
; acquisition/capacity, not a forging action.
RAM_MAXIMUM_WEAPON_ORBS = $7ECFC0
; Story - Elder-house 50 GP chest completion byte. Event 0680 sets 0->1 after the reward and CF09
; update; its room entity requires the entire byte to equal zero. D1..D6 are separate
; source-reported 50 GP chest flags. Event values are source-reported hexadecimal states; they are
; not all independent bit masks. No runtime verification of story progression.
RAM_ELDER_HOUSE_CHEST_STAGE = $7ECFD0
; Story - Event 0681 calls the shared 50-GP reward event 067F, sets this story byte low nibble to 1,
; and refreshes room actors. Split from the prior seven-byte CFD0 group; Secret of Mana
; information.txt:L392.
RAM_50_GP_CHEST_EVENT_0681_STAGE = $7ECFD1
; Story - Event 0682 calls the shared 50-GP reward event 067F, sets this story byte low nibble to 1,
; and refreshes room actors. Split from the prior seven-byte CFD0 group; Secret of Mana
; information.txt:L392.
RAM_50_GP_CHEST_EVENT_0682_STAGE = $7ECFD2
; Story - Event 0683 calls the shared 50-GP reward event 067F, sets this story byte low nibble to 1,
; and refreshes room actors. Split from the prior seven-byte CFD0 group; Secret of Mana
; information.txt:L392.
RAM_50_GP_CHEST_EVENT_0683_STAGE = $7ECFD3
; Story - Event 0684 calls the shared 50-GP reward event 067F, sets this story byte low nibble to 1,
; and refreshes room actors. Split from the prior seven-byte CFD0 group; Secret of Mana
; information.txt:L392.
RAM_50_GP_CHEST_EVENT_0684_STAGE = $7ECFD4
; Story - Event 0685 calls the shared 50-GP reward event 067F, sets this story byte low nibble to 1,
; and refreshes room actors. Split from the prior seven-byte CFD0 group; Secret of Mana
; information.txt:L392.
RAM_50_GP_CHEST_EVENT_0685_STAGE = $7ECFD5
; Story - Event 0686 calls the shared 50-GP reward event 067F, sets this story byte low nibble to 1,
; and refreshes room actors. Split from the prior seven-byte CFD0 group; Secret of Mana
; information.txt:L392.
RAM_50_GP_CHEST_EVENT_0686_STAGE = $7ECFD6
; Story - Magic Rope chest completion state; low nibble set to 1 after the item award. Instruction
; 5036051 writes 0 -> 1 with command 30 D7 01, preserving high bits. Room 0121 entity 0 is visible
; only when the entire byte is 0; command 09 retires chest actor 0600 afterward. Inventory ownership
; and this chest flag are separate state.
RAM_MAGIC_ROPE_CHEST_STAGE = $7ECFD7
; Story - Elinee's scripted money chest: 0 absent, 1 spawned after transformation, 2 opened with
; consumed 50 GP text and physical +50 money increment. Whole-byte entity visibility condition, not
; independent bit flags.
RAM_ELINEE_MONEY_CHEST_STATE = $7ECFD8
; Story - Elinee's scripted Whip chest: 0 absent, 1 spawned, 2 opened with Found the Whip text, then
; 3 during the outside Dyluck/Luka dialogue. State 3 is observed progression after reward and is not
; another chest opening.
RAM_ELINEE_WHIP_CHEST_STATE = $7ECFD9
; Story - Five byte-aligned chest stages at selectors DA through DE. Events $068A through $068E call
; the 1000 GP reward helper $067E and set each corresponding low nibble to 1. Event $051F
; additionally tests and sets selector DD to 2. Size: 5 bytes. The native commands here update the
; low nibble while preserving the existing high nibble.
RAM_1000_GP_CHEST_STAGES = $7ECFDA
; Story - Completion stage for the 50 GP chest at Event $068F. The wrapper calls reward helper
; $067F, sets the low nibble of selector DF to 1, and refreshes room actors. The other original
; reward scripts use additional bytes, including bytes independently used by Grand Palace orb
; events. The native commands here update the low nibble while preserving the existing high nibble.
RAM_50_GP_CHEST_EVENT_068F_STAGE = $7ECFDF
; Story - Gnome orb completion byte for the Grand Palace. The success event advances it from zero to
; one. Room piece conditions compare the full byte.
RAM_GRAND_PALACE_GNOME_ORB_STAGE = $7ECFE8
; Story - Grand Palace Undine orb completion byte. Its success event advances zero to one.
; Conditional room pieces compare the whole byte.
RAM_GRAND_PALACE_UNDINE_ORB_STAGE = $7ECFE9
; Story - Grand Palace Sylphid orb completion byte. Its success event advances zero to one.
; Conditional room pieces compare the whole byte.
RAM_GRAND_PALACE_SYLPHID_ORB_STAGE = $7ECFEA
; Story - Grand Palace Salamando orb completion byte. Its success event advances zero to one.
; Conditional room pieces compare the whole byte.
RAM_GRAND_PALACE_SALAMANDO_ORB_STAGE = $7ECFEB
; Story - Grand Palace Lumina orb completion byte. Its success event advances zero to one.
; Conditional room pieces compare the whole byte.
RAM_GRAND_PALACE_LUMINA_ORB_STAGE = $7ECFEC
; Story - Grand Palace Shade orb completion byte. Its success event advances zero to one.
; Conditional room pieces compare the whole byte.
RAM_GRAND_PALACE_SHADE_ORB_STAGE = $7ECFED
; Story - Grand Palace Luna orb completion byte. Its success event advances zero to one. Conditional
; room pieces compare the whole byte.
RAM_GRAND_PALACE_LUNA_ORB_STAGE = $7ECFEE
; Story - Eighth slot in the Grand Palace orb completion group. Its runtime transition remains
; unverified in this series.
RAM_GRAND_PALACE_DRYAD_ORB_STAGE = $7ECFEF

; Party - One-byte party-ring coordinate display flag. Zero hides the panel. Any nonzero value shows
; the boy's X tile above Y in hex when the ring opens. During boot this address holds the JSR opcode
; $20 in WRAM code.
RAM_MENU_SHOW_BOY_POSITION = $7ECFF5
; Party - File-menu startup clears this byte. On menu exit, zero resumes the caller. Nonzero calls
; $C7D000 inside Kilroy OAM-part data. The ring coordinate reader discards this adjacent byte.
RAM_UNSAFE_DEBUG_JUMP_FLAG = $7ECFF6
; Party - Low nibble selects the shared field particle spawn interval; 0 skips service, 1..15 index
; DCFE8A. Ending credits ramp this byte for blue-white motes.
RAM_AMBIENT_PARTICLE_RATE = $7ECFF7
; Party - Nonzero suppresses the normal dialogue border. Event 0400 increments the low nibble to 1
; for the prologue narration and decrements it to 0 before waterfall event 0106; window consumers
; choose blank border tiles while nonzero. Event 016E also sets 1 around Thanatos's final aftermath
; line. The renderer saves the selected style, substitutes style 4/draw state 5, then restores the
; prior style before the event clears this flag.
RAM_MESSAGE_BORDER_DISABLED = $7ECFF8

; Story - Inn fee selector, not a GP amount; script 0332 selects a payment helper by its low-nibble
; tier. Kingdom script 00DC stores 1, selecting helper 0341 and 10 GP. Helpers 0340..0348 charge
; 5,10,15,30,50,100,120,150,200; tiers 8..15 share the final helper. Only tier 1 executes here.
RAM_INN_PRICE_TIER = $7ECFF9

; Party - Current shop buy-stuff.act2 writes shop ID $02 via C1EE9B. Stock table entry D8FC36
; resolves D8FC64; the captured store offers six items including wristband $B9.
RAM_SHOP_ID = $7ECFFA
RAM_ENEMY_MANA_SEEDS = $7ECFFB ; Party - Enemy's seeds (but they forgot to set it).
; Party - Party total activated Mana Seed power. Seed ceremonies increment the low nibble
; independently of the individual seed's interaction/object stage. The Mana Tree aftermath assigns
; eight after restoring the individual Seed states. Research from Luka first seed.
RAM_PARTY_MANA_SEEDS = $7ECFFC
RAM_PLACE_NAME_HIGH_NIBBLE = $7ECFFD ; Party - Place name, high nibble.
RAM_PLACE_NAME_LOW_NIBBLE = $7ECFFE ; Party - Place name, low nibble.
; Party - Boss event-stop byte. Event 010C clears its introduction gate before combat. Each of two
; scripted knockout rescues sets bit 0 before dialogue and clears it after HP/status restoration;
; the main boss pauses while set, while guest actors bypass the scheduler gate. The capture observes
; 0->1->0 twice during battle. The Wall Face introduction also sets bit 0 and clears it before the
; Danger song request; the normal boss scheduler gate and guest-actor bypass are shared.
RAM_BOSS_STOP_FLAG = $7ECFFF

; System - Animated screen-effect records, ScreenEffectRecord each. RAM_SCREEN_EFFECT_RECORD_COUNT
; gives how many are active; the upper bound of the array is not established, so only the first
; record is named here. Size: 16 bytes. $C2BAD6 walks the array with a $10 stride from offset zero,
; decrementing each record's countdown and dispatching its mode on expiry. Haunted forest held one
; mode-4 record for the whole capture, animating a palette row; its loader runs before the recording
; starts.
RAM_SCREEN_EFFECT_RECORDS = $7ED200
; System - Palette animation frames for the first screen-effect record: 16 frames of 15
; little-endian colors, one frame copied per step into RAM_BASE_PALETTE. The extent follows the
; mode-4 frame index clamp of 0-$0F and the 30-byte stride, not an observed entry count. Size: 480
; bytes. $C2BBB7 reads the frame table pointer from the record and $C2BBC4 moves 30 bytes of frame Y
; from base + Y*30. Frames 0-15 were all observed. Only mode 4 was observed using this block;
; whether other modes or other records share it is unknown, and the loader that fills it is not in
; the capture.
RAM_SCREEN_EFFECT_PALETTE_FRAMES = $7ED300

RAM_CHARACTER_SLOT1_PRESENT = $7EE000 ; Character - Present information:L428.
; Character - X position Size: 2 bytes. information:L429 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT1_X_POSITION = $7EE002
; Character - Y position Size: 2 bytes. information:L430 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT1_Y_POSITION = $7EE004
RAM_CHARACTER_SLOT1_X_SPEED = $7EE006 ; Character - X speed information:L431.
RAM_CHARACTER_SLOT1_Y_SPEED = $7EE007 ; Character - Y speed information:L432.
RAM_CHARACTER_SLOT1_Z_SPEED = $7EE008 ; Character - Z speed information:L433.
RAM_CHARACTER_SLOT1_ACTION_TIMER = $7EE00A ; Character - Action timer information:L434.
RAM_CHARACTER_SLOT1_FLOOR = $7EE00B ; Character - Floor information:L435.
RAM_CHARACTER_SLOT1_DISPLAY_FLAGS = $7EE00E ; Character - Display flags information:L436.
RAM_CHARACTER_SLOT1_DIRECTION = $7EE010 ; Character - Direction information:L437.
RAM_CHARACTER_SLOT1_ACTION = $7EE011 ; Character - Action information:L438.
RAM_CHARACTER_SLOT1_ANIMATION_TIMER = $7EE012 ; Character - Animation timer information:L439.
RAM_CHARACTER_SLOT1_SECOND_DIRECTION = $7EE013 ; Character - Second direction information:L440.
; Character - Animation pointer Size: 2 bytes. information:L441 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT1_ANIMATION_POINTER = $7EE016
; Character - Animation start Size: 2 bytes. information:L442 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT1_ANIMATION_START = $7EE018
RAM_CHARACTER_SLOT1_CHARGE_COUNTER = $7EE01A ; Character - Charge counter information:L443.
RAM_CHARACTER_SLOT1_CHARGE_LEVEL = $7EE01B ; Character - Charge level information:L444.
; Character - 20=Manual attack, 40=Performing other action, 80=CPU attack. Scripted single action
; assigns $40; looping command $34 replaces it with $30. Other contexts retain their existing flag
; interpretations. information:L445 Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT1_ACTION_FLAGS = $7EE01C
RAM_CHARACTER_SLOT1_BUTTONS_PRESSED = $7EE01D ; Character - Buttons pressed information:L446.
RAM_CHARACTER_SLOT1_CHARGE_TIMER = $7EE01F ; Character - Charge timer information:L447.
; Character - X on screen Size: 2 bytes. information:L448 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT1_X_ON_SCREEN = $7EE020
; Character - Y on screen Size: 2 bytes. information:L449 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT1_Y_ON_SCREEN = $7EE022
; Character - Frame number Size: 2 bytes. information:L450 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT1_FRAME_NUMBER = $7EE026
; Character - Frame table Size: 2 bytes. information:L451 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT1_FRAME_TABLE = $7EE02A
RAM_CHARACTER_SLOT1_CONTROLLING_PLAYER = $7EE02C ; Character - Controlling player information:L452.
RAM_CHARACTER_SLOT1_CRASH_TIMER = $7EE02D ; Character - Crash timer information:L453.
; Character - 0=Turn south or east, 1=Turn up or north information:L454.
RAM_CHARACTER_SLOT1_FOLLOW_TURN_STATE = $7EE02E
RAM_CHARACTER_SLOT1_PREVIOUS_DIRECTION = $7EE030 ; Character - Previous direction information:L455.
RAM_CHARACTER_SLOT1_PREVIOUS_ACTION = $7EE031 ; Character - Previous action information:L456.
RAM_CHARACTER_SLOT1_ROOM_RECORD_INDEX = $7EE034 ; Character - Index in room information:L457.
RAM_CHARACTER_SLOT1_SHAKE_COUNTER = $7EE039 ; Character - Shake counter information:L458.
; Character - Script Size: 2 bytes. information:L459 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT1_SCRIPT = $7EE03E
; Character - Animation override frame information:L460.
RAM_CHARACTER_SLOT1_ANIMATION_OVERRIDE_FRAME = $7EE040
RAM_CHARACTER_SLOT1_ANIMATION_OVERRIDE = $7EE041 ; Character - Animation override information:L461.
; Character - Script action/movement completion latch. Commands $31/$32 set it; $34 clears it so
; indefinite poses do not block the $08 wait. information:L462 Actor-relative field, e.g. boy
; $7EE042 and girl-as-NPC $7EE642. Do not interpret busy=0 as no animation. Observed in both rescue
; ACT2 captures.
RAM_CHARACTER_SLOT1_BUSY_FLAG = $7EE042
RAM_CHARACTER_SLOT1_FROM_ROOM_DATA = $7EE043 ; Character - Set if from room data information:L463.
RAM_CHARACTER_SLOT1_NPC_FLAGS = $7EE044 ; Character - NPC flags information:L464.
RAM_CHARACTER_SLOT1_Z_POSITION = $7EE045 ; Character - Z position information:L465.
RAM_CHARACTER_SLOT1_NEARBY_CHARACTERS = $7EE04E ; Character - Characters near information:L466.
; Character - Saved five-color effect/number palette selector; recovery numbers use base D8, then
; phases D8..DF. information:L467.
RAM_CHARACTER_SLOT1_MAGIC_PALETTE = $7EE04F
; Character - X distance from man information:L468.
RAM_CHARACTER_SLOT1_X_DISTANCE_FROM_MAN = $7EE050
; Character - Y distance from man information:L469.
RAM_CHARACTER_SLOT1_Y_DISTANCE_FROM_MAN = $7EE051
RAM_CHARACTER_SLOT1_DIRECTION_OF_MAN = $7EE052 ; Character - Direction of man information:L470.
; Character - X distance from woman information:L471.
RAM_CHARACTER_SLOT1_X_DISTANCE_FROM_WOMAN = $7EE053
; Character - Y distance from woman information:L472.
RAM_CHARACTER_SLOT1_Y_DISTANCE_FROM_WOMAN = $7EE054
RAM_CHARACTER_SLOT1_DIRECTION_OF_WOMAN = $7EE055 ; Character - Direction of woman information:L473.
; Character - X distance from sprite information:L474.
RAM_CHARACTER_SLOT1_X_DISTANCE_FROM_SPRITE = $7EE056
; Character - Y distance from sprite information:L475.
RAM_CHARACTER_SLOT1_Y_DISTANCE_FROM_SPRITE = $7EE057
; Character - Direction of sprite information:L476.
RAM_CHARACTER_SLOT1_DIRECTION_OF_SPRITE = $7EE058
; Character - Characters attacking this character information:L477.
RAM_CHARACTER_SLOT1_INCOMING_ATTACKERS = $7EE059
; Character - Characters attacked by this character information:L478.
RAM_CHARACTER_SLOT1_ATTACKED_CHARACTERS = $7EE05A
RAM_CHARACTER_SLOT1_ANIMATION_NESTED = $7EE05D ; Character - Animation nested information:L479.
; Character - Animation return address Size: 2 bytes. information:L480 Little-endian extent inferred
; from adjacent fields and/or consuming loads/stores; see verification anchors for specifically
; checked fields.
RAM_CHARACTER_SLOT1_ANIMATION_RETURN_ADDRESS = $7EE05E
; Character - Secondary overlay mode: C0 during item animation, 40 during floating numbers; cleared
; on completion. information:L481.
RAM_CHARACTER_SLOT1_OVERLAY = $7EE060
; Character - Historical name; secondary/projectile occupancy state. Floating-number lifetime is
; controlled by overlay at +60, not this byte. information:L482.
RAM_CHARACTER_SLOT1_NUMBER_ACTIVE = $7EE061
RAM_CHARACTER_SLOT1_AI_TIMER = $7EE062 ; Character - AI timer information:L483.
; Character - Bit 0=Running, High nibble=Recover wait counter information:L484.
RAM_CHARACTER_SLOT1_AI_RUNNING_AND_RECOVERY = $7EE063
; Character - AI waits until action done information:L485.
RAM_CHARACTER_SLOT1_AI_WAIT_FOR_ACTION = $7EE064
; Character - 16-bit bank-D1 animation-table pointer for current weapon/special actions. Size: 2
; bytes. information:L486 Width proved by C0F56F's 16-bit ADC and goblin pointer construction.
RAM_CHARACTER_SLOT1_ANIMATION_TABLE_FOR_CURRENT_WEAPON = $7EE065
RAM_CHARACTER_SLOT1_AI_MOVING = $7EE067 ; Character - AI moving information:L487.
; Character - Current weapon type information:L488.
RAM_CHARACTER_SLOT1_CURRENT_WEAPON_TYPE = $7EE068
RAM_CHARACTER_SLOT1_WEAPON_PALETTE = $7EE069 ; Character - Weapon palette information:L489.
; Character - Secondary frame-table near pointer in bank D3; item effects replace it with the item
; descriptor's frame_table. Size: 2 bytes. information:L490 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT1_WEAPON_DATA = $7EE06A
; Character - Bank-$7E pointer to secondary graphics source-word list, used for
; weapons/overlays/number graphics. Size: 2 bytes. information:L491 Corrected the former one-byte
; extent. LDY at $C0F240 and $C1852D reads a word. Captured examples: boy $0C60; combat actor
; offsets $0600/$0800/$0A00 use $0D60/$0DB0/$0E00. $C0F29E and related paths write tile source words
; through Y; DMA loads the resulting lists. Narrowly renaming it weapon-only would omit number use.
; Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT1_SECONDARY_GRAPHICS_DMA_LIST = $7EE06C
; Character - Bank-$7E pointer to the actor body's graphics source-word list. Size: 2 bytes. $C0F650
; loads this word into Y, and $C0F67C writes a source word through Y. Combat slots use
; $0E60/$0EC0/$0F20; noncombat NPCs use $0E60 through $0F60 in $20-byte steps. Observed in both
; rescue ACT2 captures.
RAM_CHARACTER_SLOT1_BODY_GRAPHICS_DMA_LIST = $7EE06E
; Character - Animation table 1 Size: 2 bytes. information:L492 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT1_ANIMATION_TABLE_1 = $7EE075
; Character - Animation table 2 Size: 2 bytes. information:L493 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT1_ANIMATION_TABLE_2 = $7EE077
RAM_CHARACTER_SLOT1_EQUIP_WEAPON_SOUND = $7EE07F ; Character - Equip weapon sound information:L494.
; Character - Body graphics source bank used in DMA A1B registers, not a byte-count field.
; information:L495 Captured NMI reads include boy $D5 and actor slot $0800 $D8. The word load masks
; with $00FF before combining with $2000 for A1B/DAS writes. The former graphics_source_bank
; description at +$83 belonged here; +$83 is the separate body group count. Observed in both rescue
; ACT2 captures.
RAM_CHARACTER_SLOT1_GRAPHICS_SOURCE_BANK = $7EE082
; Character - Count of body graphics groups from the frame descriptor's low nibble; four source
; words per group. information:L496 $C0F661 stores the count, and the NMI upload path consumes it
; with an 8-bit X counter. Word loads also fetch the adjacent secondary count; that does not make
; this a word variable. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT1_BODY_GRAPHICS_TILE_GROUP_COUNT = $7EE083
; Character - Secondary graphics group count read by the weapon/overlay DMA path; this is not a byte
; length. information:L497 $C0F25C writes the frame descriptor's low nibble. $C19FAA/$C1A3B0/$C1A7B6
; use it to select upload work. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT1_SECONDARY_GRAPHICS_TILE_GROUP_COUNT = $7EE084
RAM_CHARACTER_SLOT1_AUTOMATIC_CHARGE = $7EE085 ; Character - Automatic charge information:L498.
; Character - Base tile/attribute word used to build secondary OAM entries. Size: 2 bytes. Combat
; actor offsets $0600/$0800/$0A00 receive $08C8/$08EC/$0920 XOR the page selector at $98. $C0F30E
; reads the word before tile/attribute assembly. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT1_SECONDARY_OAM_TILE_ATTRIBUTES_BASE = $7EE086
RAM_CHARACTER_SLOT1_SIZE_FLAGS = $7EE089 ; Character - Size information:L499.
; Character - Base tile/attribute word used to build actor-body OAM entries. Size: 2 bytes. Combat
; values $0A40/$0C68/$0EA0 are XORed with $98. $C0F6CD loads the word; its bytes contribute to the
; staged OAM tile/attribute bytes at actor +$92/+$93. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT1_BODY_OAM_TILE_ATTRIBUTES_BASE = $7EE08A
; Character - Saved player (when stopped, burning, petrified, frozen) information:L500.
RAM_CHARACTER_SLOT1_SAVED_PLAYER = $7EE08C
; Character - Weapon rectangle information:L501 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT1_WEAPON_RECTANGLE = $7EE0C0
; Character - Exclusion rectangle information:L502 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT1_EXCLUSION_RECTANGLE = $7EE0C8
; Character - Hit rectangle information:L503 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT1_HIT_RECTANGLE = $7EE0CC
; Character - Palette offset Size: 2 bytes. information:L504 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT1_PALETTE_OFFSET = $7EE0F8
; Character - Weapon palette offset Size: 2 bytes. information:L505 Little-endian extent inferred
; from adjacent fields and/or consuming loads/stores; see verification anchors for specifically
; checked fields.
RAM_CHARACTER_SLOT1_WEAPON_PALETTE_OFFSET = $7EE0FA
; Character - Secondary/item animation near pointer in bank D1; independent of event and
; actor-script pointers. Size: 2 bytes. information:L506 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT1_SPELL_ANIMATION_POINTER = $7EE0FC
; Character - Palette variables information:L507 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT1_PALETTE_VARIABLES = $7EE100
; Character - Weapon palette variables information:L508 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT1_WEAPON_PALETTE_VARIABLES = $7EE104
; Character - Spell character is hit by information:L509.
RAM_CHARACTER_SLOT1_INCOMING_SPELL = $7EE10A
; Character - Level of spell character is hit by information:L510.
RAM_CHARACTER_SLOT1_INCOMING_SPELL_LEVEL = $7EE10B
; Character - Spell variables information:L511 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT1_SPELL_VARIABLES = $7EE110
; Character - Script action information:L512 $C11E02 assigns $40 before loading the following script
; parameter. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT1_SCRIPT_ACTION = $7EE140
; Character - Script parameter 1 information:L513 $C11E0A reads $D04F16 indexed by script_address;
; $C11E0E stores that byte here. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT1_SCRIPT_PARAMETER_1 = $7EE141
RAM_CHARACTER_SLOT1_SCRIPT_PARAMETER_2 = $7EE142 ; Character - Script parameter 2 information:L514.
RAM_CHARACTER_SLOT1_SCRIPT_PARAMETER_3 = $7EE143 ; Character - Script parameter 3 information:L515.
; Character - Script address Size: 2 bytes. information:L516 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields. Word offset into actor AI bytecode based at $D04F16 in the $C11E02 consumer; not a
; complete CPU address. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT1_SCRIPT_ADDRESS = $7EE144
; Character - Script variables (4x4 bits) Size: 2 bytes. information:L517 Little-endian extent
; inferred from adjacent fields and/or consuming loads/stores; see verification anchors for
; specifically checked fields.
RAM_CHARACTER_SLOT1_SCRIPT_VARIABLES = $7EE146
; Character - Saved X on screen Size: 2 bytes. information:L518 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT1_SAVED_X_ON_SCREEN = $7EE148
; Character - Saved Y on screen Size: 2 bytes. information:L519 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT1_SAVED_Y_ON_SCREEN = $7EE14A
; Character - 1=Autocharging, 2=All characters healthy and leader running information:L520.
RAM_CHARACTER_SLOT1_AI_CHARGE_AND_FOLLOW_FLAGS = $7EE14C
RAM_CHARACTER_SLOT1_SCRIPT_STACK_DEPTH = $7EE14F ; Character - Script stack depth information:L521.
; Character - Actor-owned sixteen-word return stack; indices are relative to D04F15. Size: 32 bytes.
; information:L522 Bounded at +0150..+016F by the native call/return depth mask and next field+0170.
; Calls write before checking incremented depth; captured fish reach three entries.
RAM_CHARACTER_SLOT1_SCRIPT_STACK = $7EE150
RAM_CHARACTER_SLOT1_CAST_SPELL = $7EE170 ; Character - Casted spell information:L523.
RAM_CHARACTER_SLOT1_CAST_SPELL_LEVEL = $7EE171 ; Character - Casted spell level information:L524.
; Character - Current magic targets information:L525 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT1_CURRENT_MAGIC_TARGETS = $7EE172
; Character - Pending number request and palette selector; zero means none. C03B8A consumes and
; clears it; recovery uses D8, damage D0. information:L526.
RAM_CHARACTER_SLOT1_NUMBER_COLOR = $7EE175
; Character - Number of targets for spell information:L527.
RAM_CHARACTER_SLOT1_NUMBER_OF_TARGETS_FOR_SPELL = $7EE176
RAM_CHARACTER_SLOT1_MAGIC_TYPE = $7EE177 ; Character - Magic type information:L528.
; Character - Magic targets information:L529 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT1_MAGIC_TARGETS = $7EE178
; Character - Unsigned requested effect amount queued for display. Candy displays 100 even when HP
; clamping permits only 73 actual healing. Size: 2 bytes. information:L530 Little-endian extent
; inferred from adjacent fields and/or consuming loads/stores; see verification anchors for
; specifically checked fields.
RAM_CHARACTER_SLOT1_DISPLAYED_NUMBER = $7EE17B
; Character - 24-bit experience threshold copied from the separate level table (not +$19B or +$19C).
; Size: 3 bytes. information:L531 Little-endian extent inferred from adjacent fields and/or
; consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT1_EXPERIENCE_TO_NEXT_LEVEL = $7EE17D
; Character - Current entity/visual type; transformations can differ from original_character.
; Revival restores girl E5 to 81 after HP restoration. information:L532.
RAM_CHARACTER_SLOT1_GRAPHIC_ID = $7EE180
; Character - Zero-based level index; displayed level is this byte + 1. information:L540.
RAM_CHARACTER_SLOT1_LEVEL = $7EE181
; Character - Current HP Size: 2 bytes. information:L541 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; ACT2 session 06ac7ee03e72c3beff5e31f02322c1ed. Opcode 2F copies maximum to current HP for all
; three party slots; two-byte access confirmed by get-spear.act2.
RAM_CHARACTER_SLOT1_CURRENT_HP = $7EE182
; Character - Max HP Size: 2 bytes. information:L542 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; ACT2 session 06ac7ee03e72c3beff5e31f02322c1ed. Opcode 2F copies maximum to current HP for all
; three party slots; two-byte access confirmed by get-spear.act2.
RAM_CHARACTER_SLOT1_MAX_HP = $7EE184
; Character - Current MP information:L543 ACT2 session 06ac7ee03e72c3beff5e31f02322c1ed. Opcode 2F
; copies maximum to current MP for all three party slots; one-byte access confirmed by
; get-spear.act2.
RAM_CHARACTER_SLOT1_CURRENT_MP = $7EE186
; Character - Max MP information:L544 ACT2 session 06ac7ee03e72c3beff5e31f02322c1ed. Opcode 2F
; copies maximum to current MP for all three party slots; one-byte access confirmed by
; get-spear.act2.
RAM_CHARACTER_SLOT1_MAX_MP = $7EE187
RAM_CHARACTER_SLOT1_STRENGTH = $7EE188 ; Character - Strength information:L545.
RAM_CHARACTER_SLOT1_AGILITY = $7EE189 ; Character - Agility information:L546.
RAM_CHARACTER_SLOT1_CONSTITUTION = $7EE18A ; Character - Constitution information:L547.
RAM_CHARACTER_SLOT1_INTELLIGENCE = $7EE18B ; Character - Intelligence information:L548.
RAM_CHARACTER_SLOT1_WISDOM = $7EE18C ; Character - Wisdom information:L549.
; Character - Experience Size: 3 bytes. information:L550 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT1_EXPERIENCE = $7EE18D

; Character status - Low byte of character status word. information:L551 Status (2=Died or lost more
; than 1/4 of max HP, 4=Slow, 8=Tangled, 10=Sleep, 20=Freeze, 40=Petrify, 80=Confuse, 100=Stop,
; 200=Mini, 400=Barrel, 800=Transformed, 1000=Moogle, 2000=Poison, 4000=Burning, 8000=Dead).
RAM_CHARACTER_SLOT1_STATUS_FLAGS_1 = $7EE190
; Character status - High byte of character status word. information:L551 Status (2=Died or lost
; more than 1/4 of max HP, 4=Slow, 8=Tangled, 10=Sleep, 20=Freeze, 40=Petrify, 80=Confuse, 100=Stop,
; 200=Mini, 400=Barrel, 800=Transformed, 1000=Moogle, 2000=Poison, 4000=Burning, 8000=Dead).
RAM_CHARACTER_SLOT1_STATUS_FLAGS_2 = $7EE191

; Character - Monster type (1=Human, 2=Plant/fish, 4=Insect, 8=Animal/bird, 10=Lizard,
; 20=Evil/Zombie, 40=Ghost, 80=Dragon) information:L552.
RAM_CHARACTER_SLOT1_MONSTER_TYPE = $7EE192
RAM_CHARACTER_SLOT1_ELEMENT = $7EE193 ; Character - Element information:L553.
; Character - Monster type that your weapon is supposed to be effective against information:L554.
RAM_CHARACTER_SLOT1_WEAPON_EFFECTIVE_MONSTER_TYPES = $7EE194
RAM_CHARACTER_SLOT1_WEAPON_ELEMENT = $7EE195 ; Character - Weapon element information:L555.
; Character - Critical rate information:L556 Critical-rate byte at +$196; +$1AE is weapon
; enhancement / Moon Energy. The weapon-stat loader writes this from ROM weapon data; see
; MEMORY_MAP.md.
RAM_CHARACTER_SLOT1_CRITICAL_RATE = $7EE196
RAM_CHARACTER_SLOT1_HIT_RATE = $7EE197 ; Character - Hit rate information:L557.
RAM_CHARACTER_SLOT1_ATTACK_POWER = $7EE198 ; Character - Attack information:L558.
; Character - Status inflicted by weapon Size: 2 bytes. information:L559 Little-endian extent
; inferred from adjacent fields and/or consuming loads/stores; see verification anchors for
; specifically checked fields.
RAM_CHARACTER_SLOT1_WEAPON_INFLICTED_STATUS = $7EE199
; Character - Current attack/charge byte. F9 and an admitted FA copy a complete immediate byte
; (0..255); FB assigns the low script-variable nibble (0..15). These commands do not clamp it to
; current_weapon_level. information:L560.
RAM_CHARACTER_SLOT1_ATTACK_LEVEL = $7EE19B
; Character - Current weapon level information:L561.
RAM_CHARACTER_SLOT1_CURRENT_WEAPON_LEVEL = $7EE19C
; Character - Enhanced weapon uses left information:L562.
RAM_CHARACTER_SLOT1_ENHANCED_WEAPON_USES_LEFT = $7EE19D
; Character - Previous status Size: 2 bytes. information:L563 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT1_PREVIOUS_STATUS = $7EE19E
; Character - Things weapons are effective against that will make character weak information:L564.
RAM_CHARACTER_SLOT1_WEAPON_WEAKNESS_TYPES = $7EE1A0
; Character - Magic character is weak against information:L565.
RAM_CHARACTER_SLOT1_MAGIC_WEAKNESS_ELEMENTS = $7EE1A1
; Character - Things weapons are effective against that will make character strong information:L566.
RAM_CHARACTER_SLOT1_WEAPON_RESISTANCE_TYPES = $7EE1A2
; Character - Magic character is strong against information:L567.
RAM_CHARACTER_SLOT1_MAGIC_RESISTANCE_ELEMENTS = $7EE1A3
RAM_CHARACTER_SLOT1_EVASION_RATE = $7EE1A4 ; Character - Evade rate information:L568.
; Character - Defense Size: 2 bytes. information:L569 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; After the captured wristband equip, derived defense is $0015 (21); this is total actor defense,
; not the item contribution of 1.
RAM_CHARACTER_SLOT1_DEFENSE = $7EE1A5
RAM_CHARACTER_SLOT1_MAGIC_EVASION_RATE = $7EE1A7 ; Character - Magic evade rate information:L570.
; Character - Magic defense Size: 2 bytes. information:L571 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields. After the captured wristband equip, derived magic defense is $000D (13); wristband ROM
; magic-defense contribution is 3.
RAM_CHARACTER_SLOT1_MAGIC_DEFENSE = $7EE1A8
; Character - Status character is immune against Size: 2 bytes. information:L572 Little-endian
; extent inferred from adjacent fields and/or consuming loads/stores; see verification anchors for
; specifically checked fields.
RAM_CHARACTER_SLOT1_STATUS_IMMUNITY = $7EE1AA
; Character - Target information:L573 $C1138B clears the target to $FF, calls $C10A11, then retains
; a non-$FF result. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT1_TARGET = $7EE1AC
RAM_CHARACTER_SLOT1_MAGIC_TARGET = $7EE1AD ; Character - Magic target information:L574.
; Character - Weapon enhancement level in low nybble, moon energy counter in high nybble
; information:L575.
RAM_CHARACTER_SLOT1_WEAPON_ENHANCEMENT_AND_MOON_ENERGY = $7EE1AE
RAM_CHARACTER_SLOT1_SOUND_PLAYED = $7EE1AF ; Character - Sound played information:L576.
; Character - Stat enhancements (1=Defense up, 2=Defense down, 4=Evade up, 8=Evade down, 16=Hit up,
; 32=Hit down, 64=Attack up, 128=Attack down) information:L577.
RAM_CHARACTER_SLOT1_STAT_ENHANCEMENTS = $7EE1B0
; Character - Status 2 (1=Falling asleep, 2=Can't be thrown, 4=Remedy cast, 8=Hit with spell while
; dead, 10=Shield, 20=On jump tile, 40=Reflect, 80=Chest) information:L578.
RAM_CHARACTER_SLOT1_SECONDARY_STATUS_FLAGS = $7EE1B1
; Character - Slow, tangled, sleep, freeze, petrify timer information:L579.
RAM_CHARACTER_SLOT1_SLOW_TANGLE_SLEEP_FREEZE_PETRIFY_TIMER = $7EE1B2
RAM_CHARACTER_SLOT1_SILENCE_STOP_TIMER = $7EE1B3 ; Character - Silence, stop timer information:L580.
RAM_CHARACTER_SLOT1_HURT_TIMER = $7EE1B4 ; Character - Hurt timer information:L581.
; Character - Transform, moogle timer information:L582.
RAM_CHARACTER_SLOT1_TRANSFORM_MOOGLE_TIMER = $7EE1B5
; Character - Poison, burning timer information:L583.
RAM_CHARACTER_SLOT1_POISON_BURNING_TIMER = $7EE1B6
RAM_CHARACTER_SLOT1_ATTACK_TIMER = $7EE1B7 ; Character - Attack timer information:L584.
RAM_CHARACTER_SLOT1_REFLECT_USES = $7EE1B8 ; Character - Reflect uses left information:L585.
RAM_CHARACTER_SLOT1_MAIN_TIMER = $7EE1B9 ; Character - Main timer information:L586.
RAM_CHARACTER_SLOT1_HIT_RATE_TIMER = $7EE1BA ; Character - Hit rate timer information:L587.
RAM_CHARACTER_SLOT1_EVADE_RATE_TIMER = $7EE1BB ; Character - Evade rate timer information:L588.
RAM_CHARACTER_SLOT1_DEFENSE_TIMER = $7EE1BC ; Character - Defense timer information:L589.
; Character - Shield energy Size: 2 bytes. information:L590 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT1_SHIELD_ENERGY = $7EE1BD
RAM_CHARACTER_SLOT1_SHIELD_DEFENSE = $7EE1BF ; Character - Shield defense information:L591.
; Character - Packed levels: high nibble glove, low nibble sword. information:L427-L629; som.md RAM
; table; PlayerStats view.
RAM_CHARACTER_SLOT1_GLOVE_SWORD_LEVELS = $7EE1C0
; Character - Packed levels: high nibble axe, low nibble spear. information:L427-L629; som.md RAM
; table; PlayerStats view.
RAM_CHARACTER_SLOT1_AXE_SPEAR_LEVELS = $7EE1C1
; Character - Packed levels: high nibble whip, low nibble bow. information:L427-L629; som.md RAM
; table; PlayerStats view.
RAM_CHARACTER_SLOT1_WHIP_BOW_LEVELS = $7EE1C2
; Character - Packed levels: high nibble boomerang, low nibble javelin. information:L427-L629;
; som.md RAM table; PlayerStats view.
RAM_CHARACTER_SLOT1_BOOMERANG_JAVELIN_LEVELS = $7EE1C3
; Character - Packed levels: high nibble gnome, low nibble undine. information:L427-L629; som.md RAM
; table; PlayerStats view.
RAM_CHARACTER_SLOT1_GNOME_UNDINE_LEVELS = $7EE1C4
; Character - Packed levels: high nibble salamando, low nibble sylphid. information:L427-L629;
; som.md RAM table; PlayerStats view.
RAM_CHARACTER_SLOT1_SALAMANDO_SYLPHID_LEVELS = $7EE1C5
; Character - Packed levels: high nibble luna, low nibble dryad. information:L427-L629; som.md RAM
; table; PlayerStats view.
RAM_CHARACTER_SLOT1_LUNA_DRYAD_LEVELS = $7EE1C6
; Character - Packed levels: high nibble shade, low nibble lumina. information:L427-L629; som.md RAM
; table; PlayerStats view.
RAM_CHARACTER_SLOT1_SHADE_LUMINA_LEVELS = $7EE1C7
; Character - Gnome spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_GNOME_SPELLS_LEARNED = $7EE1C8
; Character - Learned-Undine spell bit mask in the player-only actor view. Undine scene ends with 00
; for slot 1; individual spell/menu ID mapping is not exercised. information:L427-L629; som.md RAM
; table; PlayerStats view. Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_UNDINE_SPELLS_LEARNED = $7EE1C9
; Character - Salamando spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_SALAMANDO_SPELLS_LEARNED = $7EE1CA
; Character - Sylphid spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_SYLPHID_SPELLS_LEARNED = $7EE1CB
; Character - Luna spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_LUNA_SPELLS_LEARNED = $7EE1CC
; Character - Dryad spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_DRYAD_SPELLS_LEARNED = $7EE1CD
; Character - Shade spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_SHADE_SPELLS_LEARNED = $7EE1CE
; Character - Lumina spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_LUMINA_SPELLS_LEARNED = $7EE1CF
; Character - Glove proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_GLOVE_PROFICIENCY = $7EE1D0
; Character - Sword proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_SWORD_PROFICIENCY = $7EE1D1
; Character - Axe proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_AXE_PROFICIENCY = $7EE1D2
; Character - Spear proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_SPEAR_PROFICIENCY = $7EE1D3
; Character - Whip proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_WHIP_PROFICIENCY = $7EE1D4
; Character - Bow proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_BOW_PROFICIENCY = $7EE1D5
; Character - Boomerang proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_BOOMERANG_PROFICIENCY = $7EE1D6
; Character - Javelin proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_JAVELIN_PROFICIENCY = $7EE1D7
; Character - Gnome proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_GNOME_PROFICIENCY = $7EE1D8
; Character - Player-only Undine proficiency byte, updated once on first-target application
; independently of character experience. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_UNDINE_PROFICIENCY = $7EE1D9
; Character - Salamando proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_SALAMANDO_PROFICIENCY = $7EE1DA
; Character - Sylphid proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_SYLPHID_PROFICIENCY = $7EE1DB
; Character - Luna proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_LUNA_PROFICIENCY = $7EE1DC
; Character - Dryad proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_DRYAD_PROFICIENCY = $7EE1DD
; Character - Shade proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_SHADE_PROFICIENCY = $7EE1DE
; Character - Lumina proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT1_LUMINA_PROFICIENCY = $7EE1DF
RAM_CHARACTER_SLOT1_HEAD_ARMOR = $7EE1E0 ; Character - Head armor information:L606.
RAM_CHARACTER_SLOT1_BODY_ARMOR = $7EE1E1 ; Character - Body armor information:L607.
; Character - Hand armor information:L608 C07AAB writes global armor ID $3E (wristband); inventory
; owner bit $40 is excluded from the actor equipment field.
RAM_CHARACTER_SLOT1_ARM_ARMOR = $7EE1E2
RAM_CHARACTER_SLOT1_WEAPON = $7EE1E3 ; Character - Weapon information:L609.
RAM_CHARACTER_SLOT1_WEAPON_TYPE = $7EE1E4 ; Character - Weapon type information:L610.
RAM_CHARACTER_SLOT1_HURT_ACTION = $7EE1E5 ; Character - Hurt action information:L611.
RAM_CHARACTER_SLOT1_MANA_POWER = $7EE1E6 ; Character - Mana power information:L612.
; Character - Saved ordinary actor type used to restore status appearance at C8E58F; girl retains 81
; while current type is E5. information:L613.
RAM_CHARACTER_SLOT1_ORIGINAL_CHARACTER = $7EE1E7
RAM_CHARACTER_SLOT1_WEAPON_1 = $7EE1E8 ; Character - Weapon 1 information:L614.
RAM_CHARACTER_SLOT1_WEAPON_2 = $7EE1E9 ; Character - Weapon 2 information:L615.
RAM_CHARACTER_SLOT1_LAST_ATTACKER = $7EE1EC ; Character - Last attacker information:L616.
; Character - Recovery byte. A nonzero value makes actor script FA skip the explicit attack queue
; while preserving charge and action. Its writers and decrementers determine the timing domain.
; information:L617.
RAM_CHARACTER_SLOT1_POWER_GAUGE = $7EE1ED
; Character - Previous status Size: 2 bytes. information:L618 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT1_PREVIOUS_STATUS_FOR_UPDATE = $7EE1EE
RAM_CHARACTER_SLOT1_ATTACKER = $7EE1F0 ; Character - Attacker information:L619.
; Character - HP Damage Size: 2 bytes. information:L620 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT1_PENDING_HP_DAMAGE = $7EE1F1
; Character - Queued unsigned HP recovery, applied later and clamped to max HP. Cup of Wishes also
; sets current HP immediately, then queues max HP for the later display path. Size: 2 bytes.
; information:L621 Little-endian extent inferred from adjacent fields and/or consuming loads/stores;
; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT1_PENDING_HP_RECOVERY = $7EE1F3
; Character - MP Damage information:L622 C0/411C subtracts +$1F5 from MP; C0/40DE adds +$1F6.
; Corrects the reversed labels in som.md.
RAM_CHARACTER_SLOT1_PENDING_MP_DAMAGE = $7EE1F5
; Character - MP Heal information:L623 C0/411C subtracts +$1F5 from MP; C0/40DE adds +$1F6. Corrects
; the reversed labels in som.md.
RAM_CHARACTER_SLOT1_PENDING_MP_RECOVERY = $7EE1F6
; Character - Status inflict rate information:L624.
RAM_CHARACTER_SLOT1_STATUS_INFLICT_RATE = $7EE1F7
; Character - Actor update request bits; C8E59F sets bit 01 when restoring a changed visual type
; (revival girl E5 to 81). information:L625.
RAM_CHARACTER_SLOT1_UPDATE_FLAGS = $7EE1FA
; Character - Character flags (1=Shadow, 2=Frozen, 4=Opening chest, 8=Interrupted, 10=Inanimate,
; 20=NPC, 40=Boss, 80=Player) information:L626.
RAM_CHARACTER_SLOT1_CHARACTER_FLAGS = $7EE1FB
RAM_CHARACTER_SLOT1_PAUSE_TIMER = $7EE1FC ; Character - Pause timer information:L627.
; Character - Enemy black magic strength information:L628.
RAM_CHARACTER_SLOT1_ENEMY_BLACK_MAGIC_STRENGTH = $7EE1FD
; Character - Enemy white magic strength information:L629.
RAM_CHARACTER_SLOT1_ENEMY_WHITE_MAGIC_STRENGTH = $7EE1FE
; Character - Girl actor presence: 0 is absent; recruitment command 2B 01 writes 1 after naming/stat
; initialization. HUD selection also excludes negative presence values. information:L428 name-girl
; observes 0 before recruitment and 1 afterward. ScriptCmd2B_ActivatePartyCharacter writes word 0001
; at 7EE200, also clearing unnamed +1; the byte identity remains size 1. Naming/stat initialization
; alone leaves presence zero.
RAM_CHARACTER_SLOT2_PRESENT = $7EE200
; Character - X position Size: 2 bytes. information:L429 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT2_X_POSITION = $7EE202
; Character - Y position Size: 2 bytes. information:L430 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT2_Y_POSITION = $7EE204
RAM_CHARACTER_SLOT2_X_SPEED = $7EE206 ; Character - X speed information:L431.
RAM_CHARACTER_SLOT2_Y_SPEED = $7EE207 ; Character - Y speed information:L432.
RAM_CHARACTER_SLOT2_Z_SPEED = $7EE208 ; Character - Z speed information:L433.
RAM_CHARACTER_SLOT2_ACTION_TIMER = $7EE20A ; Character - Action timer information:L434.
RAM_CHARACTER_SLOT2_FLOOR = $7EE20B ; Character - Floor information:L435.
RAM_CHARACTER_SLOT2_DISPLAY_FLAGS = $7EE20E ; Character - Display flags information:L436.
RAM_CHARACTER_SLOT2_DIRECTION = $7EE210 ; Character - Direction information:L437.
RAM_CHARACTER_SLOT2_ACTION = $7EE211 ; Character - Action information:L438.
RAM_CHARACTER_SLOT2_ANIMATION_TIMER = $7EE212 ; Character - Animation timer information:L439.
RAM_CHARACTER_SLOT2_SECOND_DIRECTION = $7EE213 ; Character - Second direction information:L440.
; Character - Animation pointer Size: 2 bytes. information:L441 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT2_ANIMATION_POINTER = $7EE216
; Character - Animation start Size: 2 bytes. information:L442 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT2_ANIMATION_START = $7EE218
RAM_CHARACTER_SLOT2_CHARGE_COUNTER = $7EE21A ; Character - Charge counter information:L443.
RAM_CHARACTER_SLOT2_CHARGE_LEVEL = $7EE21B ; Character - Charge level information:L444.
; Character - 20=Manual attack, 40=Performing other action, 80=CPU attack. Scripted single action
; assigns $40; looping command $34 replaces it with $30. Other contexts retain their existing flag
; interpretations. information:L445 Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT2_ACTION_FLAGS = $7EE21C
RAM_CHARACTER_SLOT2_BUTTONS_PRESSED = $7EE21D ; Character - Buttons pressed information:L446.
RAM_CHARACTER_SLOT2_CHARGE_TIMER = $7EE21F ; Character - Charge timer information:L447.
; Character - X on screen Size: 2 bytes. information:L448 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT2_X_ON_SCREEN = $7EE220
; Character - Y on screen Size: 2 bytes. information:L449 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT2_Y_ON_SCREEN = $7EE222
; Character - Frame number Size: 2 bytes. information:L450 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT2_FRAME_NUMBER = $7EE226
; Character - Frame table Size: 2 bytes. information:L451 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT2_FRAME_TABLE = $7EE22A
RAM_CHARACTER_SLOT2_CONTROLLING_PLAYER = $7EE22C ; Character - Controlling player information:L452.
RAM_CHARACTER_SLOT2_CRASH_TIMER = $7EE22D ; Character - Crash timer information:L453.
; Character - 0=Turn south or east, 1=Turn up or north information:L454.
RAM_CHARACTER_SLOT2_FOLLOW_TURN_STATE = $7EE22E
RAM_CHARACTER_SLOT2_PREVIOUS_DIRECTION = $7EE230 ; Character - Previous direction information:L455.
RAM_CHARACTER_SLOT2_PREVIOUS_ACTION = $7EE231 ; Character - Previous action information:L456.
RAM_CHARACTER_SLOT2_ROOM_RECORD_INDEX = $7EE234 ; Character - Index in room information:L457.
RAM_CHARACTER_SLOT2_SHAKE_COUNTER = $7EE239 ; Character - Shake counter information:L458.
; Character - Script Size: 2 bytes. information:L459 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT2_SCRIPT = $7EE23E
; Character - Animation override frame information:L460.
RAM_CHARACTER_SLOT2_ANIMATION_OVERRIDE_FRAME = $7EE240
RAM_CHARACTER_SLOT2_ANIMATION_OVERRIDE = $7EE241 ; Character - Animation override information:L461.
; Character - Script action/movement completion latch. Commands $31/$32 set it; $34 clears it so
; indefinite poses do not block the $08 wait. information:L462 Actor-relative field, e.g. boy
; $7EE042 and girl-as-NPC $7EE642. Do not interpret busy=0 as no animation. Observed in both rescue
; ACT2 captures.
RAM_CHARACTER_SLOT2_BUSY_FLAG = $7EE242
RAM_CHARACTER_SLOT2_FROM_ROOM_DATA = $7EE243 ; Character - Set if from room data information:L463.
RAM_CHARACTER_SLOT2_NPC_FLAGS = $7EE244 ; Character - NPC flags information:L464.
RAM_CHARACTER_SLOT2_Z_POSITION = $7EE245 ; Character - Z position information:L465.
RAM_CHARACTER_SLOT2_NEARBY_CHARACTERS = $7EE24E ; Character - Characters near information:L466.
; Character - Saved five-color effect/number palette selector; recovery numbers use base D8, then
; phases D8..DF. information:L467.
RAM_CHARACTER_SLOT2_MAGIC_PALETTE = $7EE24F
; Character - X distance from man information:L468.
RAM_CHARACTER_SLOT2_X_DISTANCE_FROM_MAN = $7EE250
; Character - Y distance from man information:L469.
RAM_CHARACTER_SLOT2_Y_DISTANCE_FROM_MAN = $7EE251
RAM_CHARACTER_SLOT2_DIRECTION_OF_MAN = $7EE252 ; Character - Direction of man information:L470.
; Character - X distance from woman information:L471.
RAM_CHARACTER_SLOT2_X_DISTANCE_FROM_WOMAN = $7EE253
; Character - Y distance from woman information:L472.
RAM_CHARACTER_SLOT2_Y_DISTANCE_FROM_WOMAN = $7EE254
RAM_CHARACTER_SLOT2_DIRECTION_OF_WOMAN = $7EE255 ; Character - Direction of woman information:L473.
; Character - X distance from sprite information:L474.
RAM_CHARACTER_SLOT2_X_DISTANCE_FROM_SPRITE = $7EE256
; Character - Y distance from sprite information:L475.
RAM_CHARACTER_SLOT2_Y_DISTANCE_FROM_SPRITE = $7EE257
; Character - Direction of sprite information:L476.
RAM_CHARACTER_SLOT2_DIRECTION_OF_SPRITE = $7EE258
; Character - Characters attacking this character information:L477.
RAM_CHARACTER_SLOT2_INCOMING_ATTACKERS = $7EE259
; Character - Characters attacked by this character information:L478.
RAM_CHARACTER_SLOT2_ATTACKED_CHARACTERS = $7EE25A
RAM_CHARACTER_SLOT2_ANIMATION_NESTED = $7EE25D ; Character - Animation nested information:L479.
; Character - Animation return address Size: 2 bytes. information:L480 Little-endian extent inferred
; from adjacent fields and/or consuming loads/stores; see verification anchors for specifically
; checked fields.
RAM_CHARACTER_SLOT2_ANIMATION_RETURN_ADDRESS = $7EE25E
; Character - Secondary overlay mode: C0 during item animation, 40 during floating numbers; cleared
; on completion. information:L481.
RAM_CHARACTER_SLOT2_OVERLAY = $7EE260
; Character - Historical name; secondary/projectile occupancy state. Floating-number lifetime is
; controlled by overlay at +60, not this byte. information:L482.
RAM_CHARACTER_SLOT2_NUMBER_ACTIVE = $7EE261
RAM_CHARACTER_SLOT2_AI_TIMER = $7EE262 ; Character - AI timer information:L483.
; Character - Bit 0=Running, High nibble=Recover wait counter information:L484.
RAM_CHARACTER_SLOT2_AI_RUNNING_AND_RECOVERY = $7EE263
; Character - AI waits until action done information:L485.
RAM_CHARACTER_SLOT2_AI_WAIT_FOR_ACTION = $7EE264
; Character - 16-bit bank-D1 animation-table pointer for current weapon/special actions. Size: 2
; bytes. information:L486 Width proved by C0F56F's 16-bit ADC and goblin pointer construction.
RAM_CHARACTER_SLOT2_ANIMATION_TABLE_FOR_CURRENT_WEAPON = $7EE265
RAM_CHARACTER_SLOT2_AI_MOVING = $7EE267 ; Character - AI moving information:L487.
; Character - Current weapon type information:L488.
RAM_CHARACTER_SLOT2_CURRENT_WEAPON_TYPE = $7EE268
RAM_CHARACTER_SLOT2_WEAPON_PALETTE = $7EE269 ; Character - Weapon palette information:L489.
; Character - Secondary frame-table near pointer in bank D3; item effects replace it with the item
; descriptor's frame_table. Size: 2 bytes. information:L490 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT2_WEAPON_DATA = $7EE26A
; Character - Bank-$7E pointer to secondary graphics source-word list, used for
; weapons/overlays/number graphics. Size: 2 bytes. information:L491 Corrected the former one-byte
; extent. LDY at $C0F240 and $C1852D reads a word. Captured examples: boy $0C60; combat actor
; offsets $0600/$0800/$0A00 use $0D60/$0DB0/$0E00. $C0F29E and related paths write tile source words
; through Y; DMA loads the resulting lists. Narrowly renaming it weapon-only would omit number use.
; Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT2_SECONDARY_GRAPHICS_DMA_LIST = $7EE26C
; Character - Bank-$7E pointer to the actor body's graphics source-word list. Size: 2 bytes. $C0F650
; loads this word into Y, and $C0F67C writes a source word through Y. Combat slots use
; $0E60/$0EC0/$0F20; noncombat NPCs use $0E60 through $0F60 in $20-byte steps. Observed in both
; rescue ACT2 captures.
RAM_CHARACTER_SLOT2_BODY_GRAPHICS_DMA_LIST = $7EE26E
; Character - Animation table 1 Size: 2 bytes. information:L492 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT2_ANIMATION_TABLE_1 = $7EE275
; Character - Animation table 2 Size: 2 bytes. information:L493 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT2_ANIMATION_TABLE_2 = $7EE277
RAM_CHARACTER_SLOT2_EQUIP_WEAPON_SOUND = $7EE27F ; Character - Equip weapon sound information:L494.
; Character - Body graphics source bank used in DMA A1B registers, not a byte-count field.
; information:L495 Captured NMI reads include boy $D5 and actor slot $0800 $D8. The word load masks
; with $00FF before combining with $2000 for A1B/DAS writes. The former graphics_source_bank
; description at +$83 belonged here; +$83 is the separate body group count. Observed in both rescue
; ACT2 captures.
RAM_CHARACTER_SLOT2_GRAPHICS_SOURCE_BANK = $7EE282
; Character - Count of body graphics groups from the frame descriptor's low nibble; four source
; words per group. information:L496 $C0F661 stores the count, and the NMI upload path consumes it
; with an 8-bit X counter. Word loads also fetch the adjacent secondary count; that does not make
; this a word variable. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT2_BODY_GRAPHICS_TILE_GROUP_COUNT = $7EE283
; Character - Secondary graphics group count read by the weapon/overlay DMA path; this is not a byte
; length. information:L497 $C0F25C writes the frame descriptor's low nibble. $C19FAA/$C1A3B0/$C1A7B6
; use it to select upload work. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT2_SECONDARY_GRAPHICS_TILE_GROUP_COUNT = $7EE284
RAM_CHARACTER_SLOT2_AUTOMATIC_CHARGE = $7EE285 ; Character - Automatic charge information:L498.
; Character - Base tile/attribute word used to build secondary OAM entries. Size: 2 bytes. Combat
; actor offsets $0600/$0800/$0A00 receive $08C8/$08EC/$0920 XOR the page selector at $98. $C0F30E
; reads the word before tile/attribute assembly. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT2_SECONDARY_OAM_TILE_ATTRIBUTES_BASE = $7EE286
RAM_CHARACTER_SLOT2_SIZE_FLAGS = $7EE289 ; Character - Size information:L499.
; Character - Base tile/attribute word used to build actor-body OAM entries. Size: 2 bytes. Combat
; values $0A40/$0C68/$0EA0 are XORed with $98. $C0F6CD loads the word; its bytes contribute to the
; staged OAM tile/attribute bytes at actor +$92/+$93. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT2_BODY_OAM_TILE_ATTRIBUTES_BASE = $7EE28A
; Character - Saved player (when stopped, burning, petrified, frozen) information:L500.
RAM_CHARACTER_SLOT2_SAVED_PLAYER = $7EE28C
; Character - Weapon rectangle information:L501 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT2_WEAPON_RECTANGLE = $7EE2C0
; Character - Exclusion rectangle information:L502 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT2_EXCLUSION_RECTANGLE = $7EE2C8
; Character - Hit rectangle information:L503 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT2_HIT_RECTANGLE = $7EE2CC
; Character - Palette offset Size: 2 bytes. information:L504 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT2_PALETTE_OFFSET = $7EE2F8
; Character - Weapon palette offset Size: 2 bytes. information:L505 Little-endian extent inferred
; from adjacent fields and/or consuming loads/stores; see verification anchors for specifically
; checked fields.
RAM_CHARACTER_SLOT2_WEAPON_PALETTE_OFFSET = $7EE2FA
; Character - Secondary/item animation near pointer in bank D1; independent of event and
; actor-script pointers. Size: 2 bytes. information:L506 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT2_SPELL_ANIMATION_POINTER = $7EE2FC
; Character - Palette variables information:L507 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT2_PALETTE_VARIABLES = $7EE300
; Character - Weapon palette variables information:L508 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT2_WEAPON_PALETTE_VARIABLES = $7EE304
; Character - Spell character is hit by information:L509.
RAM_CHARACTER_SLOT2_INCOMING_SPELL = $7EE30A
; Character - Level of spell character is hit by information:L510.
RAM_CHARACTER_SLOT2_INCOMING_SPELL_LEVEL = $7EE30B
; Character - Spell variables information:L511 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT2_SPELL_VARIABLES = $7EE310
; Character - Script action information:L512 $C11E02 assigns $40 before loading the following script
; parameter. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT2_SCRIPT_ACTION = $7EE340
; Character - Script parameter 1 information:L513 $C11E0A reads $D04F16 indexed by script_address;
; $C11E0E stores that byte here. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT2_SCRIPT_PARAMETER_1 = $7EE341
RAM_CHARACTER_SLOT2_SCRIPT_PARAMETER_2 = $7EE342 ; Character - Script parameter 2 information:L514.
RAM_CHARACTER_SLOT2_SCRIPT_PARAMETER_3 = $7EE343 ; Character - Script parameter 3 information:L515.
; Character - Script address Size: 2 bytes. information:L516 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields. Word offset into actor AI bytecode based at $D04F16 in the $C11E02 consumer; not a
; complete CPU address. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT2_SCRIPT_ADDRESS = $7EE344
; Character - Script variables (4x4 bits) Size: 2 bytes. information:L517 Little-endian extent
; inferred from adjacent fields and/or consuming loads/stores; see verification anchors for
; specifically checked fields.
RAM_CHARACTER_SLOT2_SCRIPT_VARIABLES = $7EE346
; Character - Saved X on screen Size: 2 bytes. information:L518 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT2_SAVED_X_ON_SCREEN = $7EE348
; Character - Saved Y on screen Size: 2 bytes. information:L519 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT2_SAVED_Y_ON_SCREEN = $7EE34A
; Character - 1=Autocharging, 2=All characters healthy and leader running information:L520.
RAM_CHARACTER_SLOT2_AI_CHARGE_AND_FOLLOW_FLAGS = $7EE34C
RAM_CHARACTER_SLOT2_SCRIPT_STACK_DEPTH = $7EE34F ; Character - Script stack depth information:L521.
; Character - Actor-owned sixteen-word return stack; indices are relative to D04F15. Size: 32 bytes.
; information:L522 Bounded at +0150..+016F by the native call/return depth mask and next field+0170.
; Calls write before checking incremented depth; captured fish reach three entries.
RAM_CHARACTER_SLOT2_SCRIPT_STACK = $7EE350
RAM_CHARACTER_SLOT2_CAST_SPELL = $7EE370 ; Character - Casted spell information:L523.
RAM_CHARACTER_SLOT2_CAST_SPELL_LEVEL = $7EE371 ; Character - Casted spell level information:L524.
; Character - Current magic targets information:L525 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT2_CURRENT_MAGIC_TARGETS = $7EE372
; Character - Pending number request and palette selector; zero means none. C03B8A consumes and
; clears it; recovery uses D8, damage D0. information:L526.
RAM_CHARACTER_SLOT2_NUMBER_COLOR = $7EE375
; Character - Number of targets for spell information:L527.
RAM_CHARACTER_SLOT2_NUMBER_OF_TARGETS_FOR_SPELL = $7EE376
RAM_CHARACTER_SLOT2_MAGIC_TYPE = $7EE377 ; Character - Magic type information:L528.
; Character - Magic targets information:L529 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT2_MAGIC_TARGETS = $7EE378
; Character - Unsigned requested effect amount queued for display. Candy displays 100 even when HP
; clamping permits only 73 actual healing. Size: 2 bytes. information:L530 Little-endian extent
; inferred from adjacent fields and/or consuming loads/stores; see verification anchors for
; specifically checked fields.
RAM_CHARACTER_SLOT2_DISPLAYED_NUMBER = $7EE37B
; Character - 24-bit experience threshold copied from the separate level table (not +$19B or +$19C).
; Size: 3 bytes. information:L531 Little-endian extent inferred from adjacent fields and/or
; consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT2_EXPERIENCE_TO_NEXT_LEVEL = $7EE37D
; Character - Current entity/visual type; transformations can differ from original_character.
; Revival restores girl E5 to 81 after HP restoration. information:L532.
RAM_CHARACTER_SLOT2_GRAPHIC_ID = $7EE380
; Character - Zero-based level index; displayed level is this byte + 1. information:L540.
RAM_CHARACTER_SLOT2_LEVEL = $7EE381
; Character - Current HP Size: 2 bytes. information:L541 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; ACT2 session 06ac7ee03e72c3beff5e31f02322c1ed. Opcode 2F copies maximum to current HP for all
; three party slots; two-byte access confirmed by get-spear.act2.
RAM_CHARACTER_SLOT2_CURRENT_HP = $7EE382
; Character - Max HP Size: 2 bytes. information:L542 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; ACT2 session 06ac7ee03e72c3beff5e31f02322c1ed. Opcode 2F copies maximum to current HP for all
; three party slots; two-byte access confirmed by get-spear.act2.
RAM_CHARACTER_SLOT2_MAX_HP = $7EE384
; Character - Current MP information:L543 ACT2 session 06ac7ee03e72c3beff5e31f02322c1ed. Opcode 2F
; copies maximum to current MP for all three party slots; one-byte access confirmed by
; get-spear.act2.
RAM_CHARACTER_SLOT2_CURRENT_MP = $7EE386
; Character - Max MP information:L544 ACT2 session 06ac7ee03e72c3beff5e31f02322c1ed. Opcode 2F
; copies maximum to current MP for all three party slots; one-byte access confirmed by
; get-spear.act2.
RAM_CHARACTER_SLOT2_MAX_MP = $7EE387
RAM_CHARACTER_SLOT2_STRENGTH = $7EE388 ; Character - Strength information:L545.
RAM_CHARACTER_SLOT2_AGILITY = $7EE389 ; Character - Agility information:L546.
RAM_CHARACTER_SLOT2_CONSTITUTION = $7EE38A ; Character - Constitution information:L547.
RAM_CHARACTER_SLOT2_INTELLIGENCE = $7EE38B ; Character - Intelligence information:L548.
RAM_CHARACTER_SLOT2_WISDOM = $7EE38C ; Character - Wisdom information:L549.
; Character - Experience Size: 3 bytes. information:L550 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT2_EXPERIENCE = $7EE38D

; Character status - Low byte of character status word. information:L551 Status (2=Died or lost more
; than 1/4 of max HP, 4=Slow, 8=Tangled, 10=Sleep, 20=Freeze, 40=Petrify, 80=Confuse, 100=Stop,
; 200=Mini, 400=Barrel, 800=Transformed, 1000=Moogle, 2000=Poison, 4000=Burning, 8000=Dead).
RAM_CHARACTER_SLOT2_STATUS_FLAGS_1 = $7EE390
; Character status - High byte of character status word. information:L551 Status (2=Died or lost
; more than 1/4 of max HP, 4=Slow, 8=Tangled, 10=Sleep, 20=Freeze, 40=Petrify, 80=Confuse, 100=Stop,
; 200=Mini, 400=Barrel, 800=Transformed, 1000=Moogle, 2000=Poison, 4000=Burning, 8000=Dead).
RAM_CHARACTER_SLOT2_STATUS_FLAGS_2 = $7EE391

; Character - Monster type (1=Human, 2=Plant/fish, 4=Insect, 8=Animal/bird, 10=Lizard,
; 20=Evil/Zombie, 40=Ghost, 80=Dragon) information:L552.
RAM_CHARACTER_SLOT2_MONSTER_TYPE = $7EE392
RAM_CHARACTER_SLOT2_ELEMENT = $7EE393 ; Character - Element information:L553.
; Character - Monster type that your weapon is supposed to be effective against information:L554.
RAM_CHARACTER_SLOT2_WEAPON_EFFECTIVE_MONSTER_TYPES = $7EE394
RAM_CHARACTER_SLOT2_WEAPON_ELEMENT = $7EE395 ; Character - Weapon element information:L555.
; Character - Critical rate information:L556 Critical-rate byte at +$196; +$1AE is weapon
; enhancement / Moon Energy. The weapon-stat loader writes this from ROM weapon data; see
; MEMORY_MAP.md.
RAM_CHARACTER_SLOT2_CRITICAL_RATE = $7EE396
RAM_CHARACTER_SLOT2_HIT_RATE = $7EE397 ; Character - Hit rate information:L557.
RAM_CHARACTER_SLOT2_ATTACK_POWER = $7EE398 ; Character - Attack information:L558.
; Character - Status inflicted by weapon Size: 2 bytes. information:L559 Little-endian extent
; inferred from adjacent fields and/or consuming loads/stores; see verification anchors for
; specifically checked fields.
RAM_CHARACTER_SLOT2_WEAPON_INFLICTED_STATUS = $7EE399
; Character - Current attack/charge byte. F9 and an admitted FA copy a complete immediate byte
; (0..255); FB assigns the low script-variable nibble (0..15). These commands do not clamp it to
; current_weapon_level. information:L560.
RAM_CHARACTER_SLOT2_ATTACK_LEVEL = $7EE39B
; Character - Current weapon level information:L561.
RAM_CHARACTER_SLOT2_CURRENT_WEAPON_LEVEL = $7EE39C
; Character - Enhanced weapon uses left information:L562.
RAM_CHARACTER_SLOT2_ENHANCED_WEAPON_USES_LEFT = $7EE39D
; Character - Previous status Size: 2 bytes. information:L563 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT2_PREVIOUS_STATUS = $7EE39E
; Character - Things weapons are effective against that will make character weak information:L564.
RAM_CHARACTER_SLOT2_WEAPON_WEAKNESS_TYPES = $7EE3A0
; Character - Magic character is weak against information:L565.
RAM_CHARACTER_SLOT2_MAGIC_WEAKNESS_ELEMENTS = $7EE3A1
; Character - Things weapons are effective against that will make character strong information:L566.
RAM_CHARACTER_SLOT2_WEAPON_RESISTANCE_TYPES = $7EE3A2
; Character - Magic character is strong against information:L567.
RAM_CHARACTER_SLOT2_MAGIC_RESISTANCE_ELEMENTS = $7EE3A3
RAM_CHARACTER_SLOT2_EVASION_RATE = $7EE3A4 ; Character - Evade rate information:L568.
; Character - Defense Size: 2 bytes. information:L569 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT2_DEFENSE = $7EE3A5
RAM_CHARACTER_SLOT2_MAGIC_EVASION_RATE = $7EE3A7 ; Character - Magic evade rate information:L570.
; Character - Magic defense Size: 2 bytes. information:L571 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT2_MAGIC_DEFENSE = $7EE3A8
; Character - Status character is immune against Size: 2 bytes. information:L572 Little-endian
; extent inferred from adjacent fields and/or consuming loads/stores; see verification anchors for
; specifically checked fields.
RAM_CHARACTER_SLOT2_STATUS_IMMUNITY = $7EE3AA
; Character - Target information:L573 $C1138B clears the target to $FF, calls $C10A11, then retains
; a non-$FF result. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT2_TARGET = $7EE3AC
RAM_CHARACTER_SLOT2_MAGIC_TARGET = $7EE3AD ; Character - Magic target information:L574.
; Character - Weapon enhancement level in low nybble, moon energy counter in high nybble
; information:L575.
RAM_CHARACTER_SLOT2_WEAPON_ENHANCEMENT_AND_MOON_ENERGY = $7EE3AE
RAM_CHARACTER_SLOT2_SOUND_PLAYED = $7EE3AF ; Character - Sound played information:L576.
; Character - Stat enhancements (1=Defense up, 2=Defense down, 4=Evade up, 8=Evade down, 16=Hit up,
; 32=Hit down, 64=Attack up, 128=Attack down) information:L577.
RAM_CHARACTER_SLOT2_STAT_ENHANCEMENTS = $7EE3B0
; Character - Status 2 (1=Falling asleep, 2=Can't be thrown, 4=Remedy cast, 8=Hit with spell while
; dead, 10=Shield, 20=On jump tile, 40=Reflect, 80=Chest) information:L578.
RAM_CHARACTER_SLOT2_SECONDARY_STATUS_FLAGS = $7EE3B1
; Character - Slow, tangled, sleep, freeze, petrify timer information:L579.
RAM_CHARACTER_SLOT2_SLOW_TANGLE_SLEEP_FREEZE_PETRIFY_TIMER = $7EE3B2
RAM_CHARACTER_SLOT2_SILENCE_STOP_TIMER = $7EE3B3 ; Character - Silence, stop timer information:L580.
RAM_CHARACTER_SLOT2_HURT_TIMER = $7EE3B4 ; Character - Hurt timer information:L581.
; Character - Transform, moogle timer information:L582.
RAM_CHARACTER_SLOT2_TRANSFORM_MOOGLE_TIMER = $7EE3B5
; Character - Poison, burning timer information:L583.
RAM_CHARACTER_SLOT2_POISON_BURNING_TIMER = $7EE3B6
RAM_CHARACTER_SLOT2_ATTACK_TIMER = $7EE3B7 ; Character - Attack timer information:L584.
RAM_CHARACTER_SLOT2_REFLECT_USES = $7EE3B8 ; Character - Reflect uses left information:L585.
RAM_CHARACTER_SLOT2_MAIN_TIMER = $7EE3B9 ; Character - Main timer information:L586.
RAM_CHARACTER_SLOT2_HIT_RATE_TIMER = $7EE3BA ; Character - Hit rate timer information:L587.
RAM_CHARACTER_SLOT2_EVADE_RATE_TIMER = $7EE3BB ; Character - Evade rate timer information:L588.
RAM_CHARACTER_SLOT2_DEFENSE_TIMER = $7EE3BC ; Character - Defense timer information:L589.
; Character - Shield energy Size: 2 bytes. information:L590 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT2_SHIELD_ENERGY = $7EE3BD
RAM_CHARACTER_SLOT2_SHIELD_DEFENSE = $7EE3BF ; Character - Shield defense information:L591.
; Character - Packed levels: high nibble glove, low nibble sword. information:L427-L629; som.md RAM
; table; PlayerStats view.
RAM_CHARACTER_SLOT2_GLOVE_SWORD_LEVELS = $7EE3C0
; Character - Packed levels: high nibble axe, low nibble spear. information:L427-L629; som.md RAM
; table; PlayerStats view.
RAM_CHARACTER_SLOT2_AXE_SPEAR_LEVELS = $7EE3C1
; Character - Packed levels: high nibble whip, low nibble bow. information:L427-L629; som.md RAM
; table; PlayerStats view.
RAM_CHARACTER_SLOT2_WHIP_BOW_LEVELS = $7EE3C2
; Character - Packed levels: high nibble boomerang, low nibble javelin. information:L427-L629;
; som.md RAM table; PlayerStats view.
RAM_CHARACTER_SLOT2_BOOMERANG_JAVELIN_LEVELS = $7EE3C3
; Character - Packed levels: high nibble gnome, low nibble undine. information:L427-L629; som.md RAM
; table; PlayerStats view.
RAM_CHARACTER_SLOT2_GNOME_UNDINE_LEVELS = $7EE3C4
; Character - Packed levels: high nibble salamando, low nibble sylphid. information:L427-L629;
; som.md RAM table; PlayerStats view.
RAM_CHARACTER_SLOT2_SALAMANDO_SYLPHID_LEVELS = $7EE3C5
; Character - Packed levels: high nibble luna, low nibble dryad. information:L427-L629; som.md RAM
; table; PlayerStats view.
RAM_CHARACTER_SLOT2_LUNA_DRYAD_LEVELS = $7EE3C6
; Character - Packed levels: high nibble shade, low nibble lumina. information:L427-L629; som.md RAM
; table; PlayerStats view.
RAM_CHARACTER_SLOT2_SHADE_LUMINA_LEVELS = $7EE3C7
; Character - Gnome spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_GNOME_SPELLS_LEARNED = $7EE3C8
; Character - Learned-Undine spell bit mask in the player-only actor view. Undine scene ends with 38
; for slot 2; individual spell/menu ID mapping is not exercised. information:L427-L629; som.md RAM
; table; PlayerStats view. Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_UNDINE_SPELLS_LEARNED = $7EE3C9
; Character - Salamando spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_SALAMANDO_SPELLS_LEARNED = $7EE3CA
; Character - Sylphid spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_SYLPHID_SPELLS_LEARNED = $7EE3CB
; Character - Luna spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_LUNA_SPELLS_LEARNED = $7EE3CC
; Character - Dryad spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_DRYAD_SPELLS_LEARNED = $7EE3CD
; Character - Shade spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_SHADE_SPELLS_LEARNED = $7EE3CE
; Character - Lumina spell availability byte for the girl. The palace spirit event grants the three
; girl-side spells with mask 38 hex. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_LUMINA_SPELLS_LEARNED = $7EE3CF
; Character - Glove proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_GLOVE_PROFICIENCY = $7EE3D0
; Character - Sword proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_SWORD_PROFICIENCY = $7EE3D1
; Character - Axe proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_AXE_PROFICIENCY = $7EE3D2
; Character - Spear proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_SPEAR_PROFICIENCY = $7EE3D3
; Character - Whip proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_WHIP_PROFICIENCY = $7EE3D4
; Character - Bow proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_BOW_PROFICIENCY = $7EE3D5
; Character - Boomerang proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_BOOMERANG_PROFICIENCY = $7EE3D6
; Character - Javelin proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_JAVELIN_PROFICIENCY = $7EE3D7
; Character - Gnome proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_GNOME_PROFICIENCY = $7EE3D8
; Character - Player-only Undine proficiency byte, updated once on first-target application
; independently of character experience. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_UNDINE_PROFICIENCY = $7EE3D9
; Character - Salamando proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_SALAMANDO_PROFICIENCY = $7EE3DA
; Character - Sylphid proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_SYLPHID_PROFICIENCY = $7EE3DB
; Character - Luna proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_LUNA_PROFICIENCY = $7EE3DC
; Character - Dryad proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_DRYAD_PROFICIENCY = $7EE3DD
; Character - Shade proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_SHADE_PROFICIENCY = $7EE3DE
; Character - Lumina proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT2_LUMINA_PROFICIENCY = $7EE3DF
RAM_CHARACTER_SLOT2_HEAD_ARMOR = $7EE3E0 ; Character - Head armor information:L606.
RAM_CHARACTER_SLOT2_BODY_ARMOR = $7EE3E1 ; Character - Body armor information:L607.
RAM_CHARACTER_SLOT2_ARM_ARMOR = $7EE3E2 ; Character - Hand armor information:L608.
RAM_CHARACTER_SLOT2_WEAPON = $7EE3E3 ; Character - Weapon information:L609.
RAM_CHARACTER_SLOT2_WEAPON_TYPE = $7EE3E4 ; Character - Weapon type information:L610.
RAM_CHARACTER_SLOT2_HURT_ACTION = $7EE3E5 ; Character - Hurt action information:L611.
RAM_CHARACTER_SLOT2_MANA_POWER = $7EE3E6 ; Character - Mana power information:L612.
; Character - Saved ordinary actor type used to restore status appearance at C8E58F; girl retains 81
; while current type is E5. information:L613.
RAM_CHARACTER_SLOT2_ORIGINAL_CHARACTER = $7EE3E7
RAM_CHARACTER_SLOT2_WEAPON_1 = $7EE3E8 ; Character - Weapon 1 information:L614.
RAM_CHARACTER_SLOT2_WEAPON_2 = $7EE3E9 ; Character - Weapon 2 information:L615.
RAM_CHARACTER_SLOT2_LAST_ATTACKER = $7EE3EC ; Character - Last attacker information:L616.
; Character - Recovery byte. A nonzero value makes actor script FA skip the explicit attack queue
; while preserving charge and action. Its writers and decrementers determine the timing domain.
; information:L617.
RAM_CHARACTER_SLOT2_POWER_GAUGE = $7EE3ED
; Character - Previous status Size: 2 bytes. information:L618 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT2_PREVIOUS_STATUS_FOR_UPDATE = $7EE3EE
RAM_CHARACTER_SLOT2_ATTACKER = $7EE3F0 ; Character - Attacker information:L619.
; Character - HP Damage Size: 2 bytes. information:L620 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT2_PENDING_HP_DAMAGE = $7EE3F1
; Character - Queued unsigned HP recovery, applied later and clamped to max HP. Cup of Wishes also
; sets current HP immediately, then queues max HP for the later display path. Size: 2 bytes.
; information:L621 Little-endian extent inferred from adjacent fields and/or consuming loads/stores;
; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT2_PENDING_HP_RECOVERY = $7EE3F3
; Character - MP Damage information:L622 C0/411C subtracts +$1F5 from MP; C0/40DE adds +$1F6.
; Corrects the reversed labels in som.md.
RAM_CHARACTER_SLOT2_PENDING_MP_DAMAGE = $7EE3F5
; Character - MP Heal information:L623 C0/411C subtracts +$1F5 from MP; C0/40DE adds +$1F6. Corrects
; the reversed labels in som.md.
RAM_CHARACTER_SLOT2_PENDING_MP_RECOVERY = $7EE3F6
; Character - Status inflict rate information:L624.
RAM_CHARACTER_SLOT2_STATUS_INFLICT_RATE = $7EE3F7
; Character - Actor update request bits; C8E59F sets bit 01 when restoring a changed visual type
; (revival girl E5 to 81). information:L625.
RAM_CHARACTER_SLOT2_UPDATE_FLAGS = $7EE3FA
; Character - Character flags (1=Shadow, 2=Frozen, 4=Opening chest, 8=Interrupted, 10=Inanimate,
; 20=NPC, 40=Boss, 80=Player) information:L626.
RAM_CHARACTER_SLOT2_CHARACTER_FLAGS = $7EE3FB
RAM_CHARACTER_SLOT2_PAUSE_TIMER = $7EE3FC ; Character - Pause timer information:L627.
; Character - Enemy black magic strength information:L628.
RAM_CHARACTER_SLOT2_ENEMY_BLACK_MAGIC_STRENGTH = $7EE3FD
; Character - Enemy white magic strength information:L629.
RAM_CHARACTER_SLOT2_ENEMY_WHITE_MAGIC_STRENGTH = $7EE3FE
RAM_CHARACTER_SLOT3_PRESENT = $7EE400 ; Character - Present information:L428.
; Character - X position Size: 2 bytes. information:L429 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT3_X_POSITION = $7EE402
; Character - Y position Size: 2 bytes. information:L430 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT3_Y_POSITION = $7EE404
RAM_CHARACTER_SLOT3_X_SPEED = $7EE406 ; Character - X speed information:L431.
RAM_CHARACTER_SLOT3_Y_SPEED = $7EE407 ; Character - Y speed information:L432.
RAM_CHARACTER_SLOT3_Z_SPEED = $7EE408 ; Character - Z speed information:L433.
RAM_CHARACTER_SLOT3_ACTION_TIMER = $7EE40A ; Character - Action timer information:L434.
RAM_CHARACTER_SLOT3_FLOOR = $7EE40B ; Character - Floor information:L435.
RAM_CHARACTER_SLOT3_DISPLAY_FLAGS = $7EE40E ; Character - Display flags information:L436.
RAM_CHARACTER_SLOT3_DIRECTION = $7EE410 ; Character - Direction information:L437.
RAM_CHARACTER_SLOT3_ACTION = $7EE411 ; Character - Action information:L438.
RAM_CHARACTER_SLOT3_ANIMATION_TIMER = $7EE412 ; Character - Animation timer information:L439.
RAM_CHARACTER_SLOT3_SECOND_DIRECTION = $7EE413 ; Character - Second direction information:L440.
; Character - Animation pointer Size: 2 bytes. information:L441 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT3_ANIMATION_POINTER = $7EE416
; Character - Animation start Size: 2 bytes. information:L442 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT3_ANIMATION_START = $7EE418
RAM_CHARACTER_SLOT3_CHARGE_COUNTER = $7EE41A ; Character - Charge counter information:L443.
RAM_CHARACTER_SLOT3_CHARGE_LEVEL = $7EE41B ; Character - Charge level information:L444.
; Character - 20=Manual attack, 40=Performing other action, 80=CPU attack. Scripted single action
; assigns $40; looping command $34 replaces it with $30. Other contexts retain their existing flag
; interpretations. information:L445 Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT3_ACTION_FLAGS = $7EE41C
RAM_CHARACTER_SLOT3_BUTTONS_PRESSED = $7EE41D ; Character - Buttons pressed information:L446.
RAM_CHARACTER_SLOT3_CHARGE_TIMER = $7EE41F ; Character - Charge timer information:L447.
; Character - X on screen Size: 2 bytes. information:L448 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT3_X_ON_SCREEN = $7EE420
; Character - Y on screen Size: 2 bytes. information:L449 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT3_Y_ON_SCREEN = $7EE422
; Character - Frame number Size: 2 bytes. information:L450 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT3_FRAME_NUMBER = $7EE426
; Character - Frame table Size: 2 bytes. information:L451 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT3_FRAME_TABLE = $7EE42A
RAM_CHARACTER_SLOT3_CONTROLLING_PLAYER = $7EE42C ; Character - Controlling player information:L452.
RAM_CHARACTER_SLOT3_CRASH_TIMER = $7EE42D ; Character - Crash timer information:L453.
; Character - 0=Turn south or east, 1=Turn up or north information:L454.
RAM_CHARACTER_SLOT3_FOLLOW_TURN_STATE = $7EE42E
RAM_CHARACTER_SLOT3_PREVIOUS_DIRECTION = $7EE430 ; Character - Previous direction information:L455.
RAM_CHARACTER_SLOT3_PREVIOUS_ACTION = $7EE431 ; Character - Previous action information:L456.
RAM_CHARACTER_SLOT3_ROOM_RECORD_INDEX = $7EE434 ; Character - Index in room information:L457.
RAM_CHARACTER_SLOT3_SHAKE_COUNTER = $7EE439 ; Character - Shake counter information:L458.
; Character - Script Size: 2 bytes. information:L459 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT3_SCRIPT = $7EE43E
; Character - Animation override frame information:L460.
RAM_CHARACTER_SLOT3_ANIMATION_OVERRIDE_FRAME = $7EE440
RAM_CHARACTER_SLOT3_ANIMATION_OVERRIDE = $7EE441 ; Character - Animation override information:L461.
; Character - Script action/movement completion latch. Commands $31/$32 set it; $34 clears it so
; indefinite poses do not block the $08 wait. information:L462 Actor-relative field, e.g. boy
; $7EE042 and girl-as-NPC $7EE642. Do not interpret busy=0 as no animation. Observed in both rescue
; ACT2 captures.
RAM_CHARACTER_SLOT3_BUSY_FLAG = $7EE442
RAM_CHARACTER_SLOT3_FROM_ROOM_DATA = $7EE443 ; Character - Set if from room data information:L463.
RAM_CHARACTER_SLOT3_NPC_FLAGS = $7EE444 ; Character - NPC flags information:L464.
RAM_CHARACTER_SLOT3_Z_POSITION = $7EE445 ; Character - Z position information:L465.
RAM_CHARACTER_SLOT3_NEARBY_CHARACTERS = $7EE44E ; Character - Characters near information:L466.
; Character - Saved five-color effect/number palette selector; recovery numbers use base D8, then
; phases D8..DF. information:L467.
RAM_CHARACTER_SLOT3_MAGIC_PALETTE = $7EE44F
; Character - X distance from man information:L468.
RAM_CHARACTER_SLOT3_X_DISTANCE_FROM_MAN = $7EE450
; Character - Y distance from man information:L469.
RAM_CHARACTER_SLOT3_Y_DISTANCE_FROM_MAN = $7EE451
RAM_CHARACTER_SLOT3_DIRECTION_OF_MAN = $7EE452 ; Character - Direction of man information:L470.
; Character - X distance from woman information:L471.
RAM_CHARACTER_SLOT3_X_DISTANCE_FROM_WOMAN = $7EE453
; Character - Y distance from woman information:L472.
RAM_CHARACTER_SLOT3_Y_DISTANCE_FROM_WOMAN = $7EE454
RAM_CHARACTER_SLOT3_DIRECTION_OF_WOMAN = $7EE455 ; Character - Direction of woman information:L473.
; Character - X distance from sprite information:L474.
RAM_CHARACTER_SLOT3_X_DISTANCE_FROM_SPRITE = $7EE456
; Character - Y distance from sprite information:L475.
RAM_CHARACTER_SLOT3_Y_DISTANCE_FROM_SPRITE = $7EE457
; Character - Direction of sprite information:L476.
RAM_CHARACTER_SLOT3_DIRECTION_OF_SPRITE = $7EE458
; Character - Characters attacking this character information:L477.
RAM_CHARACTER_SLOT3_INCOMING_ATTACKERS = $7EE459
; Character - Characters attacked by this character information:L478.
RAM_CHARACTER_SLOT3_ATTACKED_CHARACTERS = $7EE45A
RAM_CHARACTER_SLOT3_ANIMATION_NESTED = $7EE45D ; Character - Animation nested information:L479.
; Character - Animation return address Size: 2 bytes. information:L480 Little-endian extent inferred
; from adjacent fields and/or consuming loads/stores; see verification anchors for specifically
; checked fields.
RAM_CHARACTER_SLOT3_ANIMATION_RETURN_ADDRESS = $7EE45E
; Character - Secondary overlay mode: C0 during item animation, 40 during floating numbers; cleared
; on completion. information:L481.
RAM_CHARACTER_SLOT3_OVERLAY = $7EE460
; Character - Historical name; secondary/projectile occupancy state. Floating-number lifetime is
; controlled by overlay at +60, not this byte. information:L482.
RAM_CHARACTER_SLOT3_NUMBER_ACTIVE = $7EE461
RAM_CHARACTER_SLOT3_AI_TIMER = $7EE462 ; Character - AI timer information:L483.
; Character - Bit 0=Running, High nibble=Recover wait counter information:L484.
RAM_CHARACTER_SLOT3_AI_RUNNING_AND_RECOVERY = $7EE463
; Character - AI waits until action done information:L485.
RAM_CHARACTER_SLOT3_AI_WAIT_FOR_ACTION = $7EE464
; Character - 16-bit bank-D1 animation-table pointer for current weapon/special actions. Size: 2
; bytes. information:L486 Width proved by C0F56F's 16-bit ADC and goblin pointer construction.
RAM_CHARACTER_SLOT3_ANIMATION_TABLE_FOR_CURRENT_WEAPON = $7EE465
RAM_CHARACTER_SLOT3_AI_MOVING = $7EE467 ; Character - AI moving information:L487.
; Character - Current weapon type information:L488.
RAM_CHARACTER_SLOT3_CURRENT_WEAPON_TYPE = $7EE468
RAM_CHARACTER_SLOT3_WEAPON_PALETTE = $7EE469 ; Character - Weapon palette information:L489.
; Character - Secondary frame-table near pointer in bank D3; item effects replace it with the item
; descriptor's frame_table. Size: 2 bytes. information:L490 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT3_WEAPON_DATA = $7EE46A
; Character - Bank-$7E pointer to secondary graphics source-word list, used for
; weapons/overlays/number graphics. Size: 2 bytes. information:L491 Corrected the former one-byte
; extent. LDY at $C0F240 and $C1852D reads a word. Captured examples: boy $0C60; combat actor
; offsets $0600/$0800/$0A00 use $0D60/$0DB0/$0E00. $C0F29E and related paths write tile source words
; through Y; DMA loads the resulting lists. Narrowly renaming it weapon-only would omit number use.
; Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT3_SECONDARY_GRAPHICS_DMA_LIST = $7EE46C
; Character - Bank-$7E pointer to the actor body's graphics source-word list. Size: 2 bytes. $C0F650
; loads this word into Y, and $C0F67C writes a source word through Y. Combat slots use
; $0E60/$0EC0/$0F20; noncombat NPCs use $0E60 through $0F60 in $20-byte steps. Observed in both
; rescue ACT2 captures.
RAM_CHARACTER_SLOT3_BODY_GRAPHICS_DMA_LIST = $7EE46E
; Character - Animation table 1 Size: 2 bytes. information:L492 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT3_ANIMATION_TABLE_1 = $7EE475
; Character - Animation table 2 Size: 2 bytes. information:L493 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT3_ANIMATION_TABLE_2 = $7EE477
RAM_CHARACTER_SLOT3_EQUIP_WEAPON_SOUND = $7EE47F ; Character - Equip weapon sound information:L494.
; Character - Body graphics source bank used in DMA A1B registers, not a byte-count field.
; information:L495 Captured NMI reads include boy $D5 and actor slot $0800 $D8. The word load masks
; with $00FF before combining with $2000 for A1B/DAS writes. The former graphics_source_bank
; description at +$83 belonged here; +$83 is the separate body group count. Observed in both rescue
; ACT2 captures.
RAM_CHARACTER_SLOT3_GRAPHICS_SOURCE_BANK = $7EE482
; Character - Count of body graphics groups from the frame descriptor's low nibble; four source
; words per group. information:L496 $C0F661 stores the count, and the NMI upload path consumes it
; with an 8-bit X counter. Word loads also fetch the adjacent secondary count; that does not make
; this a word variable. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT3_BODY_GRAPHICS_TILE_GROUP_COUNT = $7EE483
; Character - Secondary graphics group count read by the weapon/overlay DMA path; this is not a byte
; length. information:L497 $C0F25C writes the frame descriptor's low nibble. $C19FAA/$C1A3B0/$C1A7B6
; use it to select upload work. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT3_SECONDARY_GRAPHICS_TILE_GROUP_COUNT = $7EE484
RAM_CHARACTER_SLOT3_AUTOMATIC_CHARGE = $7EE485 ; Character - Automatic charge information:L498.
; Character - Base tile/attribute word used to build secondary OAM entries. Size: 2 bytes. Combat
; actor offsets $0600/$0800/$0A00 receive $08C8/$08EC/$0920 XOR the page selector at $98. $C0F30E
; reads the word before tile/attribute assembly. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT3_SECONDARY_OAM_TILE_ATTRIBUTES_BASE = $7EE486
RAM_CHARACTER_SLOT3_SIZE_FLAGS = $7EE489 ; Character - Size information:L499.
; Character - Base tile/attribute word used to build actor-body OAM entries. Size: 2 bytes. Combat
; values $0A40/$0C68/$0EA0 are XORed with $98. $C0F6CD loads the word; its bytes contribute to the
; staged OAM tile/attribute bytes at actor +$92/+$93. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT3_BODY_OAM_TILE_ATTRIBUTES_BASE = $7EE48A
; Character - Saved player (when stopped, burning, petrified, frozen) information:L500.
RAM_CHARACTER_SLOT3_SAVED_PLAYER = $7EE48C
; Character - Weapon rectangle information:L501 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT3_WEAPON_RECTANGLE = $7EE4C0
; Character - Exclusion rectangle information:L502 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT3_EXCLUSION_RECTANGLE = $7EE4C8
; Character - Hit rectangle information:L503 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT3_HIT_RECTANGLE = $7EE4CC
; Character - Palette offset Size: 2 bytes. information:L504 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT3_PALETTE_OFFSET = $7EE4F8
; Character - Weapon palette offset Size: 2 bytes. information:L505 Little-endian extent inferred
; from adjacent fields and/or consuming loads/stores; see verification anchors for specifically
; checked fields.
RAM_CHARACTER_SLOT3_WEAPON_PALETTE_OFFSET = $7EE4FA
; Character - Secondary/item animation near pointer in bank D1; independent of event and
; actor-script pointers. Size: 2 bytes. information:L506 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT3_SPELL_ANIMATION_POINTER = $7EE4FC
; Character - Palette variables information:L507 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT3_PALETTE_VARIABLES = $7EE500
; Character - Weapon palette variables information:L508 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT3_WEAPON_PALETTE_VARIABLES = $7EE504
; Character - Spell character is hit by information:L509.
RAM_CHARACTER_SLOT3_INCOMING_SPELL = $7EE50A
; Character - Level of spell character is hit by information:L510.
RAM_CHARACTER_SLOT3_INCOMING_SPELL_LEVEL = $7EE50B
; Character - Spell variables information:L511 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT3_SPELL_VARIABLES = $7EE510
; Character - Script action information:L512 $C11E02 assigns $40 before loading the following script
; parameter. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT3_SCRIPT_ACTION = $7EE540
; Character - Script parameter 1 information:L513 $C11E0A reads $D04F16 indexed by script_address;
; $C11E0E stores that byte here. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT3_SCRIPT_PARAMETER_1 = $7EE541
RAM_CHARACTER_SLOT3_SCRIPT_PARAMETER_2 = $7EE542 ; Character - Script parameter 2 information:L514.
RAM_CHARACTER_SLOT3_SCRIPT_PARAMETER_3 = $7EE543 ; Character - Script parameter 3 information:L515.
; Character - Script address Size: 2 bytes. information:L516 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields. Word offset into actor AI bytecode based at $D04F16 in the $C11E02 consumer; not a
; complete CPU address. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT3_SCRIPT_ADDRESS = $7EE544
; Character - Script variables (4x4 bits) Size: 2 bytes. information:L517 Little-endian extent
; inferred from adjacent fields and/or consuming loads/stores; see verification anchors for
; specifically checked fields.
RAM_CHARACTER_SLOT3_SCRIPT_VARIABLES = $7EE546
; Character - Saved X on screen Size: 2 bytes. information:L518 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT3_SAVED_X_ON_SCREEN = $7EE548
; Character - Saved Y on screen Size: 2 bytes. information:L519 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT3_SAVED_Y_ON_SCREEN = $7EE54A
; Character - 1=Autocharging, 2=All characters healthy and leader running information:L520.
RAM_CHARACTER_SLOT3_AI_CHARGE_AND_FOLLOW_FLAGS = $7EE54C
RAM_CHARACTER_SLOT3_SCRIPT_STACK_DEPTH = $7EE54F ; Character - Script stack depth information:L521.
; Character - Actor-owned sixteen-word return stack; indices are relative to D04F15. Size: 32 bytes.
; information:L522 Bounded at +0150..+016F by the native call/return depth mask and next field+0170.
; Calls write before checking incremented depth; captured fish reach three entries.
RAM_CHARACTER_SLOT3_SCRIPT_STACK = $7EE550
RAM_CHARACTER_SLOT3_CAST_SPELL = $7EE570 ; Character - Casted spell information:L523.
RAM_CHARACTER_SLOT3_CAST_SPELL_LEVEL = $7EE571 ; Character - Casted spell level information:L524.
; Character - Current magic targets information:L525 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT3_CURRENT_MAGIC_TARGETS = $7EE572
; Character - Pending number request and palette selector; zero means none. C03B8A consumes and
; clears it; recovery uses D8, damage D0. information:L526.
RAM_CHARACTER_SLOT3_NUMBER_COLOR = $7EE575
; Character - Number of targets for spell information:L527.
RAM_CHARACTER_SLOT3_NUMBER_OF_TARGETS_FOR_SPELL = $7EE576
RAM_CHARACTER_SLOT3_MAGIC_TYPE = $7EE577 ; Character - Magic type information:L528.
; Character - Magic targets information:L529 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown.
RAM_CHARACTER_SLOT3_MAGIC_TARGETS = $7EE578
; Character - Unsigned requested effect amount queued for display. Candy displays 100 even when HP
; clamping permits only 73 actual healing. Size: 2 bytes. information:L530 Little-endian extent
; inferred from adjacent fields and/or consuming loads/stores; see verification anchors for
; specifically checked fields.
RAM_CHARACTER_SLOT3_DISPLAYED_NUMBER = $7EE57B
; Character - 24-bit experience threshold copied from the separate level table (not +$19B or +$19C).
; Size: 3 bytes. information:L531 Little-endian extent inferred from adjacent fields and/or
; consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT3_EXPERIENCE_TO_NEXT_LEVEL = $7EE57D
; Character - Current entity/visual type; transformations can differ from original_character.
; Revival restores girl E5 to 81 after HP restoration. information:L532.
RAM_CHARACTER_SLOT3_GRAPHIC_ID = $7EE580
; Character - Zero-based level index; displayed level is this byte + 1. information:L540.
RAM_CHARACTER_SLOT3_LEVEL = $7EE581
; Character - Current HP Size: 2 bytes. information:L541 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; ACT2 session 06ac7ee03e72c3beff5e31f02322c1ed. Opcode 2F copies maximum to current HP for all
; three party slots; two-byte access confirmed by get-spear.act2.
RAM_CHARACTER_SLOT3_CURRENT_HP = $7EE582
; Character - Max HP Size: 2 bytes. information:L542 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; ACT2 session 06ac7ee03e72c3beff5e31f02322c1ed. Opcode 2F copies maximum to current HP for all
; three party slots; two-byte access confirmed by get-spear.act2.
RAM_CHARACTER_SLOT3_MAX_HP = $7EE584
; Character - Current MP information:L543 ACT2 session 06ac7ee03e72c3beff5e31f02322c1ed. Opcode 2F
; copies maximum to current MP for all three party slots; one-byte access confirmed by
; get-spear.act2.
RAM_CHARACTER_SLOT3_CURRENT_MP = $7EE586
; Character - Max MP information:L544 ACT2 session 06ac7ee03e72c3beff5e31f02322c1ed. Opcode 2F
; copies maximum to current MP for all three party slots; one-byte access confirmed by
; get-spear.act2.
RAM_CHARACTER_SLOT3_MAX_MP = $7EE587
RAM_CHARACTER_SLOT3_STRENGTH = $7EE588 ; Character - Strength information:L545.
RAM_CHARACTER_SLOT3_AGILITY = $7EE589 ; Character - Agility information:L546.
RAM_CHARACTER_SLOT3_CONSTITUTION = $7EE58A ; Character - Constitution information:L547.
RAM_CHARACTER_SLOT3_INTELLIGENCE = $7EE58B ; Character - Intelligence information:L548.
RAM_CHARACTER_SLOT3_WISDOM = $7EE58C ; Character - Wisdom information:L549.
; Character - Experience Size: 3 bytes. information:L550 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT3_EXPERIENCE = $7EE58D

; Character status - Low byte of character status word. information:L551 Status (2=Died or lost more
; than 1/4 of max HP, 4=Slow, 8=Tangled, 10=Sleep, 20=Freeze, 40=Petrify, 80=Confuse, 100=Stop,
; 200=Mini, 400=Barrel, 800=Transformed, 1000=Moogle, 2000=Poison, 4000=Burning, 8000=Dead).
RAM_CHARACTER_SLOT3_STATUS_FLAGS_1 = $7EE590
; Character status - High byte of character status word. information:L551 Status (2=Died or lost
; more than 1/4 of max HP, 4=Slow, 8=Tangled, 10=Sleep, 20=Freeze, 40=Petrify, 80=Confuse, 100=Stop,
; 200=Mini, 400=Barrel, 800=Transformed, 1000=Moogle, 2000=Poison, 4000=Burning, 8000=Dead).
RAM_CHARACTER_SLOT3_STATUS_FLAGS_2 = $7EE591

; Character - Monster type (1=Human, 2=Plant/fish, 4=Insect, 8=Animal/bird, 10=Lizard,
; 20=Evil/Zombie, 40=Ghost, 80=Dragon) information:L552.
RAM_CHARACTER_SLOT3_MONSTER_TYPE = $7EE592
RAM_CHARACTER_SLOT3_ELEMENT = $7EE593 ; Character - Element information:L553.
; Character - Monster type that your weapon is supposed to be effective against information:L554.
RAM_CHARACTER_SLOT3_WEAPON_EFFECTIVE_MONSTER_TYPES = $7EE594
RAM_CHARACTER_SLOT3_WEAPON_ELEMENT = $7EE595 ; Character - Weapon element information:L555.
; Character - Critical rate information:L556 Critical-rate byte at +$196; +$1AE is weapon
; enhancement / Moon Energy. The weapon-stat loader writes this from ROM weapon data; see
; MEMORY_MAP.md.
RAM_CHARACTER_SLOT3_CRITICAL_RATE = $7EE596
RAM_CHARACTER_SLOT3_HIT_RATE = $7EE597 ; Character - Hit rate information:L557.
RAM_CHARACTER_SLOT3_ATTACK_POWER = $7EE598 ; Character - Attack information:L558.
; Character - Status inflicted by weapon Size: 2 bytes. information:L559 Little-endian extent
; inferred from adjacent fields and/or consuming loads/stores; see verification anchors for
; specifically checked fields.
RAM_CHARACTER_SLOT3_WEAPON_INFLICTED_STATUS = $7EE599
; Character - Current attack/charge byte. F9 and an admitted FA copy a complete immediate byte
; (0..255); FB assigns the low script-variable nibble (0..15). These commands do not clamp it to
; current_weapon_level. information:L560.
RAM_CHARACTER_SLOT3_ATTACK_LEVEL = $7EE59B
; Character - Current weapon level information:L561.
RAM_CHARACTER_SLOT3_CURRENT_WEAPON_LEVEL = $7EE59C
; Character - Enhanced weapon uses left information:L562.
RAM_CHARACTER_SLOT3_ENHANCED_WEAPON_USES_LEFT = $7EE59D
; Character - Previous status Size: 2 bytes. information:L563 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT3_PREVIOUS_STATUS = $7EE59E
; Character - Things weapons are effective against that will make character weak information:L564.
RAM_CHARACTER_SLOT3_WEAPON_WEAKNESS_TYPES = $7EE5A0
; Character - Magic character is weak against information:L565.
RAM_CHARACTER_SLOT3_MAGIC_WEAKNESS_ELEMENTS = $7EE5A1
; Character - Things weapons are effective against that will make character strong information:L566.
RAM_CHARACTER_SLOT3_WEAPON_RESISTANCE_TYPES = $7EE5A2
; Character - Magic character is strong against information:L567.
RAM_CHARACTER_SLOT3_MAGIC_RESISTANCE_ELEMENTS = $7EE5A3
RAM_CHARACTER_SLOT3_EVASION_RATE = $7EE5A4 ; Character - Evade rate information:L568.
; Character - Defense Size: 2 bytes. information:L569 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT3_DEFENSE = $7EE5A5
RAM_CHARACTER_SLOT3_MAGIC_EVASION_RATE = $7EE5A7 ; Character - Magic evade rate information:L570.
; Character - Magic defense Size: 2 bytes. information:L571 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT3_MAGIC_DEFENSE = $7EE5A8
; Character - Status character is immune against Size: 2 bytes. information:L572 Little-endian
; extent inferred from adjacent fields and/or consuming loads/stores; see verification anchors for
; specifically checked fields.
RAM_CHARACTER_SLOT3_STATUS_IMMUNITY = $7EE5AA
; Character - Target information:L573 $C1138B clears the target to $FF, calls $C10A11, then retains
; a non-$FF result. Observed in both rescue ACT2 captures.
RAM_CHARACTER_SLOT3_TARGET = $7EE5AC
RAM_CHARACTER_SLOT3_MAGIC_TARGET = $7EE5AD ; Character - Magic target information:L574.
; Character - Weapon enhancement level in low nybble, moon energy counter in high nybble
; information:L575.
RAM_CHARACTER_SLOT3_WEAPON_ENHANCEMENT_AND_MOON_ENERGY = $7EE5AE
RAM_CHARACTER_SLOT3_SOUND_PLAYED = $7EE5AF ; Character - Sound played information:L576.
; Character - Stat enhancements (1=Defense up, 2=Defense down, 4=Evade up, 8=Evade down, 16=Hit up,
; 32=Hit down, 64=Attack up, 128=Attack down) information:L577.
RAM_CHARACTER_SLOT3_STAT_ENHANCEMENTS = $7EE5B0
; Character - Status 2 (1=Falling asleep, 2=Can't be thrown, 4=Remedy cast, 8=Hit with spell while
; dead, 10=Shield, 20=On jump tile, 40=Reflect, 80=Chest) information:L578.
RAM_CHARACTER_SLOT3_SECONDARY_STATUS_FLAGS = $7EE5B1
; Character - Slow, tangled, sleep, freeze, petrify timer information:L579.
RAM_CHARACTER_SLOT3_SLOW_TANGLE_SLEEP_FREEZE_PETRIFY_TIMER = $7EE5B2
RAM_CHARACTER_SLOT3_SILENCE_STOP_TIMER = $7EE5B3 ; Character - Silence, stop timer information:L580.
RAM_CHARACTER_SLOT3_HURT_TIMER = $7EE5B4 ; Character - Hurt timer information:L581.
; Character - Transform, moogle timer information:L582.
RAM_CHARACTER_SLOT3_TRANSFORM_MOOGLE_TIMER = $7EE5B5
; Character - Poison, burning timer information:L583.
RAM_CHARACTER_SLOT3_POISON_BURNING_TIMER = $7EE5B6
RAM_CHARACTER_SLOT3_ATTACK_TIMER = $7EE5B7 ; Character - Attack timer information:L584.
RAM_CHARACTER_SLOT3_REFLECT_USES = $7EE5B8 ; Character - Reflect uses left information:L585.
RAM_CHARACTER_SLOT3_MAIN_TIMER = $7EE5B9 ; Character - Main timer information:L586.
RAM_CHARACTER_SLOT3_HIT_RATE_TIMER = $7EE5BA ; Character - Hit rate timer information:L587.
RAM_CHARACTER_SLOT3_EVADE_RATE_TIMER = $7EE5BB ; Character - Evade rate timer information:L588.
RAM_CHARACTER_SLOT3_DEFENSE_TIMER = $7EE5BC ; Character - Defense timer information:L589.
; Character - Shield energy Size: 2 bytes. information:L590 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT3_SHIELD_ENERGY = $7EE5BD
RAM_CHARACTER_SLOT3_SHIELD_DEFENSE = $7EE5BF ; Character - Shield defense information:L591.
; Character - Packed levels: high nibble glove, low nibble sword. information:L427-L629; som.md RAM
; table; PlayerStats view.
RAM_CHARACTER_SLOT3_GLOVE_SWORD_LEVELS = $7EE5C0
; Character - Packed levels: high nibble axe, low nibble spear. information:L427-L629; som.md RAM
; table; PlayerStats view.
RAM_CHARACTER_SLOT3_AXE_SPEAR_LEVELS = $7EE5C1
; Character - Packed levels: high nibble whip, low nibble bow. information:L427-L629; som.md RAM
; table; PlayerStats view.
RAM_CHARACTER_SLOT3_WHIP_BOW_LEVELS = $7EE5C2
; Character - Packed levels: high nibble boomerang, low nibble javelin. information:L427-L629;
; som.md RAM table; PlayerStats view.
RAM_CHARACTER_SLOT3_BOOMERANG_JAVELIN_LEVELS = $7EE5C3
; Character - Packed levels: high nibble gnome, low nibble undine. information:L427-L629; som.md RAM
; table; PlayerStats view.
RAM_CHARACTER_SLOT3_GNOME_UNDINE_LEVELS = $7EE5C4
; Character - Packed levels: high nibble salamando, low nibble sylphid. information:L427-L629;
; som.md RAM table; PlayerStats view.
RAM_CHARACTER_SLOT3_SALAMANDO_SYLPHID_LEVELS = $7EE5C5
; Character - Packed levels: high nibble luna, low nibble dryad. information:L427-L629; som.md RAM
; table; PlayerStats view.
RAM_CHARACTER_SLOT3_LUNA_DRYAD_LEVELS = $7EE5C6
; Character - Packed levels: high nibble shade, low nibble lumina. information:L427-L629; som.md RAM
; table; PlayerStats view.
RAM_CHARACTER_SLOT3_SHADE_LUMINA_LEVELS = $7EE5C7
; Character - Gnome spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_GNOME_SPELLS_LEARNED = $7EE5C8
; Character - Learned-Undine spell bit mask in the player-only actor view. Undine scene ends with 07
; for slot 3; individual spell/menu ID mapping is not exercised. information:L427-L629; som.md RAM
; table; PlayerStats view. Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_UNDINE_SPELLS_LEARNED = $7EE5C9
; Character - Salamando spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_SALAMANDO_SPELLS_LEARNED = $7EE5CA
; Character - Sylphid spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_SYLPHID_SPELLS_LEARNED = $7EE5CB
; Character - Luna spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_LUNA_SPELLS_LEARNED = $7EE5CC
; Character - Dryad spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_DRYAD_SPELLS_LEARNED = $7EE5CD
; Character - Shade spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_SHADE_SPELLS_LEARNED = $7EE5CE
; Character - Lumina spells learned. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_LUMINA_SPELLS_LEARNED = $7EE5CF
; Character - Glove proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_GLOVE_PROFICIENCY = $7EE5D0
; Character - Sword proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_SWORD_PROFICIENCY = $7EE5D1
; Character - Axe proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_AXE_PROFICIENCY = $7EE5D2
; Character - Spear proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_SPEAR_PROFICIENCY = $7EE5D3
; Character - Whip proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_WHIP_PROFICIENCY = $7EE5D4
; Character - Bow proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_BOW_PROFICIENCY = $7EE5D5
; Character - Boomerang proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_BOOMERANG_PROFICIENCY = $7EE5D6
; Character - Javelin proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_JAVELIN_PROFICIENCY = $7EE5D7
; Character - Gnome proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_GNOME_PROFICIENCY = $7EE5D8
; Character - Player-only Undine proficiency byte, updated once on first-target application
; independently of character experience. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_UNDINE_PROFICIENCY = $7EE5D9
; Character - Salamando proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_SALAMANDO_PROFICIENCY = $7EE5DA
; Character - Sylphid proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_SYLPHID_PROFICIENCY = $7EE5DB
; Character - Luna proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_LUNA_PROFICIENCY = $7EE5DC
; Character - Dryad proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_DRYAD_PROFICIENCY = $7EE5DD
; Character - Shade proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_SHADE_PROFICIENCY = $7EE5DE
; Character - Lumina proficiency. information:L427-L629; som.md RAM table; PlayerStats view.
; Player-only view. Enemy/chest slots reuse parts of this range.
RAM_CHARACTER_SLOT3_LUMINA_PROFICIENCY = $7EE5DF
RAM_CHARACTER_SLOT3_HEAD_ARMOR = $7EE5E0 ; Character - Head armor information:L606.
RAM_CHARACTER_SLOT3_BODY_ARMOR = $7EE5E1 ; Character - Body armor information:L607.
RAM_CHARACTER_SLOT3_ARM_ARMOR = $7EE5E2 ; Character - Hand armor information:L608.
RAM_CHARACTER_SLOT3_WEAPON = $7EE5E3 ; Character - Weapon information:L609.
RAM_CHARACTER_SLOT3_WEAPON_TYPE = $7EE5E4 ; Character - Weapon type information:L610.
RAM_CHARACTER_SLOT3_HURT_ACTION = $7EE5E5 ; Character - Hurt action information:L611.
RAM_CHARACTER_SLOT3_MANA_POWER = $7EE5E6 ; Character - Mana power information:L612.
; Character - Saved ordinary actor type used to restore status appearance at C8E58F; girl retains 81
; while current type is E5. information:L613.
RAM_CHARACTER_SLOT3_ORIGINAL_CHARACTER = $7EE5E7
RAM_CHARACTER_SLOT3_WEAPON_1 = $7EE5E8 ; Character - Weapon 1 information:L614.
RAM_CHARACTER_SLOT3_WEAPON_2 = $7EE5E9 ; Character - Weapon 2 information:L615.
RAM_CHARACTER_SLOT3_LAST_ATTACKER = $7EE5EC ; Character - Last attacker information:L616.
; Character - Recovery byte. A nonzero value makes actor script FA skip the explicit attack queue
; while preserving charge and action. Its writers and decrementers determine the timing domain.
; information:L617.
RAM_CHARACTER_SLOT3_POWER_GAUGE = $7EE5ED
; Character - Previous status Size: 2 bytes. information:L618 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields.
RAM_CHARACTER_SLOT3_PREVIOUS_STATUS_FOR_UPDATE = $7EE5EE
RAM_CHARACTER_SLOT3_ATTACKER = $7EE5F0 ; Character - Attacker information:L619.
; Character - HP Damage Size: 2 bytes. information:L620 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT3_PENDING_HP_DAMAGE = $7EE5F1
; Character - Queued unsigned HP recovery, applied later and clamped to max HP. Cup of Wishes also
; sets current HP immediately, then queues max HP for the later display path. Size: 2 bytes.
; information:L621 Little-endian extent inferred from adjacent fields and/or consuming loads/stores;
; see verification anchors for specifically checked fields.
RAM_CHARACTER_SLOT3_PENDING_HP_RECOVERY = $7EE5F3
; Character - MP Damage information:L622 C0/411C subtracts +$1F5 from MP; C0/40DE adds +$1F6.
; Corrects the reversed labels in som.md.
RAM_CHARACTER_SLOT3_PENDING_MP_DAMAGE = $7EE5F5
; Character - MP Heal information:L623 C0/411C subtracts +$1F5 from MP; C0/40DE adds +$1F6. Corrects
; the reversed labels in som.md.
RAM_CHARACTER_SLOT3_PENDING_MP_RECOVERY = $7EE5F6
; Character - Status inflict rate information:L624.
RAM_CHARACTER_SLOT3_STATUS_INFLICT_RATE = $7EE5F7
; Character - Actor update request bits; C8E59F sets bit 01 when restoring a changed visual type
; (revival girl E5 to 81). information:L625.
RAM_CHARACTER_SLOT3_UPDATE_FLAGS = $7EE5FA
; Character - Character flags (1=Shadow, 2=Frozen, 4=Opening chest, 8=Interrupted, 10=Inanimate,
; 20=NPC, 40=Boss, 80=Player) information:L626.
RAM_CHARACTER_SLOT3_CHARACTER_FLAGS = $7EE5FB
RAM_CHARACTER_SLOT3_PAUSE_TIMER = $7EE5FC ; Character - Pause timer information:L627.
; Character - Enemy black magic strength information:L628.
RAM_CHARACTER_SLOT3_ENEMY_BLACK_MAGIC_STRENGTH = $7EE5FD
; Character - Enemy white magic strength information:L629.
RAM_CHARACTER_SLOT3_ENEMY_WHITE_MAGIC_STRENGTH = $7EE5FE

; Enemy - Present information:L428 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_PRESENT = $7EE600
; Enemy - X position Size: 2 bytes. information:L429 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_X_POSITION = $7EE602
; Enemy - Y position Size: 2 bytes. information:L430 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_Y_POSITION = $7EE604
; Enemy - X speed information:L431 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_X_SPEED = $7EE606
; Enemy - Y speed information:L432 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_Y_SPEED = $7EE607
; Enemy - Z speed information:L433 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_Z_SPEED = $7EE608
; Enemy - Action timer information:L434 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_ACTION_TIMER = $7EE60A
; Enemy - Floor information:L435 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_FLOOR = $7EE60B
; Enemy - Display flags information:L436 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_DISPLAY_FLAGS = $7EE60E
; Enemy - Direction information:L437 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_DIRECTION = $7EE610
; Enemy - Action information:L438 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_ACTION = $7EE611
; Enemy - Animation timer information:L439 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_ANIMATION_TIMER = $7EE612
; Enemy - Second direction information:L440 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_SECOND_DIRECTION = $7EE613
; Enemy - Animation pointer Size: 2 bytes. information:L441 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields. Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_ANIMATION_POINTER = $7EE616
; Enemy - Animation start Size: 2 bytes. information:L442 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields. Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_ANIMATION_START = $7EE618
; Enemy - Charge counter information:L443 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_CHARGE_COUNTER = $7EE61A
; Enemy - Charge level information:L444 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_CHARGE_LEVEL = $7EE61B
; Enemy - 20=Manual attack, 40=Performing other action, 80=CPU attack. Scripted single action
; assigns $40; looping command $34 replaces it with $30. Other contexts retain their existing flag
; interpretations. information:L445 Ordinary enemy view only; boss, chest and orb overlays differ.
; Observed in both rescue ACT2 captures. This ordinary actor/NPC slot contains girl type $8B during
; the rescue; it is not the party girl slot. Boss overlays still require their own view.
RAM_ENEMY_SLOT1_ACTION_FLAGS = $7EE61C
; Enemy - Buttons pressed information:L446 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_BUTTONS_PRESSED = $7EE61D
; Enemy - Charge timer information:L447 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_CHARGE_TIMER = $7EE61F
; Enemy - X on screen Size: 2 bytes. information:L448 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_X_ON_SCREEN = $7EE620
; Enemy - Y on screen Size: 2 bytes. information:L449 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_Y_ON_SCREEN = $7EE622
; Enemy - Frame number Size: 2 bytes. information:L450 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_FRAME_NUMBER = $7EE626
; Enemy - Frame table Size: 2 bytes. information:L451 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_FRAME_TABLE = $7EE62A
; Enemy - Controlling player information:L452 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_CONTROLLING_PLAYER = $7EE62C
; Enemy - Crash timer information:L453 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_CRASH_TIMER = $7EE62D
; Enemy - 0=Turn south or east, 1=Turn up or north information:L454 Ordinary enemy view only; boss,
; chest and orb overlays differ.
RAM_ENEMY_SLOT1_FOLLOW_TURN_STATE = $7EE62E
; Enemy - Previous direction information:L455 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_PREVIOUS_DIRECTION = $7EE630
; Enemy - Previous action information:L456 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_PREVIOUS_ACTION = $7EE631
; Enemy - Index in room information:L457 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_ROOM_RECORD_INDEX = $7EE634
; Enemy - Shake counter information:L458 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_SHAKE_COUNTER = $7EE639
; Enemy - Script Size: 2 bytes. information:L459 Little-endian extent inferred from adjacent fields
; and/or consuming loads/stores; see verification anchors for specifically checked fields. Ordinary
; enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_SCRIPT = $7EE63E
; Enemy - Animation override frame information:L460 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_ANIMATION_OVERRIDE_FRAME = $7EE640
; Enemy - Animation override information:L461 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_ANIMATION_OVERRIDE = $7EE641
; Enemy - Script action/movement completion latch. Commands $31/$32 set it; $34 clears it so
; indefinite poses do not block the $08 wait. information:L462 Ordinary enemy view only; boss, chest
; and orb overlays differ. Actor-relative field, e.g. boy $7EE042 and girl-as-NPC $7EE642. Do not
; interpret busy=0 as no animation. Observed in both rescue ACT2 captures. This ordinary actor/NPC
; slot contains girl type $8B during the rescue; it is not the party girl slot. Boss overlays still
; require their own view.
RAM_ENEMY_SLOT1_BUSY_FLAG = $7EE642
; Enemy - Set if from room data information:L463 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_FROM_ROOM_DATA = $7EE643
; Enemy - NPC flags information:L464 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_NPC_FLAGS = $7EE644
; Enemy - Z position information:L465 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_Z_POSITION = $7EE645
; Enemy - Characters near information:L466 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_NEARBY_CHARACTERS = $7EE64E
; Enemy - Saved five-color effect/number palette selector; recovery numbers use base D8, then phases
; D8..DF. information:L467 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_MAGIC_PALETTE = $7EE64F
; Enemy - X distance from man information:L468 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_X_DISTANCE_FROM_MAN = $7EE650
; Enemy - Y distance from man information:L469 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_Y_DISTANCE_FROM_MAN = $7EE651
; Enemy - Direction of man information:L470 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_DIRECTION_OF_MAN = $7EE652
; Enemy - X distance from woman information:L471 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_X_DISTANCE_FROM_WOMAN = $7EE653
; Enemy - Y distance from woman information:L472 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_Y_DISTANCE_FROM_WOMAN = $7EE654
; Enemy - Direction of woman information:L473 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_DIRECTION_OF_WOMAN = $7EE655
; Enemy - X distance from sprite information:L474 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_X_DISTANCE_FROM_SPRITE = $7EE656
; Enemy - Y distance from sprite information:L475 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_Y_DISTANCE_FROM_SPRITE = $7EE657
; Enemy - Direction of sprite information:L476 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_DIRECTION_OF_SPRITE = $7EE658
; Enemy - Characters attacking this character information:L477 Ordinary enemy view only; boss, chest
; and orb overlays differ.
RAM_ENEMY_SLOT1_INCOMING_ATTACKERS = $7EE659
; Enemy - Characters attacked by this character information:L478 Ordinary enemy view only; boss,
; chest and orb overlays differ.
RAM_ENEMY_SLOT1_ATTACKED_CHARACTERS = $7EE65A
; Enemy - Animation nested information:L479 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_ANIMATION_NESTED = $7EE65D
; Enemy - Animation return address Size: 2 bytes. information:L480 Little-endian extent inferred
; from adjacent fields and/or consuming loads/stores; see verification anchors for specifically
; checked fields. Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_ANIMATION_RETURN_ADDRESS = $7EE65E
; Enemy - Secondary overlay mode: C0 during item animation, 40 during floating numbers; cleared on
; completion. information:L481 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_OVERLAY = $7EE660
; Enemy - Historical name; secondary/projectile occupancy state. Floating-number lifetime is
; controlled by overlay at +60, not this byte. information:L482 Ordinary enemy view only; boss,
; chest and orb overlays differ.
RAM_ENEMY_SLOT1_NUMBER_ACTIVE = $7EE661
; Enemy - AI timer information:L483 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_AI_TIMER = $7EE662
; Enemy - Bit 0=Running, High nibble=Recover wait counter information:L484 Ordinary enemy view only;
; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_AI_RUNNING_AND_RECOVERY = $7EE663
; Enemy - AI waits until action done information:L485 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_AI_WAIT_FOR_ACTION = $7EE664
; Enemy - 16-bit bank-D1 animation-table pointer for current weapon/special actions. Size: 2 bytes.
; information:L486 Ordinary enemy view only; boss, chest and orb overlays differ. Width proved by
; C0F56F's 16-bit ADC and goblin pointer construction.
RAM_ENEMY_SLOT1_ANIMATION_TABLE_FOR_CURRENT_WEAPON = $7EE665
; Enemy - AI moving information:L487 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_AI_MOVING = $7EE667
; Enemy - Current weapon type information:L488 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_CURRENT_WEAPON_TYPE = $7EE668
; Enemy - Weapon palette information:L489 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_WEAPON_PALETTE = $7EE669
; Enemy - Secondary frame-table near pointer in bank D3; item effects replace it with the item
; descriptor's frame_table. Size: 2 bytes. information:L490 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields. Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_WEAPON_DATA = $7EE66A
; Enemy - Bank-$7E pointer to secondary graphics source-word list, used for weapons/overlays/number
; graphics. Size: 2 bytes. information:L491 Ordinary enemy view only; boss, chest and orb overlays
; differ. Corrected the former one-byte extent. LDY at $C0F240 and $C1852D reads a word. Captured
; examples: boy $0C60; combat actor offsets $0600/$0800/$0A00 use $0D60/$0DB0/$0E00. $C0F29E and
; related paths write tile source words through Y; DMA loads the resulting lists. Narrowly renaming
; it weapon-only would omit number use. Observed in both rescue ACT2 captures. This ordinary
; actor/NPC slot contains girl type $8B during the rescue; it is not the party girl slot. Boss
; overlays still require their own view.
RAM_ENEMY_SLOT1_SECONDARY_GRAPHICS_DMA_LIST = $7EE66C
; Enemy - Bank-$7E pointer to the actor body's graphics source-word list. Size: 2 bytes. $C0F650
; loads this word into Y, and $C0F67C writes a source word through Y. Combat slots use
; $0E60/$0EC0/$0F20; noncombat NPCs use $0E60 through $0F60 in $20-byte steps. Observed in both
; rescue ACT2 captures. This ordinary actor/NPC slot contains girl type $8B during the rescue; it is
; not the party girl slot. Boss overlays still require their own view.
RAM_ENEMY_SLOT1_BODY_GRAPHICS_DMA_LIST = $7EE66E
; Enemy - Animation table 1 Size: 2 bytes. information:L492 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields. Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_ANIMATION_TABLE_1 = $7EE675
; Enemy - Animation table 2 Size: 2 bytes. information:L493 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields. Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_ANIMATION_TABLE_2 = $7EE677
; Enemy - Equip weapon sound information:L494 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_EQUIP_WEAPON_SOUND = $7EE67F
; Enemy - Body graphics source bank used in DMA A1B registers, not a byte-count field.
; information:L495 Ordinary enemy view only; boss, chest and orb overlays differ. Captured NMI reads
; include boy $D5 and actor slot $0800 $D8. The word load masks with $00FF before combining with
; $2000 for A1B/DAS writes. The former graphics_source_bank description at +$83 belonged here; +$83
; is the separate body group count. Observed in both rescue ACT2 captures. This ordinary actor/NPC
; slot contains girl type $8B during the rescue; it is not the party girl slot. Boss overlays still
; require their own view.
RAM_ENEMY_SLOT1_GRAPHICS_SOURCE_BANK = $7EE682
; Enemy - Count of body graphics groups from the frame descriptor's low nibble; four source words
; per group. information:L496 Ordinary enemy view only; boss, chest and orb overlays differ. $C0F661
; stores the count, and the NMI upload path consumes it with an 8-bit X counter. Word loads also
; fetch the adjacent secondary count; that does not make this a word variable. Observed in both
; rescue ACT2 captures. This ordinary actor/NPC slot contains girl type $8B during the rescue; it is
; not the party girl slot. Boss overlays still require their own view.
RAM_ENEMY_SLOT1_BODY_GRAPHICS_TILE_GROUP_COUNT = $7EE683
; Enemy - Secondary graphics group count read by the weapon/overlay DMA path; this is not a byte
; length. information:L497 Ordinary enemy view only; boss, chest and orb overlays differ. $C0F25C
; writes the frame descriptor's low nibble. $C19FAA/$C1A3B0/$C1A7B6 use it to select upload work.
; Observed in both rescue ACT2 captures. This ordinary actor/NPC slot contains girl type $8B during
; the rescue; it is not the party girl slot. Boss overlays still require their own view.
RAM_ENEMY_SLOT1_SECONDARY_GRAPHICS_TILE_GROUP_COUNT = $7EE684
; Enemy - Automatic charge information:L498 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_AUTOMATIC_CHARGE = $7EE685
; Enemy - Base tile/attribute word used to build secondary OAM entries. Size: 2 bytes. Combat actor
; offsets $0600/$0800/$0A00 receive $08C8/$08EC/$0920 XOR the page selector at $98. $C0F30E reads
; the word before tile/attribute assembly. Observed in both rescue ACT2 captures. This ordinary
; actor/NPC slot contains girl type $8B during the rescue; it is not the party girl slot. Boss
; overlays still require their own view.
RAM_ENEMY_SLOT1_SECONDARY_OAM_TILE_ATTRIBUTES_BASE = $7EE686
; Enemy - Size information:L499 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_SIZE_FLAGS = $7EE689
; Enemy - Base tile/attribute word used to build actor-body OAM entries. Size: 2 bytes. Combat
; values $0A40/$0C68/$0EA0 are XORed with $98. $C0F6CD loads the word; its bytes contribute to the
; staged OAM tile/attribute bytes at actor +$92/+$93. Observed in both rescue ACT2 captures. This
; ordinary actor/NPC slot contains girl type $8B during the rescue; it is not the party girl slot.
; Boss overlays still require their own view.
RAM_ENEMY_SLOT1_BODY_OAM_TILE_ATTRIBUTES_BASE = $7EE68A
; Enemy - Saved player (when stopped, burning, petrified, frozen) information:L500 Ordinary enemy
; view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_SAVED_PLAYER = $7EE68C
; Enemy - Weapon rectangle information:L501 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown. Ordinary enemy view
; only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_WEAPON_RECTANGLE = $7EE6C0
; Enemy - Exclusion rectangle information:L502 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown. Ordinary enemy view
; only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_EXCLUSION_RECTANGLE = $7EE6C8
; Enemy - Hit rectangle information:L503 Only the start is mapped here. The buffer extent/component
; layout is not established; following gaps remain unknown. Ordinary enemy view only; boss, chest
; and orb overlays differ.
RAM_ENEMY_SLOT1_HIT_RECTANGLE = $7EE6CC
; Enemy - Palette offset Size: 2 bytes. information:L504 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_PALETTE_OFFSET = $7EE6F8
; Enemy - Weapon palette offset Size: 2 bytes. information:L505 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields. Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_WEAPON_PALETTE_OFFSET = $7EE6FA
; Enemy - Secondary/item animation near pointer in bank D1; independent of event and actor-script
; pointers. Size: 2 bytes. information:L506 Little-endian extent inferred from adjacent fields
; and/or consuming loads/stores; see verification anchors for specifically checked fields. Ordinary
; enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_SPELL_ANIMATION_POINTER = $7EE6FC
; Enemy - Ordinary enemy palette variables. Cannon-flight preparation temporarily overlays
; E700..E7BF with twelve local-frame records; use its scoped cache view during that scene.
; information:L507 Only the start is mapped here. The buffer extent/component layout is not
; established; following gaps remain unknown. Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_PALETTE_VARIABLES = $7EE700
; Enemy - Weapon palette variables information:L508 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown. Ordinary enemy view
; only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_WEAPON_PALETTE_VARIABLES = $7EE704
; Enemy - Spell character is hit by information:L509 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_INCOMING_SPELL = $7EE70A
; Enemy - Level of spell character is hit by information:L510 Ordinary enemy view only; boss, chest
; and orb overlays differ.
RAM_ENEMY_SLOT1_INCOMING_SPELL_LEVEL = $7EE70B
; Enemy - Spell variables information:L511 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown. Ordinary enemy view
; only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_SPELL_VARIABLES = $7EE710
; Enemy - Script action information:L512 Ordinary enemy view only; boss, chest and orb overlays
; differ. $C11E02 assigns $40 before loading the following script parameter. Observed in both rescue
; ACT2 captures.
RAM_ENEMY_SLOT1_SCRIPT_ACTION = $7EE740
; Enemy - Script parameter 1 information:L513 Ordinary enemy view only; boss, chest and orb overlays
; differ. $C11E0A reads $D04F16 indexed by script_address; $C11E0E stores that byte here. Observed
; in both rescue ACT2 captures.
RAM_ENEMY_SLOT1_SCRIPT_PARAMETER_1 = $7EE741
; Enemy - Script parameter 2 information:L514 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_SCRIPT_PARAMETER_2 = $7EE742
; Enemy - Script parameter 3 information:L515 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_SCRIPT_PARAMETER_3 = $7EE743
; Enemy - Script address Size: 2 bytes. information:L516 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; Ordinary enemy view only; boss, chest and orb overlays differ. Word offset into actor AI bytecode
; based at $D04F16 in the $C11E02 consumer; not a complete CPU address. Observed in both rescue ACT2
; captures.
RAM_ENEMY_SLOT1_SCRIPT_ADDRESS = $7EE744
; Enemy - Script variables (4x4 bits) Size: 2 bytes. information:L517 Little-endian extent inferred
; from adjacent fields and/or consuming loads/stores; see verification anchors for specifically
; checked fields. Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_SCRIPT_VARIABLES = $7EE746
; Enemy - Saved X on screen Size: 2 bytes. information:L518 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields. Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_SAVED_X_ON_SCREEN = $7EE748
; Enemy - Saved Y on screen Size: 2 bytes. information:L519 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields. Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_SAVED_Y_ON_SCREEN = $7EE74A
; Enemy - 1=Autocharging, 2=All characters healthy and leader running information:L520 Ordinary
; enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_AI_CHARGE_AND_FOLLOW_FLAGS = $7EE74C
; Enemy - Script stack depth information:L521 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_SCRIPT_STACK_DEPTH = $7EE74F
; Enemy - Actor-owned sixteen-word return stack; indices are relative to D04F15. Size: 32 bytes.
; information:L522 Ordinary enemy view only; boss, chest and orb overlays differ. Bounded at
; +0150..+016F by the native call/return depth mask and next field+0170. Calls write before checking
; incremented depth; captured fish reach three entries.
RAM_ENEMY_SLOT1_SCRIPT_STACK = $7EE750
; Enemy - Casted spell information:L523 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_CAST_SPELL = $7EE770
; Enemy - Casted spell level information:L524 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_CAST_SPELL_LEVEL = $7EE771
; Enemy - Current magic targets information:L525 Only the start is mapped here. The buffer
; extent/component layout is not established; following gaps remain unknown. Ordinary enemy view
; only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_CURRENT_MAGIC_TARGETS = $7EE772
; Enemy - Pending number request and palette selector; zero means none. C03B8A consumes and clears
; it; recovery uses D8, damage D0. information:L526 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_NUMBER_COLOR = $7EE775
; Enemy - Number of targets for spell information:L527 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_NUMBER_OF_TARGETS_FOR_SPELL = $7EE776
; Enemy - Magic type information:L528 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_MAGIC_TYPE = $7EE777
; Enemy - Magic targets information:L529 Only the start is mapped here. The buffer extent/component
; layout is not established; following gaps remain unknown. Ordinary enemy view only; boss, chest
; and orb overlays differ.
RAM_ENEMY_SLOT1_MAGIC_TARGETS = $7EE778
; Enemy - Unsigned requested effect amount queued for display. Candy displays 100 even when HP
; clamping permits only 73 actual healing. Size: 2 bytes. information:L530 Little-endian extent
; inferred from adjacent fields and/or consuming loads/stores; see verification anchors for
; specifically checked fields. Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_DISPLAYED_NUMBER = $7EE77B
; Enemy - Experience needed for next level Size: 3 bytes. information:L531 Little-endian extent
; inferred from adjacent fields and/or consuming loads/stores; see verification anchors for
; specifically checked fields. Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_EXPERIENCE_TO_NEXT_LEVEL = $7EE77D
; Enemy - Current entity/visual type; transformations can differ from original_character. Revival
; restores girl E5 to 81 after HP restoration. information:L532 Ordinary enemy view only; boss,
; chest and orb overlays differ.
RAM_ENEMY_SLOT1_GRAPHIC_ID = $7EE780
; Enemy - Level information:L540 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_LEVEL = $7EE781
; Enemy - Current HP Size: 2 bytes. information:L541 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_CURRENT_HP = $7EE782
; Enemy - Max HP Size: 2 bytes. information:L542 Little-endian extent inferred from adjacent fields
; and/or consuming loads/stores; see verification anchors for specifically checked fields. Ordinary
; enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_MAX_HP = $7EE784
; Enemy - Current MP information:L543 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_CURRENT_MP = $7EE786
; Enemy - Max MP information:L544 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_MAX_MP = $7EE787
; Enemy - Strength information:L545 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_STRENGTH = $7EE788
; Enemy - Agility information:L546 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_AGILITY = $7EE789
; Enemy - Constitution information:L547 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_CONSTITUTION = $7EE78A
; Enemy - Intelligence information:L548 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_INTELLIGENCE = $7EE78B
; Enemy - Wisdom information:L549 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_WISDOM = $7EE78C
; Enemy - Experience Size: 2 bytes. information:L550 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_EXPERIENCE_REWARD = $7EE78D
; Enemy - Status (2=Died or lost more than 1/4 of max HP, 4=Slow, 8=Tangled, 10=Sleep, 20=Freeze,
; 40=Petrify, 80=Confuse, 100=Stop, 200=Mini, 400=Barrel, 800=Transformed, 1000=Moogle, 2000=Poison,
; 4000=Burning, 8000=Dead) Size: 2 bytes. information:L551 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields. Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_STATUS = $7EE790
; Enemy - Monster type (1=Human, 2=Plant/fish, 4=Insect, 8=Animal/bird, 10=Lizard, 20=Evil/Zombie,
; 40=Ghost, 80=Dragon) information:L552 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_MONSTER_TYPE = $7EE792
; Enemy - Element information:L553 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_ELEMENT = $7EE793
; Enemy - Monster type that your weapon is supposed to be effective against information:L554
; Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_WEAPON_EFFECTIVE_MONSTER_TYPES = $7EE794
; Enemy - Weapon element information:L555 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_WEAPON_ELEMENT = $7EE795
; Enemy - Critical rate information:L556 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_CRITICAL_RATE = $7EE796
; Enemy - Hit rate information:L557 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_HIT_RATE = $7EE797
; Enemy - Attack information:L558 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_ATTACK_POWER = $7EE798
; Enemy - Status inflicted by weapon Size: 2 bytes. information:L559 Little-endian extent inferred
; from adjacent fields and/or consuming loads/stores; see verification anchors for specifically
; checked fields. Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_WEAPON_INFLICTED_STATUS = $7EE799
; Enemy - Attack level information:L560 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_ATTACK_LEVEL = $7EE79B
; Enemy - Current weapon level information:L561 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_CURRENT_WEAPON_LEVEL = $7EE79C
; Enemy - Enhanced weapon uses left information:L562 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_ENHANCED_WEAPON_USES_LEFT = $7EE79D
; Enemy - Previous status Size: 2 bytes. information:L563 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields. Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_PREVIOUS_STATUS = $7EE79E
; Enemy - Things weapons are effective against that will make character weak information:L564
; Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_WEAPON_WEAKNESS_TYPES = $7EE7A0
; Enemy - Magic character is weak against information:L565 Ordinary enemy view only; boss, chest and
; orb overlays differ.
RAM_ENEMY_SLOT1_MAGIC_WEAKNESS_ELEMENTS = $7EE7A1
; Enemy - Things weapons are effective against that will make character strong information:L566
; Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_WEAPON_RESISTANCE_TYPES = $7EE7A2
; Enemy - Magic character is strong against information:L567 Ordinary enemy view only; boss, chest
; and orb overlays differ.
RAM_ENEMY_SLOT1_MAGIC_RESISTANCE_ELEMENTS = $7EE7A3
; Enemy - Evade rate information:L568 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_EVASION_RATE = $7EE7A4
; Enemy - Defense Size: 2 bytes. information:L569 Little-endian extent inferred from adjacent fields
; and/or consuming loads/stores; see verification anchors for specifically checked fields. Ordinary
; enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_DEFENSE = $7EE7A5
; Enemy - Magic evade rate information:L570 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_MAGIC_EVASION_RATE = $7EE7A7
; Enemy - Magic defense Size: 2 bytes. information:L571 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_MAGIC_DEFENSE = $7EE7A8
; Enemy - Status character is immune against Size: 2 bytes. information:L572 Little-endian extent
; inferred from adjacent fields and/or consuming loads/stores; see verification anchors for
; specifically checked fields. Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_STATUS_IMMUNITY = $7EE7AA
; Enemy - Target information:L573 Ordinary enemy view only; boss, chest and orb overlays differ.
; $C1138B clears the target to $FF, calls $C10A11, then retains a non-$FF result. Observed in both
; rescue ACT2 captures.
RAM_ENEMY_SLOT1_TARGET = $7EE7AC
; Enemy - Magic target information:L574 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_MAGIC_TARGET = $7EE7AD
; Enemy - Weapon enhancement level in low nybble, moon energy counter in high nybble
; information:L575 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_WEAPON_ENHANCEMENT_AND_MOON_ENERGY = $7EE7AE
; Enemy - Sound played information:L576 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_SOUND_PLAYED = $7EE7AF
; Enemy - Stat enhancements (1=Defense up, 2=Defense down, 4=Evade up, 8=Evade down, 16=Hit up,
; 32=Hit down, 64=Attack up, 128=Attack down) information:L577 Ordinary enemy view only; boss, chest
; and orb overlays differ.
RAM_ENEMY_SLOT1_STAT_ENHANCEMENTS = $7EE7B0
; Enemy - Status 2 (1=Falling asleep, 2=Can't be thrown, 4=Remedy cast, 8=Hit with spell while dead,
; 10=Shield, 20=On jump tile, 40=Reflect, 80=Chest) information:L578 Ordinary enemy view only; boss,
; chest and orb overlays differ.
RAM_ENEMY_SLOT1_SECONDARY_STATUS_FLAGS = $7EE7B1
; Enemy - Slow, tangled, sleep, freeze, petrify timer information:L579 Ordinary enemy view only;
; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_SLOW_TANGLE_SLEEP_FREEZE_PETRIFY_TIMER = $7EE7B2
; Enemy - Silence, stop timer information:L580 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_SILENCE_STOP_TIMER = $7EE7B3
; Enemy - Hurt timer information:L581 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_HURT_TIMER = $7EE7B4
; Enemy - Transform, moogle timer information:L582 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_TRANSFORM_MOOGLE_TIMER = $7EE7B5
; Enemy - Poison, burning timer information:L583 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_POISON_BURNING_TIMER = $7EE7B6
; Enemy - Attack timer information:L584 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_ATTACK_TIMER = $7EE7B7
; Enemy - Reflect uses left information:L585 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_REFLECT_USES = $7EE7B8
; Enemy - Main timer information:L586 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_MAIN_TIMER = $7EE7B9
; Enemy - Hit rate timer information:L587 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_HIT_RATE_TIMER = $7EE7BA
; Enemy - Evade rate timer information:L588 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_EVADE_RATE_TIMER = $7EE7BB
; Enemy - Defense timer information:L589 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_DEFENSE_TIMER = $7EE7BC
; Enemy - Shield energy Size: 2 bytes. information:L590 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_SHIELD_ENERGY = $7EE7BD
; Enemy - Shield defense information:L591 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_SHIELD_DEFENSE = $7EE7BF
; Enemy - Weapon levels (only 1 for enemy) information:L592 Only the start is mapped here. The
; buffer extent/component layout is not established; following gaps remain unknown. Ordinary enemy
; view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_WEAPON_LEVELS = $7EE7C0
; Enemy - Money Size: 2 bytes. information:L427-L629; EnemyRewards view. Ordinary enemy view only;
; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_MONEY_REWARD = $7EE7C8
; Enemy - Death type flags information:L427-L629; EnemyRewards view. Ordinary enemy view only; boss,
; chest and orb overlays differ.
RAM_ENEMY_SLOT1_DEATH_TYPE_FLAGS = $7EE7CA
; Enemy - Chest rate and run flag information:L427-L629; EnemyRewards view. Ordinary enemy view
; only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_CHEST_DROP_CHANCE = $7EE7CE
; Enemy - Chest trap type plus one information:L427-L629; EnemyRewards view. Ordinary enemy view
; only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_CHEST_TRAP_TYPE_PLUS_ONE = $7EE7CF
; Enemy - Head armor information:L606 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_HEAD_ARMOR = $7EE7E0
; Enemy - Body armor information:L607 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_BODY_ARMOR = $7EE7E1
; Enemy - Hand armor information:L608 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_ARM_ARMOR = $7EE7E2
; Enemy - Weapon information:L609 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_WEAPON = $7EE7E3
; Enemy - Weapon type information:L610 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_WEAPON_TYPE = $7EE7E4
; Enemy - Hurt action information:L611 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_HURT_ACTION = $7EE7E5
; Enemy - Mana power information:L612 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_MANA_POWER = $7EE7E6
; Enemy - Saved ordinary actor type used to restore status appearance at C8E58F; girl retains 81
; while current type is E5. information:L613 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_ORIGINAL_CHARACTER = $7EE7E7
; Enemy - Weapon 1 information:L614 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_WEAPON_1 = $7EE7E8
; Enemy - Weapon 2 information:L615 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_WEAPON_2 = $7EE7E9
; Enemy - Last attacker information:L616 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_LAST_ATTACKER = $7EE7EC
; Enemy - Recover counter information:L617 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_RECOVERY_COUNTER = $7EE7ED
; Enemy - Previous status Size: 2 bytes. information:L618 Little-endian extent inferred from
; adjacent fields and/or consuming loads/stores; see verification anchors for specifically checked
; fields. Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_PREVIOUS_STATUS_FOR_UPDATE = $7EE7EE
; Enemy - Attacker information:L619 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_ATTACKER = $7EE7F0
; Enemy - HP Damage Size: 2 bytes. information:L620 Little-endian extent inferred from adjacent
; fields and/or consuming loads/stores; see verification anchors for specifically checked fields.
; Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_PENDING_HP_DAMAGE = $7EE7F1
; Enemy - Queued unsigned HP recovery, applied later and clamped to max HP. Cup of Wishes also sets
; current HP immediately, then queues max HP for the later display path. Size: 2 bytes.
; information:L621 Little-endian extent inferred from adjacent fields and/or consuming loads/stores;
; see verification anchors for specifically checked fields. Ordinary enemy view only; boss, chest
; and orb overlays differ.
RAM_ENEMY_SLOT1_PENDING_HP_RECOVERY = $7EE7F3
; Enemy - MP Damage information:L622 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_PENDING_MP_DAMAGE = $7EE7F5
; Enemy - MP Heal information:L623 Ordinary enemy view only; boss, chest and orb overlays differ.
RAM_ENEMY_SLOT1_PENDING_MP_RECOVERY = $7EE7F6
; Enemy - Status inflict rate information:L624 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_STATUS_INFLICT_RATE = $7EE7F7
; Enemy - Actor update request bits; C8E59F sets bit 01 when restoring a changed visual type
; (revival girl E5 to 81). information:L625 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_UPDATE_FLAGS = $7EE7FA
; Enemy - Character flags (1=Shadow, 2=Frozen, 4=Opening chest, 8=Interrupted, 10=Inanimate, 20=NPC,
; 40=Boss, 80=Player) information:L626 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_CHARACTER_FLAGS = $7EE7FB
; Enemy - Pause timer information:L627 Ordinary enemy view only; boss, chest and orb overlays
; differ.
RAM_ENEMY_SLOT1_PAUSE_TIMER = $7EE7FC
; Enemy - Enemy black magic strength information:L628 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_ENEMY_BLACK_MAGIC_STRENGTH = $7EE7FD
; Enemy - Enemy white magic strength information:L629 Ordinary enemy view only; boss, chest and orb
; overlays differ.
RAM_ENEMY_SLOT1_ENEMY_WHITE_MAGIC_STRENGTH = $7EE7FE
; Enemy - Start of ordinary enemy/NPC slot 2; also temporary room-loader entity count before this
; slot is initialized. The loader uses E802/E804 for the entity ROM pointer. information:L413;
; som.md RAM table. Record stride $200. Apply Character / EnemyRewards relative offsets. Only the
; anchor byte is entered here to avoid overlapping fields.
RAM_ENEMY_SLOT2_RECORD = $7EE800
; Enemy - Start of ordinary enemy/NPC slot 3. information:L413; som.md RAM table. Record stride
; $200. Apply Character / EnemyRewards relative offsets. Only the anchor byte is entered here to
; avoid overlapping fields.
RAM_ENEMY_SLOT3_RECORD = $7EEA00

; System - $0400, base used for byte-offset queue links Size: 2 bytes. boot-screen.
RAM_BOOT_PPU_WRITE_POOL_BASE = $7F02D6
; System - Allocator/recycler free-list pointer Size: 2 bytes. boot-screen.
RAM_BOOT_PPU_WRITE_FREE_HEAD = $7F02D8
; System - Observed pending write queue sentinel/link Size: 2 bytes. boot-screen.
RAM_BOOT_PPU_PENDING_HEAD = $7F02DE
; System - Tail updated when enqueuing a register write Size: 2 bytes. boot-screen.
RAM_BOOT_PPU_PENDING_TAIL = $7F02E0
; System - $0380, backing register values Size: 2 bytes. boot-screen.
RAM_BOOT_PPU_SHADOW_PTR = $7F02E2
; System - $2700, consumed by map builder and DMA queue Size: 2 bytes. boot-screen.
RAM_BOOT_BG2_TILEMAP_PTR = $7F0306
; System - $0000, destination of shared tile upload Size: 2 bytes. boot-screen.
RAM_BOOT_BG2_CHARACTER_VRAM_WORD = $7F0308
; System - $1480, palette source/animation buffer Size: 2 bytes. boot-screen.
RAM_BOOT_BG2_PALETTE_PTR = $7F030A
; System - $20, high byte for expanded tilemap entries boot-screen.
RAM_BOOT_BG2_TILE_ATTRIBUTES = $7F0310
; System - Zero before IPL task; set to 1 after its completion message boot-screen.
RAM_BOOT_AUDIO_READY = $7F0316
; System - First shadow byte, read by brightness faders boot-screen.
RAM_BOOT_INIDISP_SHADOW = $7F0380
; System - CGRAM colors 0-15; animated slice starts $1490 Size: 32 bytes. boot-screen.
RAM_BOOT_BG2_PALETTE = $7F1480
; System - Both Squaresoft logo / title uploads use this allocation Size: 2048 bytes. boot-screen.
RAM_BOOT_BG2_TILEMAP_BUFFER = $7F2700
; System - 192 four-byte expanded metatile properties; bit 15 selects per-instance cloning. Size:
; 768 bytes.
RAM_MAP_LAYER1_TILE_PROPERTIES = $7FB800
; System - 64 four-byte property slots for runtime tile IDs C0..FF. Size: 256 bytes.
RAM_MAP_LAYER1_PRIVATE_PROPERTIES = $7FBB00
; System - Second layer: 192 four-byte expanded metatile properties. Size: 768 bytes.
RAM_MAP_LAYER2_TILE_PROPERTIES = $7FBC00
; System - Second-layer private properties for tile IDs C0..FF. Size: 256 bytes.
RAM_MAP_LAYER2_PRIVATE_PROPERTIES = $7FBF00
; System - 192 metatiles, four little-endian SNES tile words each; raw source for rendered map
; edges. Size: 1536 bytes.
RAM_MAP_LAYER1_METATILE_WORDS = $7FC000
; System - 64 mutable copies of four SNES tile words, selected by tile IDs C0..FF. Size: 512 bytes.
RAM_MAP_LAYER1_PRIVATE_METATILE_WORDS = $7FC600
; System - Second-layer 192 metatiles, four little-endian SNES tile words each. Size: 1536 bytes.
RAM_MAP_LAYER2_METATILE_WORDS = $7FC800
; System - Second-layer mutable metatile copies for tile IDs C0..FF. Size: 512 bytes.
RAM_MAP_LAYER2_PRIVATE_METATILE_WORDS = $7FCE00

; Maps - BG1 row strip staging for channel 7 DMA. Two 68-byte rows contain 17 metatiles including a
; seam overlap; top precedes bottom. Size: 136 bytes.
RAM_BG1_TILEMAP_ROW_BUFFER = $7FD000
; Maps - BG2 row strip staging for channel 7 DMA. Two 68-byte rows contain 17 metatiles including a
; seam overlap; top precedes bottom. Size: 136 bytes.
RAM_BG2_TILEMAP_ROW_BUFFER = $7FD100
; Maps - BG1 column strip staging for channel 7 DMA. Two 64-byte columns contain 16 metatiles; each
; is a 32-word circular ring indexed by hardware Y low 8. Size: 128 bytes.
RAM_BG1_TILEMAP_COLUMN_BUFFER = $7FD200
; Maps - BG2 column strip staging for channel 7 DMA. Two 64-byte columns contain 16 metatiles; each
; is a 32-word circular ring indexed by hardware Y low 8. Size: 128 bytes.
RAM_BG2_TILEMAP_COLUMN_BUFFER = $7FD280

