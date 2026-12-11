# PCCM00 Droidspaces + KernelSU 内核云编译模板

为 **OPPO Reno 10倍变焦版**（PCCM00 / CPH1919，骁龙 855 / SM8150，4.14.180 内核）云端编译一个支持 **Droidspaces 容器** 和 **KernelSU** 的内核。

## 为什么需要它

你的手机原厂内核缺少 `CONFIG_PID_NS` / `CONFIG_IPC_NS` / `CONFIG_SYSVIPC` / `CONFIG_POSIX_MQUEUE`，Droidspaces App 自检直接报「内核不支持」。这套模板在 GitHub Actions 上用官方源码重新编译内核并打开这些选项，产出 AnyKernel3 刷机包。

- 源码：`oppo-source/android_kernel_oppo_sm8150` 分支 `oppo/sm8150_s_12.1_oppo_reno10`（4.14.180，与你手机 `/proc/config.gz` 821 项共同配置仅差 1 项）
- Root 方案：KernelSU-Next（legacy 分支，适配非 GKI 4.14 内核）
- 配置基线：直接从你手机提取的 `/proc/config.gz`（`kernel-config-base`），保留全部官方调优
- 刷机包：AnyKernel3，只替换 boot 内核，保留原 ramdisk（含现有 Magisk）

## 使用方法

### 1. 上传到 GitHub

1. 在 GitHub 新建一个 **public** 仓库（名字随意，例如 `pccm00-droidspaces-kernel`）。
2. 把本目录（`github-actions-pccm00`）里的**全部内容**上传到该仓库根目录，包括隐藏的 `.github/` 目录。
   - 注意：`.github` 是隐藏文件夹，用 `git` 推送或勾选「显示隐藏文件」后拖入。
   - 上传后的结构应为：
     ```
     <repo>/
       .github/workflows/build.yml
       kernel-config-base
       patches/manual-hooks.patch
       patches/01.fix_kernel_panic_in_xt_qtaguid.patch
       patches/02.fix_restore_cgroup.patch
       patches/droidspaces.config
       scripts/build-fixes.sh
       scripts/gcc-wrapper.py
       README.md
     ```

### 2. 触发编译

1. 打开仓库的 **Actions** 标签页。首次进入需要点击绿色按钮启用工作流（"I understand my workflows, go ahead and enable them"）。
2. 左侧选择 **Build OPPO Reno 10x Zoom (PCCM00) Kernel - KSU + Droidspaces**。
3. 点击右侧 **Run workflow** → 保持默认参数 → 再点 **Run workflow**。
4. 等待编译（约 10–25 分钟）。点击正在运行的任务可实时看日志。

### 3. 下载产物

编译完成后，在任务页面底部的 **Artifacts** 下载：

- `PCCM00-droidspaces-kernel` → 解压得到 `AnyKernel3-PCCM00-droidspaces-ksu.zip`（**刷机包**）
- `build-log` → 编译日志（失败时排查用）

### 4. 刷入（谨慎）

> ⚠️ 刷内核有 bootloop 风险。刷入前请确保已备份当前 boot 镜像（PC 上已保存 `downloads/boot_backup.img`），并会用 fastboot 恢复。

1. 把 `AnyKernel3-PCCM00-droidspaces-ksu.zip` 拷到手机。
2. 手机需已解锁 Bootloader（你这台已确认 `orange` / unlocked）。
3. 在 Magisk / KernelSU 管理器中刷入该 AnyKernel3 包，或进 recovery 刷入。
   - 也可在 fastboot 下用解包出的 boot 镜像刷写（PC 端 `fastboot flash boot <img>`）。
4. 刷入后重启。首启可能较慢。

### 5. 验证

开机后回到 Droidspaces App：

1. 重新打开 App → Get Started → 检查 Root Access（KernelSU 授权）。
2. 看主页是否不再显示「内核不支持」。
3. 用终端执行验证 namespace 是否生效：
   ```
   su -c 'ls /proc/self/ns/'
   ```
   能看到 `pid`、`ipc`、`uts`、`user` 等命名空间即表示内核已正确启用。

## 目录内文件说明

| 文件 | 作用 |
|---|---|
| `.github/workflows/build.yml` | 云编译主流程：装工具链 → 拉源码 → 打补丁 → 配置 → 编译 → 打包 |
| `kernel-config-base` | 从你手机提取的当前内核配置（编译基线） |
| `patches/manual-hooks.patch` | KSU hook 补丁（基于 OPPO 4.14.180 源码精确生成，已校验上下文） |
| `patches/02.fix_restore_cgroup.patch` | Droidspaces 官方 cgroup 兼容补丁 |
| `patches/01.fix_kernel_panic_in_xt_qtaguid.patch` | Droidspaces 官方补丁（OPPO 12 源码无此文件，脚本会自动跳过） |
| `patches/droidspaces.config` | Droidspaces 所需内核选项清单 |
| `scripts/build-fixes.sh` | 工具链/源码编译修复（已针对 OPPO 源码精简） |
| `scripts/gcc-wrapper.py` | Python 3 版 gcc-wrapper |

## 常见问题

- **编译失败**：下载 `build-log` 产物，看最后一个 `error:` 附近的行。常见是高版本工具链与老代码不兼容，本模板已锁定 Clang 11 + GNU ld 2.27（原厂同代），一般不会遇到。
- **KSU manager 显示版本过低**：脚本已显式注入 KSU 版本号，正常不会出现；若出现，检查 `build.yml` 中 `KSU_VERSION_FALLBACK` 注入步骤是否执行。
- **刷入后不开机**：用 fastboot 刷回 `downloads/boot_backup.img` 即可恢复原厂内核：
  ```
  fastboot flash boot boot_backup.img
  fastboot reboot
  ```
- **想改内核版本后缀**：Run workflow 时填写 `localversion` 参数即可。
