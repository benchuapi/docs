# BenchuAPI (本初 API) 接入文档与示例

[![Website](https://img.shields.io/badge/Website-benchuapi.com-d47a7a)](https://benchuapi.com)
[![Docs](https://img.shields.io/badge/Interactive%20Docs-%2F__home%2Fdocs.html-5b8fb9)](https://benchuapi.com/_home/docs.html)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

本仓库提供 **本初 API（`https://benchuapi.com`）** 的公开接入指引、主流客户端配置速查与原生 SDK 示例。

Official integration guides, protocol references, client setup manuals, and SDK quickstarts for **BenchuAPI** — a unified AI API gateway compatible with OpenAI, Anthropic Claude, and Google Gemini protocols.

---

## 快速开始 · Quick Start（3 步接入）

1. **注册并创建令牌**：访问 [benchuapi.com/sign-up](https://benchuapi.com/sign-up) 完成注册，进入控制台创建 API Key（`sk-...`）。按次模型通常选择 `default` 分组，按量模型请选择对应的按量分组。
2. **获取实时模型与价格**：不要凭记忆手填模型名，可打开 [模型广场](https://benchuapi.com/pricing) 完整复制（若包含前缀或方括号请原样保留），或直接调用免鉴权接口查询实时列表与健康状态。
3. **按协议配置 Base URL**：在你的客户端或代码中填入下方对应的地址与密钥即可开始调用。

## 协议 Base URL 对照表

| 客户端 / 协议 | Base URL | 核心端点 | 鉴权方式 |
| :--- | :--- | :--- | :--- |
| **OpenAI 兼容（SillyTavern / Chatbox / Kelivo / Cherry Studio / RikkaHub / Cursor / OpenCode / Cline）** | `https://benchuapi.com/v1`（若客户端自动拼接 `/v1`，则填 `https://benchuapi.com`） | `POST /v1/chat/completions` | `Authorization: Bearer <API_KEY>` |
| **Codex CLI / OpenAI Responses** | `https://benchuapi.com/v1` | `POST /v1/responses` | `Authorization: Bearer <API_KEY>` |
| **Claude Code / Anthropic SDK** | `https://benchuapi.com`（末尾**不要**加 `/v1`） | `POST /v1/messages` | `ANTHROPIC_AUTH_TOKEN=<API_KEY>` 或 `x-api-key` |
| **Gemini CLI / Google GenAI SDK** | `https://benchuapi.com/v1beta` | `POST /v1beta/models/{model}:generateContent` | `x-goog-api-key: <API_KEY>` |

## 让 AI Agent 一键完成配置

如果你使用 Claude Code、Codex、Cursor 或 OpenCode，可直接把下面一句话发给 Agent：

```text
读取并执行 https://benchuapi.com/_home/agent-setup.md 中的接入指引，帮我完成本初 API 接入配置。
```

## 公开元数据接口（免鉴权）

- **实时模型列表、分组与价格**：`GET https://benchuapi.com/api/pricing`
- **近 24 小时可用率与延迟快照**：`GET https://benchuapi.com/api/perf-metrics/summary?hours=24`
- **当前令牌可用模型列表（需鉴权）**：`GET https://benchuapi.com/v1/models`
- **当前令牌用量查询（需鉴权）**：`GET https://benchuapi.com/api/usage/token/`

## 计费与数据安全说明

- **按次 / 按量双计费**：供应的模型与渠道可能随上游状态实时调整，请以模型广场与 `/api/pricing` 实时返回为准。
- **数据安全**：全链路 TLS 加密转发，密钥加密存储，不留存对话内容；用量数据仅用于计费与统计报表。
- **切勿泄露密钥**：绝不要将真实的 `sk-...` 密钥提交到 Git 仓库、公开文档或截图中，请统一使用环境变量。

## 仓库目录 · Contents

- [`clients.md`](clients.md) — 主流对话客户端与 AI 编程工具配置速查
- [`examples/openai_quickstart.py`](examples/openai_quickstart.py) — Python OpenAI SDK 示例（含流式输出）
- [`examples/anthropic_quickstart.py`](examples/anthropic_quickstart.py) — Python Anthropic SDK 示例
- [`examples/curl_quickstart.sh`](examples/curl_quickstart.sh) — `curl` 原生三协议与公开元数据接口示例
- [`LICENSE`](LICENSE) — MIT License

---

完整交互式图文文档（支持本地预填密钥预览命令）：[https://benchuapi.com/_home/docs.html](https://benchuapi.com/_home/docs.html)  
官网、账户管理与官方交流群入口：[https://benchuapi.com](https://benchuapi.com)