#!/bin/bash
#
#

PARTS="
locomotive();0x
"

mkdir -p stl
mkdir -p image
echo "$PARTS" | grep -v "^#" | grep .. | while read PART
do
    CMD=`echo $PART | cut -d";" -f1`
    NAME=`echo $PART | cut -d";" -f1 | tr -d ";" | sed "s|()||g" | tr "(" "_" | tr -d ")" | tr "," "_" | tr "=" "_"`
    DESC=`echo $PART | cut -d";" -f2- | tr " " "_"`
    echo "###############################"
    echo "# $NAME ($DESC)"
    echo "###############################"
    if test -e stl/$NAME-$DESC.stl
    then
        echo "skip"
    else
        echo "" > export.scad
        echo "use <emma.scad>" >> export.scad
        echo "" >> export.scad
        echo "$CMD;" >> export.scad
        echo "" >> export.scad
        openscad --export-format stl -o stl/$NAME-$DESC.stl export.scad
        openscad -o image/$NAME.png export.scad
    fi
    echo ""
done

rm -rf export.scad

