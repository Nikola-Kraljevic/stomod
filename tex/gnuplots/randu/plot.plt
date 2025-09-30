set terminal pdfcairo size 8,6 enhanced font 'Verdana,17' linewidth .5 rounded crop
set output 'randu_3d_plot.pdf'

set view 80, 323
set xrange [0:1]
set yrange [0:1]
set zrange [0:1]
set grid
set xlabel "X_n"
set ylabel "X_{n+1}"
set zlabel "X_{n+2}"
set tmargin at screen 0.95
set bmargin at screen 0.13
set lmargin at screen 0.23
set rmargin at screen 0.85

splot 'randu_triples.csv' using 1:2:3 with points pt 7 ps 0.1 lc rgb "blue" notitle
