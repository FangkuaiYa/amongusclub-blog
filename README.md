# 方块の聚会 Blog

![方块の聚会 Blog 首页预览](docs/preview.png)

原 **amongusclub.cn** 的 Halo 博客内容已迁移到这里的 Fuwari 静态博客，部署目标是 EdgeOne Pages。

- 正式域名：<https://amongusclub.cn>
- 备用域名：<https://www.amongusclub.cn>
- GitHub 仓库：<https://github.com/FangkuaiYa/amongusclub-blog>
- 备案号：鲁ICP备2026010744号-1

站点标题：**方块の聚会**  
站点描述：**一个个人经历的分享小站 - 方块の翻译聚会**

## 写文章

文章都在 `src/content/posts/`，一个 `.md` 文件就是一篇文章。可以直接在 GitHub 网页的 **Add file → Create new file** 新建，也可以本地写完后 push。

本地推荐使用 Fuwari 自带脚本：

```sh
pnpm install
pnpm new-post my-first-post
```

然后编辑 `src/content/posts/my-first-post.md`。

文章头部示例：

```yaml
---
title: 文章标题
published: 2026-12-27
description: 文章摘要
tags: [Among Us, 开服]
category: 技术笔记
draft: false
---
```

正文直接使用 Markdown。图片放在 `src/content/posts/` 下的对应目录或 `public/uploads/`，在文章里用相对路径引用。

## 本地预览

```sh
pnpm install
pnpm dev
```

打开 `http://localhost:4321` 查看。生产构建：

```sh
pnpm build
```

产物在 `dist/`。

## 发布

```sh
git add .
git commit -m "Add new post"
git push
```

推送到 `main` 后，EdgeOne Pages 会拉取仓库并自动构建、发布。也就是说：

**写文章 = 修改 Markdown 文件 → commit → push 到 GitHub → EdgeOne Pages 自动更新线上站点。**

## EdgeOne Pages 配置

仓库已包含 `edgeone.json`，在 EdgeOne Pages 导入本仓库后使用：

```text
框架预设：Astro
根目录：./
安装命令：pnpm install
构建命令：pnpm build
输出目录：dist
Node.js：22.11.0
```

生产分支选择 `main`。部署完成后，在项目“域名管理”中绑定 `amongusclub.cn` 和 `www.amongusclub.cn`；如果控制台要求重新部署，点击“重新部署”即可。

## 从 Halo 迁移

- 原 12 篇 Halo 文章已迁移为 Markdown。
- 文章中的本地图片、二维码、`bcl_lct.html` 对话时序图和 `.bat` 文件已迁移到 `public/uploads/`。
- 文章封面、站点横幅仍使用 `https://random-api.czl.net/pic/normal` 随机图片。
- 原站 `鲁ICP备2026010744号-1` 已写入页脚。
- 原站的 Halo 评论系统和“聊天室”依赖评论组件，目前的 Fuwari 静态站没有接入评论服务；文章正文和标题已迁移。
- `edgeone.json` 配置了 12 篇旧 `/archives/...` 文章地址到新 `/posts/.../` 地址的 301 重定向。

## 自定义

- 站点标题、副标题、语言、主题色、横幅：`src/config.ts`
- 站点地址：`astro.config.mjs`
- 头像/图片资源：`public/uploads/`
- 关于页：`src/content/spec/about.md`
- 站点图标：`public/favicon/`

模板说明和 Markdown 扩展语法见 [Fuwari 中文文档](https://github.com/saicaca/fuwari/blob/main/docs/README.zh-CN.md)。
