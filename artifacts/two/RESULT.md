# two-variant v2

- A exit=2 Image=NA (stock 38686736)
- B exit=0 Image=44974096 (stock 38686736)
- run: https://github.com/Hikari-cs/pccm00-droidspaces-kernel/actions/runs/48915454719

## A config diff (syncconfig vs base)
```
```
## A build tail
```
  Synaptics DSX Touchscreen Driver (TOUCHSCREEN_SYNAPTICS_DSX) [N/y/?] n
  Synaptics TCM Touchscreen Driver (TOUCHSCREEN_SYNAPTICS_TCM) [N/y/?] n
  OPLUS platform tp module used (TOUCHPANEL_MTK_PLATFORM) [N/y/?] n
  mk6360 pmic init (TOUCHPANEL_LATE_INIT) [N/y/?] n
  OPLUS touchpanel driver update qos (TOUCHIRQ_UPDATE_QOS) [Y/n/?] y
  OPLUS platform tp module used (TOUCHPANEL_NEW_SET_IRQ_WAKE) [N/y/?] n
  OPLUS tp module (TOUCHPANEL_OPLUS) [Y/n/?] y
  OPLUS apk node create (OPLUS_TP_APK) [N/y/?] n
  Multiple noflash TPs using (TOUCHPANEL_MULTI_NOFLASH) [N/y/?] n
  TP Synaptics_IC enable or not for OPLUS (TOUCHPANEL_SYNAPTICS) [Y/n/?] y
  TP Synaptics_IC enable or not for OPLUS (TOUCHPANEL_FOCAL) [N/y/?] n
  TP Synaptics_IC enable or not for OPLUS (TOUCHPANEL_GOODIX) [N/y/?] n
  TP Nova_IC enable or not for OPLUS (TOUCHPANEL_NOVA) [Y/n/?] y
  TP HIMAX_IC enable or not for OPLUS (TOUCHPANEL_HIMAX) [N/y/?] n
  TP samsung IC enable or not for OPLUS (TOUCHPANEL_SAMSUNG) [Y/n/?] y
  TP ilitek IC enable or not for OPLUS (TOUCHPANEL_ILITEK) [N/y/?] n
  TP chipone IC enable or not for OPLUS (TOUCHPANEL_CHIPONE) [N/y/?] (NEW) aborted!

Console input/output is redirected. Run 'make oldconfig' to update configuration.

make[3]: *** [../scripts/kconfig/Makefile:40: silentoldconfig] Error 1
make[2]: *** [../Makefile:594: silentoldconfig] Error 2
make[1]: *** No rule to make target 'include/config/auto.conf', needed by 'include/config/kernel.release'.  Stop.
make[1]: Leaving directory '/home/runner/work/pccm00-droidspaces-kernel/pccm00-droidspaces-kernel/kernel/outA'
make: *** [Makefile:146: sub-make] Error 2
```
## B build tail
```
10 warnings generated.
warning: unknown warning option '-Wno-frame-address'; did you mean '-Wno-address'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-format-truncation' [-Wunknown-warning-option]
warning: unknown warning option '-Wno-format-overflow'; did you mean '-Wno-shift-overflow'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-int-in-bool-context'; did you mean '-Wno-gnu-include-next'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-attribute-alias'; did you mean '-Wno-attributes'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-undefined-optimized'; did you mean '-Wno-undefined-inline'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-stringop-truncation'; did you mean '-Wno-string-conversion'? [-Wunknown-warning-option]
warning: unknown warning option '-Werror=designated-init' [-Wunknown-warning-option]
warning: unknown warning option '-Wno-packed-not-aligned'; did you mean '-Wno-over-aligned'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-pointer-to-enum-cast' [-Wunknown-warning-option]
10 warnings generated.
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
make[1]: Leaving directory '/home/runner/work/pccm00-droidspaces-kernel/pccm00-droidspaces-kernel/kernel/outB'
```
