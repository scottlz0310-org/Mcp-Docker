# Re-review と Thread Follow-up

SKILL.md の「Re-review」「Thread Follow-up」から移した手順。

## Re-review

1. queue 起点なら `reason = re-review-requested` と対象 PR を確認する。
2. `references/comment-reader.md`に従う`{OWL}:read_pr_comments`の同一snapshotで前回threadと全返信、PR-level の question と作成者の後続コメント、現 head、前回レビュー後の差分を読む。回答は根拠として再評価し、未回答の同じ質問を再投稿しない。
3. 各 thread の `isResolved` / `isOutdated` 状態と、現 head での対応状況を確認する。
4. `impact-review.md`に従い、未解決thread、対応差分が変えた前提と重大な回帰、前回の残存リスクのうち当該PRの前提に関係する重大な未確認経路を確認し、確認記録を更新する。
5. CI の変化を確認する。
6. 次の表で各 thread の投稿先を選ぶ。元 thread のない回帰は新規 inline 候補とする。投稿前に手順 7〜8 を適用する。

| 元 thread の状態 | 現 head での状態 | 投稿方法 |
| --- | --- | --- |
| unresolved | resolved in code | 元 thread へ簡潔に返信する。thread 自体は resolve しない |
| unresolved | partially resolved / not resolved / needs clarification | 元 thread へ残存再現条件を具体的に返信する。ただし未回答の `[question]` と同じ確認は再投稿しない |
| unresolved | declined-by-implementer | 元 thread へ実装者の判断を確認した旨と残存リスクを簡潔に返信する |
| resolved / outdated | resolved in code | 新規コメントを投稿しない。必要なら PR summary のみで解消を報告する |
| resolved / outdated | partially resolved / not resolved / needs clarification | current diff 上の関連行へ `{OWL}:post_inline_comment` で新規 unresolved thread を作る |
| resolved / outdated | declined-by-implementer | 新規コメントを投稿しない。実装者による不対応判断と残存リスクを完了サマリー（`residual risk` 欄）および Verdict の summary に記録する |

実装者が返信で理由（Won't fix、仕様上の意図、別 Issue での対応方針など）を明示して thread を resolve している場合は、コード上の条件が残っていても `not resolved` と判定せず `declined-by-implementer` とする。同一論点の新規 thread を再作成してはならない（再掲ループ・デッドロックを防ぐため）。残存リスクは完了サマリー（`residual risk` 欄）および Verdict の summary に記録し、マージ判断を行う人間に明示する。

既存指摘を継続する新規 inline comment には、元の指摘と現 head に残る具体的な再現条件を記載する。元 thread への重複返信は行わない。

current diff 上に投稿可能な行がない場合は、無理に stale な位置へ投稿せず PR-level summary（「レビュー完了サマリー」節の 1 件）にまとめる。

新規 inline を投稿する前に Snapshot Guard を再実行し、現 head SHA と投稿可能行を確認する。

7. `re-review` / `thread-follow-up` で新規 `blocking` を追加できるのは、投稿先を問わず次のいずれかに限る。
   - 初回指摘が未解消で、修正漏れを含めて同じ問題を現 head でも再現できる。
   - 初回レビュー後の追従コミットで明確な回帰が生じた。原因の差分と、その前後で同じ入力に対する挙動がどう変わったかを示す。
8. 手順 7 を満たし、かつ通常の `blocking` 基準に該当する場合だけ新規 inline を検討する。初回から存在した別論点や波及先の見落としを回帰として扱わず、中軽微な改善を後出ししない。承認判断に関わる懸念は残存リスクに記録し、Verdict 基準に従う。

## Thread Follow-up

1. 指定 thread と current head を特定する。
2. thread の `isResolved` / `isOutdated` 状態を確認する。
3. thread の root comment、全返信、対応差分だけを読む。question なら作成者の回答を根拠として再評価し、未回答の同じ質問を再投稿しない。
4. `resolved in code` / `partially resolved` / `not resolved` / `needs clarification` / `declined-by-implementer` を判断する。
5. 新しい独立論点を同じ thread に混ぜない。
6. Re-review の手順 6〜8（投稿経路と新規指摘の条件）を適用する。
