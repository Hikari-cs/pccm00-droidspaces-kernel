# PROBEA

- Image = NA (stock 38686736)
- run: https://github.com/Hikari-cs/pccm00-droidspaces-kernel/actions/runs/48939299304

## 注入的探针
```
673-	 */
674-	console_init();
675:	panic("PROBEA: console_init reached");
676-	if (panic_later)
677-		panic("Too many boot %s vars at `%s'", panic_later,
```
## 关键配置
```
CONFIG_CGROUP_DEVICE=y
CONFIG_IPC_NS=y
CONFIG_KALLSYMS=y
CONFIG_KALLSYMS_BASE_RELATIVE=y
CONFIG_LOCALVERSION="-perf"
CONFIG_MODVERSIONS=y
CONFIG_NAMESPACES=y
CONFIG_PID_NS=y
CONFIG_POSIX_MQUEUE=y
CONFIG_SYSVIPC=y
```
## 尾部日志
```
warning: unknown warning option '-Wno-format-truncation' [-Wunknown-warning-option]
warning: unknown warning option '-Wno-format-overflow'; did you mean '-Wno-shift-overflow'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-attribute-alias'; did you mean '-Wno-attributes'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-undefined-optimized'; did you mean '-Wno-undefined-inline'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-stringop-truncation'; did you mean '-Wno-string-conversion'? [-Wunknown-warning-option]
warning: unknown warning option '-Werror=designated-init' [-Wunknown-warning-option]
warning: unknown warning option '-Wno-packed-not-aligned'; did you mean '-Wno-over-aligned'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-pointer-to-enum-cast'; did you mean '-Wno-pointer-compare'? [-Wunknown-warning-option]
9 warnings generated.
9 warnings generated.
  AR      drivers/platform/msm/ipa/ipa_v3/ipat.o
9 warnings generated.
9 warnings generated.
  AR      drivers/platform/msm/ipa/ipa_v3/built-in.o
  AR      drivers/platform/msm/ipa/built-in.o
  AR      drivers/platform/msm/built-in.o
  AR      drivers/platform/built-in.o
make[1]: *** [/home/runner/work/pccm00-droidspaces-kernel/pccm00-droidspaces-kernel/kernel/Makefile:1232: drivers] Error 2
make[1]: Leaving directory '/home/runner/work/pccm00-droidspaces-kernel/pccm00-droidspaces-kernel/kernel/out'
make: *** [Makefile:146: sub-make] Error 2
```
