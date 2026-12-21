#!/bin/bash
d=$1
b=/tmp/bkp
mkdir $b
cp -r $d/* $b
echo done
