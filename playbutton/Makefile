size = 100x100

all: ../demo1.jpg ../demo2.jpg

%.png: %.svg
	convert -background none -size $(size) $< $@

../%.jpg: %.jpg play.png
	convert $+ -gravity center -composite $@

clean:
	$(RM) *.png
