"""Round 169: the names the character finder understands (port/include/mod_select_finder.inc)."""
import pathlib, re, subprocess, tempfile
root = pathlib.Path(__file__).resolve().parents[3]
src = (root / "port/include/mod_select_finder.inc").read_text(encoding="utf-8")
part = src[src.index("static int fd_word("):src.index("static void fd_add(")]
yes = [("ANDROIDE 18 SUPER", "NUMERO 18"), ("ANDROID 18", "C18"), ("FREEZER GOLDEN", "FRIEZA DORADO"), ("KRILLIN", "KRILIN"),
       ("GOKU SUPER SAIYAJIN 4", "GOKU SSJ4"), ("GOKU SUPER SAIYAJIN 4", "SUPER SAIYAN 4"), ("VEGETA SUPER SAIYAN BLUE", "VEGETA AZUL"),
       ("MAJIN BUU", "BOO"), ("GOKU EARLY", "GOK"), ("TENSHINHAN NEW HOPE", "TIEN")]
no = [("GOKU EARLY", "VEGETA"), ("ANDROID 17", "C18"), ("GOKU SUPER SAIYAJIN 4", "SSJ3"), ("KRILLIN", "KRILLIN SSJ")]
body = "".join('if(!fd_match("%s","%s")){printf("FAIL: %s / %s\\n");bad=1;}' % (a, b, b, a) for a, b in yes)
body += "".join('if(fd_match("%s","%s")){printf("FAIL: %s finds %s\\n");bad=1;}' % (a, b, b, a) for a, b in no)
with tempfile.TemporaryDirectory() as t:
    c = pathlib.Path(t, "t.c"); c.write_text("#include <stdio.h>\n" + part + "int main(void){int bad=0;" + body + "return bad;}", encoding="utf-8")
    subprocess.run(["cc", "-std=c99", "-Wall", "-Werror", "-fsanitize=address,undefined", str(c), "-o", t + "/t"], check=True)
    subprocess.run([t + "/t"], check=True)
print("PASS finder names:", len(yes) + len(no))
