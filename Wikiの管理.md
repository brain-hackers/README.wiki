# 準備

依存ライブラリをインストールする。

```sh
$ npm install -g doctoc
$ pip3 install markdown
```

WikiをCloneする。

```sh
$ git clone https://github.com/brain-hackers/README.wiki.git
```


# ファイル名とサイドバーの関係

サイドバーの目次は `generate_toc.py` でWiki repositoryのファイル名から自動生成している。

ファイル名に ` > `（前後のスペース必須）が含まれていると、その左側はセクション名と解釈される。

例えば、ページ `あ > か.md` は大見出し `あ` の下に箇条書きで `か` として描画される。

`あ > い.md` と `あ > い > う.md` は同時に存在できない。 `い` が単一のページなのかセクション名なのか区別できないからである。

` > ` はファイル名の中で2回まで使える。 `あ.md` や `あ > い > う.md` は valid だが、 `あ > い > う > え.md` は invalid となる。

ページ名にハイフン `-` (Hyphen-Minus, U+002D) を使いたい場合、そのままファイル名に入れるとページ名ではスペース扱いになってしまう。これを回避するために、よく似た別なUnicode文字 `‐` (Hyphen, U+2010) を使う。

