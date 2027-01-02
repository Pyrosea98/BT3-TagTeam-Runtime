# Native source · nightly-20270101-hf3-16f2c1ad

This source release extends 6bb6e4a76e28897ff818b32fad9d41d500a2371a. The runtime object map, the effective source paths for its changed units, link arguments and checksums are in SOURCE_REVISION.json. The previous release's preprocessed native units take precedence over generic headers. Use the files in port/release/effective-native for those units. The authored source tree contains older versions of several routines. Do not generate replacements from a historical CPU or form planner header. This snapshot omits compiled objects and obsolete LLVM intermediates.

Use the Win64 port toolchain with SDL3, mingw-w64, clang/LLVM, Python 3 and the existing ABI wrappers. Configure BT3_CC=win64. Compile native .i files as cpp-output with the flags from undefined.variant(undefined.CC), omitting forced header pairs. Apply irfix.fix before llc -O2 -filetype=obj -relocation-model=static. Use the original host build for C/C++ and generated glue from port/release/effective-generated, with the current headers in port/build/gen/gs taking precedence. Preserve the Sim Dragon route of the base. Rename _ZL9dragonRun to Port_SimRunSnapshot, globalize it and retain the original-function routes for Port_DragonPrepareFight and Port_DragonResult used by the ABI wrappers.

1. Use port/src/gs/gs702.c for gs_gs_draw.o. Compile opcion.cpp as C++17, -O2 -fno-pic, with the supplied ImGui includes. Compile spread.cpp as C++17, -O3 -ffast-math -fno-exceptions -fno-rtti with the same includes, producing nova.o.
2. Preserve the BtlCharApi_GetChara to Port_KiVisualChara relocation change in battle_btl_char_fx.o. For battle_eft_n.o use the final effective source. In pc_plat_fighters.o rename BtlCharApi_GetRadius to Port_AssistRadiusWin64 and Port_AssistCommitPosition to Port_AssistCommitWin64 using objcopy --redefine-sym.
3. Use the 369 normal units plus the two additional objects and the complete link arguments from the map. Run the port link, make_state and make_dat steps with the user's own compatible game data. Retain the data-read addresses for this exact link. No proprietary installation or private game archive is part of these sources.

The sealed EXE, DAT and MEM are a single set. Object hashes describe the tested set. This source snapshot has not been independently rebuilt to prove bitwise reproducibility. See LICENSE, LICENSE-MIT, the existing third-party notices and CREDITOS.md.

## Win64 conversion helpers

Before the final link, assemble the following source as convert.s using x86_64-w64-mingw32-as convert.s -o convert.o. Compile battle_btl_char_member.i into part.o as above, then use x86_64-w64-mingw32-ld -r part.o convert.o -o battle_btl_char_member.o.

~~~asm
.text
.globl __floatdisf
__floatdisf:
 cvtsi2ssq %rcx,%xmm0
 movd %xmm0,%eax
 ret
.globl __floatdidf
__floatdidf:
 cvtsi2sdq %rcx,%xmm0
 movq %xmm0,%rax
 ret
.globl __fixsfdi
__fixsfdi:
 movd %ecx,%xmm0
 cvttss2siq %xmm0,%rax
 ret

~~~
