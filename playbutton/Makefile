size = 40x32
position = -gravity southeast -geometry +15+15

all: ../demo1.jpg ../demo2.jpg

%.png: %.svg
	convert -background none -size $(size) $< $@

../demo1.jpg: demo1.jpg play.png
	convert $+ $(position) -composite $@
../demo2.jpg: demo2.jpg play2.png
	convert $+ $(position) -composite $@

play2.svg: play.svg
	perl -pe 's/\b((fill|stroke)-opacity=)"[\d\.]*"/\1"0.7"/' $< >$@

clean:
	$(RM) *.png play2.svg ../demo?.jpg
