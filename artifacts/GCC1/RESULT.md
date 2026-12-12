# GCC1

- Image = NA (stock 38686736)
- run: https://github.com/Hikari-cs/pccm00-droidspaces-kernel/actions/runs/48938554317

## 关键配置
```
CONFIG_KALLSYMS=y
CONFIG_LOCALVERSION="-perf"
CONFIG_MODVERSIONS=y
```
## 尾部日志
```
 static int five = 5;
            ^
  CC      kernel/utsname_sysctl.o
  CC      kernel/taskstats.o
  CC      kernel/tsacct.o
  CC      kernel/tracepoint.o
In file included from ../include/linux/swap.h:18:0,
                 from ../kernel/taskstats.c:26:
../include/../drivers/soc/oplus/oplus_nandswap/nandswap.h:35:20: warning: function declaration isn't a prototype [-Wstrict-prototypes]
warning: nandswap.h:35
 static inline bool current_is_nswapoutd()
                    ^
../kernel/taskstats.c:483:6: error: #elif with no expression
 #elif
      ^
make[2]: *** [../scripts/Makefile.build:361: kernel/taskstats.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/home/runner/work/pccm00-droidspaces-kernel/pccm00-droidspaces-kernel/kernel/Makefile:1232: kernel] Error 2
make[1]: Leaving directory '/home/runner/work/pccm00-droidspaces-kernel/pccm00-droidspaces-kernel/kernel/out'
make: *** [Makefile:146: sub-make] Error 2
```
