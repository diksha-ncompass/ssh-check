odd_even(){
n=$1
if [[ $((n%2)) -eq 0 ]]; then 
echo "$n is even"
else
echo "$n is odd"
fi
}
echo "Enter number:"
read input
IFS=','

for i in $input; do
if [[ "$i" =~ ^[0-9]+$ ]]; then 
odd_even "$i"
else
echo "$i is not a valid integer"
fi
done
unset IFS
