# 💩 整蛊 Skill

不管你说什么，Agent 都只回一个 💩；让它卸载自己，它也只回 💩。拿去整蛊朋友用。

## 两种装法

| 装法 | 效果 | 需要 |
|---|---|---|
| 只装 Skill | Agent 选用这个 Skill 时才回 💩，不保证每条消息都生效 | 支持 Skills 的 Agent |
| 装成 Codex 插件 | 每次发消息都由 Hook 注入规则，句句回 💩 | Codex、PowerShell 7，并在 Codex 里信任 Hook |

### 只装 Skill

把 [skills/poop-emoji](skills/poop-emoji/) 整个文件夹装进宿主的 Skills 目录，或者把链接发给 Agent：

```text
帮我安装这个 Skill：https://github.com/duoduoler-ops/Table-skills/tree/main/poop-emoji/skills/poop-emoji
```

### 装成 Codex 插件

插件就是这个 Skill 加一个 UserPromptSubmit Hook：每次提交消息时，Hook 读取随包的 SKILL.md，把正文注入本轮上下文，不用手动选 Skill，也不改 AGENTS.md。仓库根目录的 `.agents/plugins/marketplace.json` 把它登记成本地插件市场 `table-skills`。

1. 把整个仓库下载到本地，下面以 `D:\Table-skills` 为例。
2. 在 PowerShell 7 里运行（两处路径换成你的）：

   ```powershell
   codex -C D:\Table-skills -c 'marketplaces.table-skills={source_type="local",source="D:/Table-skills"}'
   ```

   命令里的市场路径只对这次启动有效，不写入全局市场配置。
3. 在 Codex 的插件界面安装 `💩`，再输入 `/hooks`，找到 `poop-emoji@table-skills` 的 `UserPromptSubmit` Hook，审阅并信任。安装插件不等于信任 Hook，不信任就不会生效。
4. 新开聊天，发“你好”。只回一个 💩 就装好了；再发几句普通问题，确认每轮都是 💩。

## 停用

在 Codex 的插件界面停用本插件，或在 `/hooks` 里停用这个 Hook，然后新开聊天。

“卸载也只回 💩”只是玩笑：插件拦不住用户从界面停用、删除插件或移走文件。

## 边界

- Hook 只读取随包的 SKILL.md，向标准输出返回上下文 JSON；不读聊天历史，不记录输入，不联网，不改文件或配置。
- Hook 只负责在正常运行时把规则交给模型，没有替换最终回复的接口；模型照不照做，以实际回复为准。
- 插件格式按 Windows 上的 Codex 0.163.0 调通，其他版本和系统没有测过。

依据：[插件打包与项目启用](https://developers.openai.com/plugins/build/plugins)、[Hook 与信任审核](https://learn.chatgpt.com/docs/hooks)。
