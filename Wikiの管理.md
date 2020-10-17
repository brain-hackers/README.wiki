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


# 各文章内の目次生成

各文章内の目次は、[doctoc](https://github.com/thlorenz/doctoc)で生成している。 `make doctoc` で呼ぶことが出来る。


# ファイル名とサイドバーの関係

サイドバーの目次は、Wikiに含まれるMarkdown文書のファイル名から `gen_sidebar.py` で自動生成している。 `make generate-sidebar` で呼ぶことが出来る。Wiki に文書を追加する度に実行してコミットする。

ファイル名に ` > `（前後にスペース必須）が含まれていると、その左側はセクション名と解釈される。

例えば、ページ `あ > か.md` は大見出し `あ` の下に箇条書きで `か` として描画される。

`あ > い.md` と `あ > い > う.md` は同時に存在できない。 `い` が単一のページなのかセクション名なのか区別できないからである。

` > ` はファイル名の中で2回まで使える。 `あ.md` や `あ > い > う.md` は valid だが、 `あ > い > う > え.md` は invalid となる。

ページ名にハイフン `-` (Hyphen-Minus, U+002D) を使いたい場合、そのままファイル名に入れるとページ名ではスペース扱いになってしまう。これを回避するために、よく似た別なUnicode文字 `‐` (Hyphen, U+2010) を使う。

