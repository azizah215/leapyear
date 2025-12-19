#!/bin/bash

read a
read b

cnt=0

while [ $a -le $b ]
do
 if [ `expr $a % 400` -eq 0 ] || [ `expr $a % 4` -eq 0 -a `expr $a % 100` -ne 0 ]
 then
  echo $a
  cnt=`expr $cnt + 1`
 fi
 a=`expr $a + 1`
done

echo leap year total $cnt
