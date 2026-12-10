---
title: "20261210 - 福岡Tech LT大忘年会 2026 - 分析エージェントの開発をやめた"
aspect-ratio: 16:9
mode: light
justify-content: center
lang: ja
breaks: true
---

<!-- title -->
# 分析エージェントの<br>開発をやめた
今日の三井君

---

## 自己紹介
<!-- 2 | 1 -->
- 名前: 三井翔吾
  - みついしょうご
- 所属: 株式会社はてな
- 職業: Webアプリケーションエンジニア
- チームの分析基盤の整備をしています
  - X: [@todays_mitsui](https://x.com/todays_mitsui)
  - GitHub: [todays-mitsui](https://github.com/todays-mitsui)

../img/itsme.jpg

---

## 自作AIエージェントの開発をやめた
<!-- 2 | 1 -->
- エージェント全体を自作するのをやめた
- 代わりに分析 MCP の開発に注力した
- 汎用エージェントは充分賢い
  - 馴染んだ環境で使えるのが良い

../img/20261207_xcom.png
<small>https://blog.mudatobunka.org/entry/2026/11/05/100000</small>

---

## なぜエージェントを自作していたの？
<!-- 3 | 1 -->
- 楽しいから！
- Software Design 誌での連載がきっかけ
- 自然言語でデータ分析できる期待

../img/20261207_sw_design.jpg

---

```python
# Google Agent Developer Kit の例
import google.auth
from google.adk.agents import Agent
from google.adk.integrations.bigquery import (
  BigQueryToolset,
  BigQueryCredentialsConfig,
)

credentials, _ = google.auth.default()

root_agent = Agent(
  model="gemini-2.5-pro",
  name="analytics_agent",
  instruction="BigQueryを使ってユーザーの質問に答えてください。",
  # ツールを通じてテーブル・データへの参照ができる
  tools=[BigQueryToolset(
    credentials_config=BigQueryCredentialsConfig(
      credentials=credentials,
    ),
  )],
)
```

## 作ってどうだったか
- 動くけど微妙
  - 各部品をリッチに作り込むのが難しいor手間
    - データのグラフ表示・テーブル表示
    - セッション管理
    - メモリー
    - サブエージェントの連携

## 作ってどうだったか
- 当たり前のことしか言ってくれない
  - 「更新曜日に流入が増えてます」みたいな
  - DB に入ってる数字って**過去の事実**でしかない

## 作ってどうだったか
- AI slop も
  - 素早くそれっぽい数字が出てくるのはいいが...
  - 「これ、定義はどうなっているんですか？」
  - ミツイの出してくる数字はイマイチ信頼できない空気感

## 一方、手応えのある場面も

## 分析エージェントが賢くなった瞬間
- 着目するべき指標をチームで定める
- その指標が正確になるようデータの取り方を見直す
- その指標を事前に定期集計する

## 作るべきは、<br>分析エージェントより<br><small>信頼できる</small>分析基盤

## MCP 開発は最高
- エージェント時代のユーザーはほぼ0人
- MCP は作って接続すればエージェントが適宜使ってくれる
- Claude.ai など使い慣れたエージェントが**分析エージェント化**する驚き
  - 普段使いの環境だからメモリーや UI はシームレス
- 事前集計やデータの信頼性に注力

## データ分析×AIのいま
- AIは超強力な助手
  - 複雑なクエリも秒で書いてくれる
  - ログの精査なども頼れる
- どの数字をどの角度から見るかは人間次第
  - ビジネス目線
  - 国語力
  - チームでの合意
