set terminal pdfcairo size 8,6 enhanced font 'Verdana,17' linewidth .5 rounded crop
set output 'inverz_CDF_tablice.pdf'

set xrange [0:1.1]
set yrange [0:4.1]
set xlabel "U"
set ylabel "F^{-1}(U)"
set key noautotitle



plot "datafile.txt" w lines,\
     last=0,\
     "" u 1:(oldlast=last,last=$1,$1==oldlast?$2:1/0) w points pt 6 lt 1,\
     last=0,\
     "" u 1:(oldlast=last,last=$1,$1==oldlast?1/0:$2) w points pt 7 lt 1
