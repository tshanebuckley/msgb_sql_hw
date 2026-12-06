# This file will load the data for you once the tables are intialized.
# You should not need to edit this file, but simple execute it after scrip 01.

awk '{$1=$1}1' OFS="," ./data/data.fam > ./data/fam.csv
awk '{$1=$1}1' OFS="," ./data/data.map > ./data/map.csv
awk '{$1=$1}1' OFS="," ./data/data.lgen > ./data/lgen.csv
