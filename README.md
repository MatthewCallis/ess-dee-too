# Secret of Mana Disassembly

## Building

Open this folder in [VS Code with the Uttori ASM](https://marketplace.visualstudio.com/items?itemName=uttori.uttori-asm-vscode) extension and run **Build Binary**. The root `uttori-asm.config.json` sets the entry point and output path. It loads the bundled `snes` plugin first so the SNES target is available when `secret-of-mana` registers its asset formats.

For an optional terminal build, install the [Uttori ASM CLI](https://www.npmjs.com/package/uttori-asm) and run it from this folder.

```sh
npm install -g uttori-asm
mkdir -p build
uttori-asm assemble main.asm build/ess-dee-too.sfc --debug
```

The ROM and its debug map are written to the `build/` directory. The unmodified source builds to a 2 MiB ROM with SHA-256 `4c15013131351e694e05f22e38bb1b3e4031dedac77ec75abecebe8520d82d5f`.

## Debugging in VS Code

1. Open this folder in a trusted workspace with an Uttori Assembly extension that supports `buildBeforeLaunch`.
2. Install the debugger-enabled [signed ares macOS app](https://github.com/uttori/ares/releases/tag/v2026-12-13-17-20) or build it [from source]([Uttori ASM ares fork](https://github.com/uttori/ares/tree/uttori-asm-integration)). For a game window, use a desktop build.
3. Select **Debug Ess Dee Too (ares)** in Run and Debug and press **F5**. On the first launch, select **ares**, its runtime manifest, the emulator executable or macOS app, and the runtime directory. VS Code remembers these paths locally for this folder. Run **Assembly: Configure Emulator Runtime** to change them.

F5 uses the extension's bundled assembler to build `main.asm` and launches the resulting ROM with its matching debug map. No separate CLI installation is needed in VS Code. The debugger pauses at entry. Set a breakpoint on an instruction with **F9** and press **F5** to continue. SRAM and save states stay under `.uttori-local/saves/`.
