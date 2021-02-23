<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
### 目次

- [Brain 特有の Xorg の設定について](#brain-%E7%89%B9%E6%9C%89%E3%81%AE-xorg-%E3%81%AE%E8%A8%AD%E5%AE%9A%E3%81%AB%E3%81%A4%E3%81%84%E3%81%A6)
- [xorg.conf](#xorgconf)
- [起こし方](#%E8%B5%B7%E3%81%93%E3%81%97%E6%96%B9)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->

# Brain 特有の Xorg の設定について

PW-Sx7 までは SoC に GPU が載っておらず、framebuffer (fbdev) のみが利用可能です。つまり、お手元の Linux マシンで Xorg が GPU と通信するときに使う仕組み (DRM, DRI) は利用できません。設定ファイルに fbdev を使用するように明示的に書くことで Xorg が動かせます。


# xorg.conf

設定ファイル xorg.conf の内容を以下に示します。vi か nano を使って以下の内容を `/etc/X11/xorg.conf` に書き込んでください。

```
Section "Device"
        Identifier "device"
        Driver     "fbdev"
EndSection
Section "Screen"
        Identifier "screen"
        Device     "device"
EndSection
```


# 起こし方

2021年2月23日現在では、Xorg はブートシークエンスと結合されていません。つまり、手で起動します。

```sh
$ Xorg &
$ openbox-session &
```

以上を実行した後にお好みのソフトを起動してください。

