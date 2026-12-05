---
title: 站点已上线
author: Oldpan
pubDatetime: 2026-12-05T15:00:00+08:00
featured: true
draft: false
tags:
  - meta
description: AstroPaper 已部署到这台 GCE 机器上，之后用 Markdown / MDX 写文章即可。
---

这是第一篇正式文章。

后面直接在仓库的 `src/content/posts/` 里新增 `.md` 或 `.mdx` 文件，推到 GitHub，再在服务器上跑一次部署脚本就会更新。

需要交互演示时，把文件改成 `.mdx`，在文章里引入组件：

```mdx
import LoopViz from '@/components/LoopViz.tsx'

<LoopViz client:visible />
```
