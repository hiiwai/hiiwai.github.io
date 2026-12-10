#!/bin/sh

for FILE in intein*.html; do
  awk -f test2.awk ${FILE} > ${FILE}
done
