
a=10;
b=20;
c=30;

if [[ $a -gt $b && $a -gt $c ]]
then
	echo "$a is maximum number ";
elif [ $b -gt $c ]
then
	echo "$b is maximum number ";

else
	echo "$c is maximum number ";
fi
