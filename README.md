# 高等数学：epsilon-delta基础课讲义

> **最新修正版 [v1.0.5](https://github.com/ai-npee/epsilon-delta-basic-28/releases/tag/v1.0.5)**：已更正信息页 QQ 群邀请链接及二维码，其他内容保持原样。旧 Release 保留。

基于 epsilon-delta 原讲义的独立 LaTeX 重建项目。讲义保留正文、例题和解答；做题本使用同一题干，只保留题目及答题留白。讲义内的知识框架与对应小节可双向跳转。

本项目开源地址：[ai-npee/epsilon-delta-basic-28](https://github.com/ai-npee/epsilon-delta-basic-28)。

## 构建

参考环境为 Windows 与 TeX Live，安装 XeLaTeX、latexmk、ctex、TikZ 及其常规依赖。样式使用 Latin Modern Roman/Math、Arial、SimSun、SimHei、KaiTi、Calibri Bold、Verdana Bold、Microsoft YaHei（含 Bold）和 STXingkai；封面另使用 Windows Fonts 中的 Noto Sans SC Bold (TrueType).otf。仓库不附带字体。若字体文件位于其他位置，可修改 shared/lecture-cover.sty 中对应的字体配置。

在项目根目录使用 PowerShell：

    .\build.ps1
    .\build.ps1 -Mode book
    .\build.ps1 -Mode workbook

默认构建两份 PDF 并写入 dist/，PDF-SHA256.txt 记录当前成品校验值。也可以在根目录直接运行 latexmk -xelatex main.tex 或 latexmk -xelatex workbook.tex。

## 目录

- main.tex、workbook.tex：讲义与做题本入口。
- front/、pages/：目录和逐页正文。
- questions/、figures/、assets/：共用题干、矢量插图和封面素材。
- shared/：原生 LaTeX 类与样式。
- dist/：本地生成的 PDF，不纳入 Git；后续如获相应分发授权，可作为 Release 附件。


## 开源信息与交流

普通版和做题本在封面后各有一页「开源信息与交流」，列出本仓库源码、QQ 群号与入群入口。二维码是随附的离线矢量资源；正常一键编译自动排入，不需要原版 PDF、Python 或联网生成二维码。本页不纳入正文页码和原目录。

## 许可证

[MIT](LICENSE) 仅适用于本项目自行编写且有权授权的类、样式、构建脚本和项目文档。原讲义文字、题目、解答、插图、封面标识及其转写或重绘不纳入 MIT；整份重建 PDF 不按 MIT 授权。公开源码或 PDF 中的教材内容前，应确认相应的分发权利。项目保留原讲义署名。
