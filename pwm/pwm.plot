set terminal postscript color enhanced eps "Helvetica"

# シキノート, "三角波，のこぎり波，矩形波，その他の数式", 2016.1.11
# http://slpr.sakura.ne.jp/qp/periodic-analytical/

# 階段関数
f1(x) = floor(x)

# 矩形波
# k1(山幅,谷幅,x)
k1(a,b,x) = f1((x + a)/(a + b)) - f1(x/(a + b))

# 周期, mark長 (usec)
l = 1.25
t0h = 0.4
t1h = 0.8

b0(x,p) = (p*l<=x && x<=(p+1)*l) ? 1-k1(l-t0h,t0h,x-p*l) : 0
b1(x,p) = (p*l<=x && x<=(p+1)*l) ? 1-k1(l-t1h,t1h,x-p*l) : 0

# 180(d) = 10110100(b)
f(x) = b1(x,0)+b0(x,1)+b1(x,2)+b1(x,3)+ b0(x,4)+b1(x,5)+b0(x,6)+b0(x,7)

set samples 1000		# 描画点数

set size 1,0.4
unset grid
unset border
unset key
set xrange[-1.5:11]
set yrange[-.15:1.2]
set ytics ("Low" 0, "High" 1) nomirror
set xtics 0,1.25,10 nomirror
set xlabel "time ({/Symbol m}sec)"

set label 1 center at first 0.2*l,1.2 "\"1\""
set label 2 center at first 1.2*l,1.2 "\"0\""
set label 3 center at first 2.2*l,1.2 "\"1\""
set label 4 center at first 3.2*l,1.2 "\"1\""
set label 5 center at first 4.2*l,1.2 "\"0\""
set label 6 center at first 5.2*l,1.2 "\"1\""
set label 7 center at first 6.2*l,1.2 "\"0\""
set label 8 center at first 7.2*l,1.2 "\"0\""

plot f(x) with lines linewidth 4 linecolor rgb "red"
