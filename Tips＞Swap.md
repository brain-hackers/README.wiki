<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
### 目次

- [スワップの作成を推奨します](#%E3%82%B9%E3%83%AF%E3%83%83%E3%83%97%E3%81%AE%E4%BD%9C%E6%88%90%E3%82%92%E6%8E%A8%E5%A5%A8%E3%81%97%E3%81%BE%E3%81%99)
- [作成方法](#%E4%BD%9C%E6%88%90%E6%96%B9%E6%B3%95)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->

# スワップの作成を推奨します

Brain の DRAM は 128MB しかないので、簡単にメモリが食いつぶされます。この時、スワップがないと OOM Killer により重要なプロセスが終了される危険性があるため、スワップを作成することをおすすめします。

2021年2月23日現在のリリースではまだスワップ領域を標準で設定していません。Brain Hackers では将来のリリースで標準でスワップを設定することを検討しています。


# 作成方法

 1. 以下のコマンドを実行して、スワップのための領域を確保します

    今回の例では、256MB（これ以上を推奨）の領域を確保しています。他の容量にしたい場合は適宜 `bs` や `count` の値を変えてください。

    ```
    dd if=/dev/zero of=/swapfile bs=1M count=256
    chmod 0600 /swapfile
    ```

 2. スワップ領域を初期化します

    ```
    mkswap /swapfile
    ```

 3. スワップ領域を有効にします

    ```
    swapon /swapfile
    ```

