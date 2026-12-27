

function makepool() {
cd libpool
echo building libpool.
make > /dev/null
test $? -ne 0 && { echo unable to build libpool!; failed=1; exit $failed;}
cd ..
}

function dotest() {
	d=$1
	shift

	echo -en test: $d "\t\t"
	cd $d
	make > /dev/null
	test "$?" -ne "0" && { echo "make for test {$d} failed!"; failed=1; exit $failed;}

	a="$@"
	$a > testoutput 2>&1
	cmp -s testoutput output
	if test "$?" -ne "0"; then
		echo "test $d failed! output was:";
		cat testoutput; 
		echo;
		failed=1; 
	else
		echo "success";
	fi

	make clean > /dev/null
	cd ..
}

failed=0
dotest caseinsensitive ./caseinsensitive
dotest errorhandler ./errorhandler
dotest fallback ./fallback
dotest modules ./module
dotest noinline ./noinline
dotest simple ./simple
dotest argdouble ./argdouble
makepool
dotest context ./context
dotest duplicates ./duplicate sample.conf

exit "$failed"
