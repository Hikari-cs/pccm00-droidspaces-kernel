#!/bin/bash
# build-fixes.sh - OPPO SM8150 4.14.180 源码在 Ubuntu 22.04 + Clang 11 下的编译修复
# 已从 OnePlus 版本精简: 剔除 OPPO 源码中不存在的 oplus_healthinfo / charger_ic / xt_qtaguid 修复。
# 每个修复都做了文件存在性判断, 缺失时自动跳过, 不会导致编译中断。
# 由 GitHub Actions 工作流在内核源码树根目录调用。
set -e

echo "[*] Applying build fixes for OPPO SM8150 4.14.180 ..."

# Fix 1: gcc-wrapper.py Python 2 -> Python 3 (Ubuntu 22.04 只有 Python 3)
if grep -q 'python2' scripts/gcc-wrapper.py 2>/dev/null; then
  cp "$GITHUB_WORKSPACE/scripts/gcc-wrapper.py" scripts/gcc-wrapper.py
  chmod +x scripts/gcc-wrapper.py
  echo "[+] Fix 1: gcc-wrapper.py Python2 -> Python3"
else
  echo "[=] Fix 1: gcc-wrapper.py 无需替换"
fi

# Fix 2: 全局放宽 -Werror (2019 年高通代码在新工具链下会产生告警)
python3 - <<'PYEOF'
from pathlib import Path
import re
root = Path(".")
count = 0
for path in list(root.rglob("Makefile")) + list(root.rglob("Kbuild")):
    if not path.is_file() or "out" in path.parts:
        continue
    try:
        text = path.read_text()
    except Exception:
        continue
    new = text
    new = new.replace("-Werror-implicit-function-declaration",
                      "-Wno-error=implicit-function-declaration")
    new = re.sub(r"(?<![A-Za-z0-9_-])-Werror=([A-Za-z0-9_-]+)",
                 r"-Wno-error=\1", new)
    new = re.sub(r"(?<![A-Za-z0-9_-])-Werror(?![=A-Za-z0-9_-])",
                 "-Wno-error", new)
    if new != text:
        path.write_text(new)
        count += 1
print(f"[+] Fix 2: -Werror relaxed in {count} files")
PYEOF

# Fix 3: selinux_state 的 __rticdata 段属性会导致重定位溢出 (OPPO 源码已无此属性则跳过)
if grep -q 'struct selinux_state selinux_state __rticdata;' security/selinux/hooks.c 2>/dev/null; then
  sed -i 's/struct selinux_state selinux_state __rticdata;/struct selinux_state selinux_state;/' \
    security/selinux/hooks.c
  echo "[+] Fix 3: selinux_state __rticdata removed"
else
  echo "[=] Fix 3: selinux_state 无 __rticdata, 跳过"
fi

# Fix 8: KALLSYMS_BASE_RELATIVE 溢出 (打了安全补丁后内核镜像变大)
if grep -q 'default !IA64 && !(TILE && 64BIT)' init/Kconfig 2>/dev/null; then
  sed -i 's/default !IA64 && !(TILE && 64BIT)/default n/' init/Kconfig
  echo "[+] Fix 8: KALLSYMS_BASE_RELATIVE disabled"
else
  echo "[=] Fix 8: KALLSYMS_BASE_RELATIVE 已处理, 跳过"
fi

# Fix 4: ipa_hw_stats.c 里残留的 copy_from_user 未做长度保护
# (OPPO 源码大部分已带 min() guard, 仅个别遗漏, 这里补齐)
if grep -q 'copy_from_user(dbg_buff, ubuf, count)' drivers/platform/msm/ipa/ipa_v3/ipa_hw_stats.c 2>/dev/null; then
  sed -i 's/copy_from_user(dbg_buff, ubuf, count)/copy_from_user(dbg_buff, ubuf, min_t(size_t, count, sizeof(dbg_buff)))/g' \
    drivers/platform/msm/ipa/ipa_v3/ipa_hw_stats.c
  echo "[+] Fix 4: ipa_hw_stats copy_from_user size guard added"
else
  echo "[=] Fix 4: ipa_hw_stats 已含 guard, 跳过"
fi

# Fix 10: Clang 拒绝尖括号相对路径 include (GCC 接受)
python3 - <<'PYEOF'
import re
from pathlib import Path
count = 0
for path in Path(".").rglob("*"):
    if path.suffix not in (".c", ".h", ".S") or "out" in path.parts:
        continue
    try:
        text = path.read_text(errors="ignore")
    except Exception:
        continue
    new = re.sub(r'#(\s*)include\s+<(\.{1,2}/[A-Za-z0-9_./-]+)>', r'#\1include "\2"', text)
    if new != text:
        path.write_text(new)
        count += 1
print(f"[+] Fix 10: fixed {count} files with relative-path angle-bracket includes")
PYEOF

echo "[*] All build fixes applied."
