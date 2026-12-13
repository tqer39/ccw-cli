# 開発言語の選定

## 要件

Claude Code を git worktree 上で起動する CLI を、macOS と Linux に単体の実行ファイルとして配布する。Homebrew と go install で導入できる。

## 候補

Go と Bash を、配布方法、TUI の作りやすさ、テストのしやすさから比較する。

## 選定理由

Go を採用する。単体の実行ファイルとして配布でき、TUI のライブラリ（bubbletea）とテストが揃っているため。
