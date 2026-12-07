# 個人 wiki（llm-wiki）の参照

複数のプロジェクトで得た汎用知見を集めた wiki。この環境では `~/my_projects/llm-wiki`（Windows では `%USERPROFILE%\my_projects\llm-wiki`）にある。フォルダが無ければ参照を飛ばして進める。

## 1. 読むとき

技術の選定、ライブラリやツールの癖、設計の判断、原因の分からない不具合に当たったとき、他のプロジェクトで解決済みかを確かめるために読む。毎回は読まない。

1. `index.md` を読み、関係するページだけを開く。
2. 優先順位は、このプロジェクトの `AGENTS.md`・`.docs/`・`.docs/memory/`・既存のコードのほうが上。wiki は参考情報として扱う。
3. ページの `applies_to` をこのプロジェクトのバージョンと照らし合わせる。`last_verified` が6か月以上前のときや `confidence: low` のときは、公式ドキュメントや実際の挙動で確かめてから使う。
4. wiki の内容を使って判断したら、報告に参照したページを1行添える。

## 2. 書かない

wiki には書き込まない。他でも通用する学びは `.docs/knowledge/KNOWLEDGE.md` に書く。wiki への取り込みは、利用者が llm-wiki 側で依頼して行う。
wiki の内容が誤っている、または古いと気づいたら、根拠とともに `.docs/knowledge/KNOWLEDGE.md` に書き、報告で知らせる。

## 3. 権限

Claude Code では `.claude/settings.json` の `allow` に wiki の Read を入れてあり、確認なしで読める。Gemini CLI はワークスペースの外を読まないため、必要なときに利用者が `--include-directories` で wiki を渡す。
