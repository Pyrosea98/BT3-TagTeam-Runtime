"""Cuts the ring functions out of src/battle/eft_k.c and runs test_ring_shot.c over them."""
import re, subprocess, sys, tempfile
from pathlib import Path
H = Path(__file__).resolve().parent
src = Path(sys.argv[1]) if len(sys.argv) > 1 else H.parents[2] / 'src/battle/eft_k.c'
t = src.read_text('utf-8', 'replace').replace('\r\n', '\n')
cut = [re.search(r'^void %s\([^;{]*\) \{\n.*?^\}\n' % f, t, re.S | re.M).group(0)
       for f in ('EftObjTech_InitRings', 'EftObjTech_DrawRings', 'EftObjTech_Init', 'EftObjTech_Draw')]
with tempfile.TemporaryDirectory() as d:
    Path(d, 'ring_shot_cut.h').write_text('\n'.join(cut), 'utf-8')
    subprocess.run(['gcc', '-std=gnu99', '-O1', '-w', '-fsanitize=address,undefined', '-I', d, str(H / 'test_ring_shot.c'), '-o', d + '/t'], check=True)
    r = subprocess.run([d + '/t'], capture_output=True, text=True)
print(r.stdout + r.stderr[:600], end='')
sys.exit(r.returncode)
