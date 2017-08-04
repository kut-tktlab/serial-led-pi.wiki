size = 100x100

all: ../demo1.jpg ../demo2.jpg

%.png: %.svg
	convert -background none -size $(size) $< $@

../demo1.jpg: demo1.jpg play.png
	convert $+ -gravity center -composite $@
../demo2.jpg: demo2.jpg play2.png
	convert $+ -gravity center -composite $@

play2.svg: play.svg
	perl -pe 's/\b(fill-opacity=)"[\d\.]*"/\1"0.5"/' $< >$@

clean:
	$(RM) *.png play2.svg ../demo?.jpg
