# PWMシリアル通信の実装

LEDテープの[製品紹介](http://ssci.to/1400)や
WS2812Bコントローラの[データシート](https://cdn-shop.adafruit.com/datasheets/WS2812B.pdf)
を見るとわかるように，LEDの色を制御するには，(24ビット &times; LEDモジュール数) の色情報を，
周期1.25&micro;sec，High出力時間0.4または0.8&micro;secの波形で表して，
LEDテープに送る必要がある。
例えば2進数 10110100 を送りたい場合は，以下のグラフのような波形をLEDテープに向けて出力すればよい。

<img src="https://raw.github.com/wiki/kut-tktlab/serial-led-pi/pwm/pwm.png" width="600" />

