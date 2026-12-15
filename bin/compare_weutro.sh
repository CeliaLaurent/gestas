#!/bin/sh
#
# compares the source files with their originals
#
#-------------------------------------------------------

shybase="$HOME/shyfem"
compdir="$shybase/src/contrib/ecological/weutro"
utildir="$shybase/src/utils/shyutilmpi"

. $shybase/bin/colors.sh

files=$( ls *.f90 *.h )

for file in $files
do
  #echo $file
  dir=$compdir
  [ $file = "shympi_fake.f90" ] && continue
  [ $file = "writevars.f90" ] && dir=$utildir
  cmp $dir/$file $file > /dev/null
  if [ $? -ne 0 ]; then
    echo "${red}$file differing...${normal}"
  else
    echo "${green}$file ok...${normal}"
  fi
done

#-------------------------------------------------------

