# Typst 中英双语简历模板

基于 Typst [finely-crafted-cv](https://typst.app/universe/package/finely-crafted-cv/) 打造的中英双语简历模板，支持单一 `main.typ` 数据源、中英混排排版优化，以及一键导出中英文 PDF、Markdown 与纯文本 Markdown。

## 项目结构

- `main.typ`：个人简历内容（已在 `.gitignore` 中忽略，不会误提交至仓库）。
- `cv.typ`：对 `finely-crafted-cv` 的轻量封装及简历布局辅助函数，同时内置 `target() == "html"` 语义导出分支，用于生成结构化 Markdown。
- `utils.typ`：语言选择、双语内容（`t` / `tlink` / `tdict` / `r`）和行内图标（`inline-icon`）辅助函数。
- `plain-md.lua`：Pandoc Lua Filter，用于导出仅保留标题层级与列表结构、并将网页链接展开为 `xxx (https://xxx)` 的纯文本 Markdown。
- `Makefile`：统一的 PDF、Markdown 与纯文本构建命令。
- `local.mk`（可选，已被 `.gitignore` 忽略）：本地自定义输出文件名前缀（`NAME`）。

## 构建与导出

### 依赖

- 安装 [Typst](https://typst.app/)（建议使用 `0.15+` 以支持 HTML 导出）。
- 若需导出 Markdown / 纯文本版本，请额外安装 [Pandoc](https://pandoc.org/)（macOS 下可运行 `brew install pandoc`）。

### 常用命令

同时编译中英文 PDF（默认输出 `resume.pdf`、`resume_en.pdf`）：

```sh
make
```

持续监听并自动编译中英文 PDF：

```sh
make watch
```

导出中英文标准 GFM Markdown（`resume.md`、`resume_en.md`）：

```sh
make md
```

导出中英文纯文本 Markdown（`resume_plain.md`、`resume_en_plain.md`），仅保留 `#` / `##` 标题和 `- ` 列表结构，去除粗体、斜体、代码反引号等行内格式，并将 HTTP(S) 链接自动展开为 `文本 (URL)`，方便直接复制到网申表单或聊天框：

```sh
make plain
```

### 自定义输出文件名

默认输出前缀为 `NAME ?= resume`。你可以临时在命令行覆盖：

```sh
make NAME=my_cv
```

如果希望本地永久生效且不将个人姓名提交到 Git 仓库，可以在根目录新建 `local.mk`（已被 `.gitignore` 忽略）：

```makefile
NAME := my_resume
```

配置好后，本地直接运行 `make`、`make md`、`make plain`、`make watch` 即会自动使用自定义前缀。

### 直接调用 Typst

```sh
typst compile main.typ output.pdf
typst compile --input lang=en main.typ output-en.pdf
```

默认生成中文版，传入 `--input lang=en` 可生成英文版。

## 文档结构

所有简历内容应放在 `main.typ` 中。一个最小文档结构如下：

```typst
#import "@preview/fontawesome:0.6.0": *
#import "utils.typ": *
#import "cv.typ": *

#show: resume-template.with(
  lang: current-lang,
  last-updated: datetime(year: 2026, month: 1, day: 1),
  name: "Your Name 姓名",
  tagline: t[Short professional summary.][简短的职业简介。],
  icon-contact-header: (
    (fa-envelope-square(), link("mailto:name@example.com", "name@example.com")),
    (fa-github(), link("https://github.com/example", "example")),
  ),
  body-font: ("Libertinus Serif", "Noto Serif CJK SC"),
  body-size: t(10pt, 11pt),
  heading-font: ("Libertinus Serif", "Noto Serif CJK SC"),
)

#v(1em)
- #t[First line of professional highlights.][第一行职业亮点。]
- #t[Second line of professional highlights.][第二行职业亮点。]
- #t[Third line of professional highlights.][第三行职业亮点。]

= #fa-industry() #t[Experience][工作经历]

#company-heading("Example Company", start: "2024", end: t[Present][至今])[
  #job-heading(t[Software Engineer][软件工程师], location: t[City][城市])[
    - #t[Describe an outcome and its impact.][描述成果及其影响。]
  ]
]

= #fa-laptop-code() #t[Projects][项目]

#project-heading(
  "Example Project",
  "https://example.com",
  "Typst, Tooling",
  start: "2024",
)[
  - #t[Describe the project briefly.][简要描述项目。]
]

= #fa-building-columns() #t[Education][教育经历]

#school-heading(
  t[Example University][示例大学],
  start: "2020",
  end: "2024",
  aside: t[Advisor: Example Advisor][导师：示例导师],
)[
  #t[B.S. in _Example Major_][学士 / 示例专业] \
  #t[_Optional honors, coursework, or TA experience._][_可选补充荣誉、课程或助教经历。_]
]
```

`utils.typ` 提供以下辅助函数：

- `t[English][中文]`：编写普通双语内容。
- `tlink(url, English, 中文)`：为同一个 URL 提供双语标签。
- `tdict(...)` 和 `r(...)`：在较长的双语内容块中复用值。
- `t-value(English, 中文)`：在 `tdict` 中保存双语值。
- `inline-icon(icon, href: none, label: none)`：让图标与文字行内对齐，并可选添加链接；在 HTML / Markdown 导出模式下会自动跳过纯装饰图标，并将带 `href` 的独立图标转为使用 `label` 的文字链接。

完整示例见 `utils.typ` 顶部的注释。

## 中英混排字体与排版建议

Typst 会优先使用字体元组中的第一个可用字体，并依次回退到后续字体。推荐使用以下衬线字体组合：

- **标题字体**：`"Libertinus Serif", "Noto Serif CJK SC"`
- **正文字体**：`"Libertinus Serif", "Noto Serif CJK SC"`（将 `Libertinus Serif` 置于首位可确保英文标点、撇号与斜体使用拉丁字宽，避免 CJK 全角间距，同时中文自动回退到 `Noto Serif CJK SC`）
- **中文强调或斜体替代字体**：`"Libertinus Serif", "Kaiti SC"`
- **小型大写样式（`smallcaps`）字体**：`"Libertinus Serif", "STKaiti"`，注意 `smallcaps` 被默认用于姓名（`name`），因此需加入中文字体。

在 `main.typ` 中配置：

```typst
#show: body => if current-zh {
  show emph: it => {
    set text(font: ("Libertinus Serif", "Kaiti SC"), baseline: -0.8pt)
    it
  }
  show raw: set text(baseline: -0.6pt)
  body
} else {
  body
}
#show smallcaps: set text(font: ("Libertinus Serif", "STKaiti"))

#show: resume-template.with(
  lang: current-lang,
  body-font: ("Libertinus Serif", "Noto Serif CJK SC"),
  body-size: t(10pt, 11pt),
  heading-font: ("Libertinus Serif", "Noto Serif CJK SC"),
  // 其他简历字段……
)

// 可选：在模板之后单独微调英文模式行距与列表间距，使中英文同为 2 页且互不影响
#show: body => if not current-zh {
  set par(leading: 0.58em)
  set list(spacing: 0.62em)
  body
} else {
  body
}
```

不同操作系统中的字体名称可能不同。可以运行 `typst fonts` 查看可用字体，并将缺失的 CJK 字体替换为本机已安装的同类衬线字体或楷体。
