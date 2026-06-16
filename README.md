# cc-ds-cost

在 Claude Code 状态栏中显示 DeepSeek 账户余额。

## 前置条件

1. 设置环境变量 `DEEPSEEK_API_KEY`（写入 `.zshrc` 或 `.bashrc`）：

   ```bash
   export DEEPSEEK_API_KEY="sk-xxxxxxxxxxxxxxxx"
   ```

2. 添加可执行权限：

   ```bash
   chmod +x cc-ds-cost.sh
   ```

3. 如果使用 bash 而非 zsh，将脚本第一行改为 `#!/bin/bash`。

4. 安装 [ccstatusline](https://github.com/sirmalloc/ccstatusline)。

## 使用方法

通过 ccstatusline 添加一个 Custom Command widget，命令填写本脚本的完整路径，超时建议设为 `3000` 以上。

## 效果

状态栏将显示类似 `DS ¥110.00` 的余额信息。
