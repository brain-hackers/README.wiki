<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
### 目次

- [テキストベースでないブラウザを使うのは困難です](#%E3%83%86%E3%82%AD%E3%82%B9%E3%83%88%E3%83%99%E3%83%BC%E3%82%B9%E3%81%A7%E3%81%AA%E3%81%84%E3%83%96%E3%83%A9%E3%82%A6%E3%82%B6%E3%82%92%E4%BD%BF%E3%81%86%E3%81%AE%E3%81%AF%E5%9B%B0%E9%9B%A3%E3%81%A7%E3%81%99)
- [Midori](#midori)
- [テキストベースブラウザ](#%E3%83%86%E3%82%AD%E3%82%B9%E3%83%88%E3%83%99%E3%83%BC%E3%82%B9%E3%83%96%E3%83%A9%E3%82%A6%E3%82%B6)
- [その他](#%E3%81%9D%E3%81%AE%E4%BB%96)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->

# テキストベースでないブラウザを使うのは困難です

PW-Sx7 までの Brain が搭載している SoC は初代 Raspberry Pi のクロック周波数の約半分の速度で動作し、メモリ容量も半分以下の 128MB しかありません。つまり、インターネットブラウジングは現実的ではありません。例えば、[極めて高速に表示されることで有名な著名人のサイト](http://abehiroshi.la.coocan.jp/)の表示に実測15秒ほどかかります。また、Twitter は表示不可能です。


# Midori

代表的な軽量なブラウザの選択肢に Midori があります。Brainux にはプリインストールされています。Xorg が起動している状態で、以下のコマンドを実行すると Midori が起動します。

   ```
   $ DISPLAY=:0 midori
   ```

# テキストベースブラウザ

Lynx や w3m は非常にスムーズに動作します。現実的なスピードで Web サイトを閲覧するにはこれらをおすすめします。


# その他

Midori がほぼ唯一のかろうじて使用に耐えうるグラフィカルなブラウザで、それ以外では [`surf`](https://surf.suckless.org/) も動作することを確認していますが、速度はほとんど変わりません。

