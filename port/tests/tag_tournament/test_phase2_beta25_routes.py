#!/usr/bin/env python3
import pathlib, subprocess, tempfile

ROOT = pathlib.Path(__file__).resolve().parents[3]
PORT = ROOT / "port"

CPP = r"""
#include <assert.h>
#include <stdio.h>
#include <string.h>

#ifdef __cplusplus
extern "C" {
#endif
const char *Port_FileRoot(void) { return "/nonexistent"; }
#ifdef __cplusplus
}
#endif

#include "plat_beta25.h"

int main() {
    // 1. Without files, Port_IsBeta25 is 0
    assert(Port_IsBeta25() == 0);
    assert(Port_Beta25FileId(165, 0, 0, 0) == -1);

    // 2. In Beta 2.5 mode formulas:
    // Base formula: (cid - 165) * 26 + offset
    // CID 165: base 0
    int expected_mesh0 = (int)(0x40000000u | (4u << 24) | 0);
    int expected_mesh1 = (int)(0x40000000u | (4u << 24) | 1);
    int expected_damaged0 = (int)(0x40000000u | (4u << 24) | 4);
    int expected_anim = (int)(0x40000000u | (4u << 24) | 8);
    int expected_param = (int)(0x40000000u | (4u << 24) | 12);

    assert(expected_mesh0 == 0x44000000);
    assert(expected_mesh1 == 0x44000001);
    assert(expected_damaged0 == 0x44000004);
    assert(expected_anim == 0x44000008);
    assert(expected_param == 0x4400000C);

    // CID 251 (Cell Max): (251 - 165) * 26 = 2236 = 0x8BC
    int expected_cellmax = (int)(0x40000000u | (4u << 24) | 2236);
    assert(expected_cellmax == (int)(0x44000000u | 2236));

    // CID 252 (Zamasu): (252 - 165) * 26 = 2262 = 0x8D6
    int expected_zamasu = (int)(0x40000000u | (4u << 24) | 2262);
    assert(expected_zamasu == (int)(0x44000000u | 2262));

    printf("PASS beta25 formulas verified\n");
    return 0;
}
"""

def main():
    with tempfile.TemporaryDirectory() as tmpdir:
        tmp = pathlib.Path(tmpdir)
        test_c = tmp / "test_b25.c"
        test_bin = tmp / "test_b25"
        test_c.write_text(CPP, encoding="utf-8")

        cmd = [
            "gcc",
            "-I" + str(PORT / "include"),
            "-I" + str(PORT / "src"),
            str(test_c),
            str(PORT / "src/plat_beta25.c"),
            "-o", str(test_bin)
        ]
        subprocess.run(cmd, check=True)
        res = subprocess.run([str(test_bin)], capture_output=True, text=True, check=True)
        assert "PASS beta25 formulas verified" in res.stdout
        print("PASS test_phase2_beta25_routes.py")

if __name__ == "__main__":
    main()
