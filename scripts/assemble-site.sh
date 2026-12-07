#!/usr/bin/env bash
# 公開するファイルを 1 つのディレクトリに集める。
#   articles/*.html  コンパイル済みのスライド（単体で表示できる）
#   articles/*.og.png, *.oembed.json
#                    リンクのプレビュー用（blank --url で作ったときだけある）
#   articles/*.md    スライドの原稿（そのまま読める形でも置く）
#   img/             原稿の ../img/... が辿れるように置く
set -euo pipefail

out="${1:?usage: assemble-site.sh <output dir>}"

rm -rf "$out"
mkdir -p "$out/articles"

cp articles/*.html articles/*.md "$out/articles/"
for f in articles/*.og.png articles/*.oembed.json; do
  if [ -e "$f" ]; then cp "$f" "$out/articles/"; fi
done
cp -R img "$out/img"

{
  cat <<'HTML'
<!doctype html>
<html lang="ja">
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Slides</title>
<style>
  body { font-family: system-ui, sans-serif; max-width: 40rem; margin: 3rem auto; padding: 0 1rem; line-height: 1.7; }
  li { margin-bottom: .75rem; }
  small { color: #666; }
</style>
<h1>Slides</h1>
<ul>
HTML
  for md in $(ls articles/*.md | sort -r); do
    name="$(basename "$md" .md)"
    title="$(sed -n 's/^title: *"\{0,1\}\(.*[^"]\)"\{0,1\} *$/\1/p' "$md" | head -n 1)"
    printf '<li><a href="articles/%s.html">%s</a><br><small><a href="articles/%s.md">Markdown</a></small></li>\n' \
      "$name" "${title:-$name}" "$name"
  done
  echo '</ul>'
  echo '</html>'
} > "$out/index.html"
