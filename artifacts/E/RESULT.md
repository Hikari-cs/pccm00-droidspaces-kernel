# E (clang 10.0.7 + oldconfig faithful + ns)

- Image = 44976144 (stock 38686736, delta 6289408)
- run: https://github.com/Hikari-cs/pccm00-droidspaces-kernel/actions/runs/48917611069

## 关键配置
```
CONFIG_CGROUP_DEVICE=y
CONFIG_IPC_NS=y
CONFIG_KALLSYMS=y
CONFIG_KALLSYMS_ALL=y
CONFIG_KALLSYMS_BASE_RELATIVE=y
CONFIG_LOCALVERSION="-perf"
CONFIG_MODVERSIONS=y
CONFIG_NAMESPACES=y
CONFIG_NET_NS=y
CONFIG_PID_NS=y
CONFIG_POSIX_MQUEUE=y
CONFIG_RELOCATABLE=y
CONFIG_SECCOMP=y
CONFIG_SECCOMP_FILTER=y
CONFIG_SYSVIPC=y
CONFIG_UTS_NS=y
```
## 与原厂 config 漂移
```
344d343
< # CONFIG_CGROUP_DEVICE is not set
1561a1561
> # CONFIG_MODULE_SIG_FORCE is not set
1945d1944
< # CONFIG_PID_NS is not set
1985d1983
< # CONFIG_POSIX_MQUEUE is not set
2757d2754
< # CONFIG_SYSVIPC is not set
2827c2824
< # CONFIG_TOUCHPANEL_ALGORITHM is not set
---
> # CONFIG_TOUCHPANEL_CHIPONE is not set
2835a2833
> # CONFIG_TOUCHPANEL_NOVA_NT36523_NOFLASH is not set
2851a2850
> # CONFIG_TOUCHPANEL_SYNAPTICS_TD4160 is not set
3441a3441
> CONFIG_CGROUP_DEVICE=y
3974a3975
> CONFIG_IPC_NS=y
4142d4142
< CONFIG_MODULE_SIG_FORCE=y
4537a4538
> CONFIG_PID_NS=y
4558a4560,4561
> CONFIG_POSIX_MQUEUE=y
> CONFIG_POSIX_MQUEUE_SYSCTL=y
4920a4924,4926
> CONFIG_SYSVIPC=y
> CONFIG_SYSVIPC_COMPAT=y
> CONFIG_SYSVIPC_SYSCTL=y
4953a4960
> CONFIG_TOUCHPANEL_NT_PEN_SUPPORT=y
```
## 构建尾部
```
warning: unknown warning option '-Wno-pointer-to-enum-cast'; did you mean '-Wno-pointer-compare'? [-Wunknown-warning-option]
9 warnings generated.
warning: unknown warning option '-Wno-frame-address'; did you mean '-Wno-address'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-format-truncation' [-Wunknown-warning-option]
warning: unknown warning option '-Wno-format-overflow'; did you mean '-Wno-shift-overflow'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-attribute-alias'; did you mean '-Wno-attributes'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-undefined-optimized'; did you mean '-Wno-undefined-inline'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-stringop-truncation'; did you mean '-Wno-string-conversion'? [-Wunknown-warning-option]
warning: unknown warning option '-Werror=designated-init' [-Wunknown-warning-option]
warning: unknown warning option '-Wno-packed-not-aligned'; did you mean '-Wno-over-aligned'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-pointer-to-enum-cast'; did you mean '-Wno-pointer-compare'? [-Wunknown-warning-option]
9 warnings generated.
  AR      init/built-in.o
  AR      built-in.o
  LD      vmlinux.o
  MODPOST vmlinux.o
WARNING: EXPORT symbol "gsi_write_channel_scratch" [vmlinux] version generation failed, symbol will not be versioned.
  KSYM    .tmp_kallsyms1.o
  KSYM    .tmp_kallsyms2.o
  LD      vmlinux
  SORTEX  vmlinux
  SYSMAP  System.map
find: ‘arch/arm64/boot/dts/’: No such file or directory
  OBJCOPY arch/arm64/boot/Image
make[1]: Leaving directory '/home/runner/work/pccm00-droidspaces-kernel/pccm00-droidspaces-kernel/kernel/out'
```
