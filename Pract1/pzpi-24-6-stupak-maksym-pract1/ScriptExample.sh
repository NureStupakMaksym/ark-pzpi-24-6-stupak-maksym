 # ПОГАНИЙ ПРИКЛАД
 for f in *.flac
 do
 n=`echo $f | cut -d' ' -f1`
 rest=`echo $f | cut -d' ' -f2-`
 mv $f $n" - "$rest
 done
