
str="Lannisters Always Pay Their Debts";

lengthOfString="${#str}";
echo "$lengthOfString";
echo "Upper case: ${str^^}";
echo "Lower case: ${str,,}";

#Replce a string
echo "${str/Always/Never}";

#Slicing
echo "${str:0:15}";
