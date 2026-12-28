# 主流客户端与开发工具配置速查 · Client Setup Guides

> 本文档不硬编码具体模型名称（供应模型可能实时调整）。配置前请先从 [模型广场](https://benchuapi.com/pricing) 或 `GET https://benchuapi.com/api/pricing` 获取最新模型名，并**完整保留任何前缀或方括号**。
>
> 交互式图文版本请访问：[https://benchuapi.com/_home/docs.html](https://benchuapi.com/_home/docs.html)

---

## 一、对话与角色扮演客户端

### 1. SillyTavern（酒馆）
- **API 类型**：`Chat Completion` → 来源选择 **`Custom (OpenAI-compatible)`**
- **Custom Endpoint (Server URL)**：`https://benchuapi.com/v1`
- **API Key**：填入你的 `sk-...` 令牌
- **Model**：点击拉取模型，或从模型广场完整复制后粘贴

### 2. Chatbox
- **模型提供方**：选择 **添加自定义提供方**，API 模式选 **`OpenAI API Compatible`**
- **API 域名**：`https://benchuapi.com`（若客户端不自动拼接 `/v1`，则填 `https://benchuapi.com/v1`）
- **API 路径**：`/v1/chat/completions`（如域名已含 `/v1` 则填 `/chat/completions`）
- **API Key**：填入你的 `sk-...` 令牌，添加对应模型名即可

### 3. Kelivo
- **服务商类型**：`OpenAI 兼容`
- **API Base URL**：`https://benchuapi.com/v1`
- **API Key**：填入你的 `sk-...` 令牌
- 拉取模型列表或手动填入模型名后开始对话

### 4. Cherry Studio
- **添加提供商**：类型选择 **`OpenAI`**
- **API 地址**：`https://benchuapi.com`（部分版本如未自动补全，请填 `https://benchuapi.com/v1`）
- **API 密钥**：填入你的 `sk-...` 令牌
- 点击「管理 / 获取模型列表」，勾选所需模型即可使用

### 5. RikkaHub
- **提供商类型**：`OpenAI 兼容`
- **Base URL**：`https://benchuapi.com/v1`
- **API Key**：填入你的 `sk-...` 令牌
- 保存后同步模型列表或手动添加模型名

---

## 二、AI 编程工具与 CLI

### 1. Claude Code

**macOS / Linux / Git Bash：**
```bash
export ANTHROPIC_BASE_URL="https://benchuapi.com"
export ANTHROPIC_AUTH_TOKEN="<API_KEY>"
claude
```

**Windows PowerShell：**
```powershell
$env:ANTHROPIC_BASE_URL = "https://benchuapi.com"
$env:ANTHROPIC_AUTH_TOKEN = "<API_KEY>"
claude
```

> **注意**：`ANTHROPIC_BASE_URL` 末尾**不要**加 `/v1`，SDK 会自动请求 `/v1/messages`。

### 2. Codex CLI

编辑 `~/.codex/config.toml`：
```toml
model_provider = "benchu"
model = "<MODEL_NAME>"

[model_providers.benchu]
name = "BenChu API"
base_url = "https://benchuapi.com/v1"
env_key = "OPENAI_API_KEY"
wire_api = "responses"
```

启动前在当前终端注入密钥（不要把真实密钥写进仓库）：
```bash
export OPENAI_API_KEY="<API_KEY>"
codex
```

### 3. Cursor
- 打开 `Settings → Models`
- 填入 `API Key`（你的 `sk-...` 令牌）
- 开启 **`Override OpenAI Base URL`**，填入：`https://benchuapi.com/v1`
- 添加需要使用的完整模型名并点击验证

### 4. OpenCode / Cline
- **Provider 类型**：选择 **`OpenAI Compatible`**
- **Base URL**：`https://benchuapi.com/v1`
- **API Key**：填入你的 `sk-...` 令牌
- **Model ID**：从模型广场完整复制后粘贴

---

## 三、常见排查

| 现象 | 常见原因与处理 |
| :--- | :--- |
| `401 Unauthorized` | 检查密钥是否完整、无多余空格，以及令牌是否处于启用状态 |
| `404 Not Found` | 检查是否多写了或漏写了 `/v1`（OpenAI 兼容需 `/v1`，Anthropic 末尾不要加 `/v1`） |
| 模型不存在 / 无权调用 | 核对令牌**所属分组**是否与目标模型匹配，并确认模型名包含完整前缀或方括号 |
| 网络连接超时 | 检查本地代理或 DNS 缓存，可先访问 `https://benchuapi.com/pricing` 确认连通性与实时模型状态 |

更多说明与官方交流群入口请访问 [https://benchuapi.com](https://benchuapi.com)。