#!/usr/bin/env python3
"""Round 131: whoever keeps hurting a CPU from afar, and team play, inside the real brain (stub state of test_phase3_cpu_brain.py)."""
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'r130'))
import test_brain_r130 as A
B = A.B
B.M = r"""
int main(void) { int i;
    setup(4); pos[0][0] = 0; pos[1][0] = 20; pos[3][0] = 60; gauges[1].health = gauges[3].health = 90000; frame = 26000;
    assert(Port_CpuBrainTarget(0, 1) == 1); puts("PASS 131M: two equals: the near one");
    for (i = 0; i < 12; i++) { frame = 26010 + i * 5; Port_CpuGrudge(3, 0); } assert(Port_CpuBrainTarget(0, 1) == 3); puts("PASS 131N: the far one that keeps hitting it breaks its choice");
    setup(4); pos[0][0] = 0; pos[1][0] = 20; pos[3][0] = 60; gauges[1].health = gauges[3].health = 90000; frame = 27000; assert(Port_CpuBrainTarget(0, 1) == 1); puts("PASS 131O: seconds later it is forgotten");
    frame = 100; assert(!ct_r131_grudge(0, 3)); Port_CpuGrudge(3, 0); assert(ct_r131_grudge(0, 3) == 1 && !ct_r131_grudge(0, 1)); Port_CpuGrudge(-1, 0); Port_CpuGrudge(3, 99);
    frame = 30000; assert(ct_act_ok(0, 0x34)); busy131 = 1; assert(!ct_act_ok(0, 0x34) && ct_act_ok(1, 0x34)); assert(Port_CpuTransformSlot(&actors[0]) == -1); busy131 = 0; puts("PASS 131Q: in team play the brain asks for nothing else");
    return 0;
}
"""
B.H = B.H.replace('static int noted_n;\n', 'static int noted_n, busy131; int Port_TeamPlayBusy(int w) { return busy131 && w == 0; }\n', 1)
if __name__ == '__main__':
    sys.exit(B.main())
