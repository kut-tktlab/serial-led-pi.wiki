<img src="https://raw.github.com/wiki/kut-tktlab/serial-led-pi/ac-adapter/diagram.png" width="500" />
<br>
<br>

When the number of LEDs to drive is small,
you can draw power from a GPIO 5V pin to your LED strip.
When you use a strip with many LEDs,
I think it is better to supply electricity to your LED strip
directly from an AC-to-DC adapter (as like the above diagram).

Be sure to connect the negative contact of the AC adapter
to *both* a GPIO GND pin of the Raspberry Pi
and the GND contact of the LED strip.
I placed
[a bypass capacitor](https://en.wikipedia.org/wiki/Decoupling_capacitor)
(100&micro;F) between the 5V and the GND,
though the LED strip may work well without the capacitor
(I have not tested it).

# When is an AC adapter necessary?

I don't have enough knowledge to answer
how much current can be drawn from the 5V pin
of the Raspberry Pi.
However, I think that you can draw about 1A from
the 5V pin of
the Raspberry Pi 3 Model B (WITHOUT ANY WARRANTY).

References:

* https://www.raspberrypi.org/help/faqs/#powerReqs
* https://github.com/superjamie/lazyweb/wiki/Raspberry-Pi-Power
* https://www.raspberrypi.org/documentation/hardware/raspberrypi/schematics/README.md

The retailer of my LED strip
([Switch Science](https://www.switch-science.com/catalog/1399/))
says that the maximum current draw is approx. 53mA per LED.
In my experiment,
the current draw was approx. 35mA per LED
when I made LEDs sparkle in white with the maximum brightness.
(Note that when you run `sample.py` of [this repository](https://github.com/kut-tktlab/serial-led-pi/), 
the current draw may decrease to about one third 
because the program make each LED sparkle
only in red, green, or blue.
In my experiment, the current draw of `rainbow.py` was
similar to that of `sample.py`.)

If you assume that the current draw of your LED strip
is 50mA per LED and
your Raspberry Pi can provide 1A current from the 5V pin,
then you can drive 20 LEDs using the 5V pin of your Raspberry Pi.
When the number of LEDs is more than that, you may need an AC adapter for your LED strip.