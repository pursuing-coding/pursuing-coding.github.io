# Pursuing Coding

一个纯静态的编程语言学习入口页，作为 `Pursuing Coding` 组织首页发布到 GitHub Pages。

## 线上地址

- 组织首页：<https://pursuing-coding.github.io/>

## 当前入口

- C++ 在线实验室：<https://pursuing-coding.github.io/cpp-learn/>
- Java 学习路径：<https://pursuing-coding.github.io/java-path/>
- Python 在线实验室：<https://pursuing-coding.github.io/python-learn/>
- C# 闯关学习：<https://pursuing-coding.github.io/c-sharp-learn/>
- [JavaScript 放映室](https://pursuing-coding.github.io/javascript-studio/) — 从改第一行文字到独立写出票夹，完成 12 场即可下载售票窗口，再从空目录做入场计数器。另有一份可选的交班小结委托。
- [SQL 在线实验室](https://pursuing-coding.github.io/sql-learn/) — 32 节从零到精通 SQLite 实战练习（涵盖查询、函数、联表、CTE、窗口函数、DML/DDL、事务与索引优化），内置自由演练场与本地 CSV 导入。
- [Rust 锻造工坊](https://pursuing-coding.github.io/rust-forge/) — 28 章 Rust Edition 2024 交互式锻造工坊，内置 21 套内存与所有权动态图谱、6 道 Rustlings 修错挑战、官方 `rustc` + `#[test]` + `Clippy` 精锻与自由演练场。

每张课程卡片直接链接到对应的学习工具。

本地预览时，将 `sql-learn/` 等同级课程目录放在大厅仓库旁。在大厅仓库运行 `sh preview.sh`，即可从 [本地大厅](http://127.0.0.1:49381/) 进入已放在同级目录的课程。

## 发布配置

- 仓库：`pursuing-coding/pursuing-coding.github.io`
- Pages：`main /`
- 入口文件：

```text
index.html
```

课程链接维护在 `index.html` 的课程卡片中。
