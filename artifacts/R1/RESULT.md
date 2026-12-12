# R1

- Image = 53983248 (stock 38686736)
- run: https://github.com/Hikari-cs/pccm00-droidspaces-kernel/actions/runs/48935888773

## 关键配置
```
CONFIG_CGROUP_DEVICE=y
CONFIG_IPC_NS=y
CONFIG_KALLSYMS=y
CONFIG_LOCALVERSION="-perf+"
CONFIG_MODVERSIONS=y
CONFIG_NAMESPACES=y
CONFIG_NET_NS=y
CONFIG_PID_NS=y
CONFIG_POSIX_MQUEUE=y
CONFIG_SYSVIPC=y
CONFIG_UTS_NS=y
```
## 版本串
```
4.14.180-perf+
```
## 尾部日志
```
warning: unknown warning option '-Wno-stringop-overflow'; did you mean '-Wno-shift-overflow'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-restrict' [-Wunknown-warning-option]
warning: unknown warning option '-Wno-maybe-uninitialized'; did you mean '-Wno-uninitialized'? [-Wunknown-warning-option]
warning: unknown warning option '-Werror=designated-init' [-Wunknown-warning-option]
warning: unknown warning option '-Wno-packed-not-aligned'; did you mean '-Wno-over-aligned'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-pointer-to-enum-cast'; did you mean '-Wno-pointer-compare'? [-Wunknown-warning-option]
13 warnings generated.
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
