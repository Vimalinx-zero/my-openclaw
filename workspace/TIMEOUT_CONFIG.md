# 超时配置指南（脱敏模板）

**最后更新**：2026-03-08

---

## 标准超时配置

| 层级 | 模型 | 建议超时 |
|------|------|----------|
| **管理代理** | `provider-a/primary-model` | 1200 秒 |
| **执行代理** | `provider-b/coding-model` | 1200 秒 |

---

## 示例

### 管理代理
```javascript
sessions_spawn({
  label: "example-management-agent",
  mode: "run",
  model: "provider-a/primary-model",
  timeoutSeconds: 1200,
  task: "..."
})
```

### 执行代理
```javascript
sessions_spawn({
  label: "example-execution-agent",
  mode: "run",
  model: "provider-b/coding-model",
  timeoutSeconds: 1200,
  task: "..."
})
```

---

## 重要原则

1. 管理代理的超时不得短于执行代理
2. 管理代理必须等待全部执行代理回传
3. 公开模板中不要保留真实模型策略和项目案例

---

## 自检清单

- [ ] `timeoutSeconds` 是否足够完成任务？
- [ ] 管理代理是否会等待全部执行代理？
- [ ] 是否仍然保留了占位符而不是真实值？
