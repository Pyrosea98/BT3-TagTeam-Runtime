"""Round 142: the table of bars (health, ki, blast) has one size everywhere. With 1024 rows announced out of 2048, every fighter
from 330 on fought with the bars of Goku (Fin)."""
import re
from pathlib import Path
R = Path(__file__).resolve().parents[3]
mgr = (R / 'src/battle/btl_char_mgr.c').read_text(encoding='utf-8', errors='replace')
b8 = (R / 'port/src/plat_beta8.c').read_text(encoding='utf-8', errors='replace')
fig = (R / 'port/src/plat_fighters.c').read_text(encoding='utf-8', errors='replace')
said = int(re.search(r'Port_Beta8MultiverseGaugeRows\(\(int\*\)gBtlChars->tbl\[4\], (\d+)\)', mgr)[1])
body = b8[b8.index('int *Port_Beta8MultiverseGaugeRows('):]
body = body[:body.index('\n}')]
need = int(re.search(r'count>=(\d+)&&rows', body)[1])
size = int(re.search(r'extended\[(\d+)\*4\]', body)[1])
table = int(re.search(r'sExtendedParamTbl\[(\d+) \* 4\]', fig)[1])
ok = said == need == size == table
print('PASS' if ok else 'FAIL', '142C the bars of every fighter reach the fight', said, need, size, table)
raise SystemExit(not ok)
