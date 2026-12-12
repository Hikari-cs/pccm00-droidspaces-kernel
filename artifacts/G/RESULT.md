# G

- Image = 36585488 (stock 38686736, delta -2101248)
- run: https://github.com/Hikari-cs/pccm00-droidspaces-kernel/actions/runs/48920597848

## 关键配置
```
CONFIG_CGROUP_DEVICE=y
CONFIG_IPC_NS=y
CONFIG_LOCALVERSION="-perf"
CONFIG_MODVERSIONS=y
CONFIG_NAMESPACES=y
CONFIG_PID_NS=y
CONFIG_POSIX_MQUEUE=y
CONFIG_SYSVIPC=y
CONFIG_UTS_NS=y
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
  AR      init/built-in.o
  AR      built-in.o
  LD      vmlinux.o
  MODPOST vmlinux.o
WARNING: EXPORT symbol "gsi_write_channel_scratch" [vmlinux] version generation failed, symbol will not be versioned.
  LD      vmlinux
  SORTEX  vmlinux
  SYSMAP  System.map
find: ‘arch/arm64/boot/dts/’: No such file or directory
  OBJCOPY arch/arm64/boot/Image
make[1]: Leaving directory '/home/runner/work/pccm00-droidspaces-kernel/pccm00-droidspaces-kernel/kernel/out'
```
