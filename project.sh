#!/bin/bash

create_vim_file(){
local file_path=$1
echo "Creating file:$file_path"
vim -c ':wq' "$file_path" > /dev/null 2>&1
}

echo "Enter the destination directory:"
read -r DEST_DIR
echo "Enter the project folder name:"
read -r PROJ_NAME

BASE_PATH="$DEST_DIR/$PROJ_NAME"

if [ -d "$BASE_PATH" ]; then 
echo "Error:Directory '$BASE_PATH' already exists."
exit 1
fi

echo "Creating project structure in : $BASE_PATH"
declare -a DIRS=("data" "script" "src/orders" "src/products" "src/users" "src/utils")
declare -a DATA_FILES=("data/orders.csv" "data/products.csv" "data/users.csv")
declare -a SCRIPT_FILES=("script/script1.sh" "script/script2.sh")
declare -a SRC_FILES=("src/orders/o1.txt" "src/orders/o2.txt" "src/orders/o3.txt" "src/products/p1.txt" "src/products/p2.txt" "src/users/u1.txt" "src/users/u2.txt" "src/utils/util1.txt" "src/utils/util2.txt")
mkdir -p "$BASE_PATH"
cd "$BASE_PATH" || exit

echo "Creating Directories..." 
for dir in "${DIR[@]}";do
mkdir -p "$dir"
echo " Folder created : $dir"
done

echo "Creating Data Files..."
for file in "${DATA_FILES[@]}"; do create_vim_file "$file";done

echo "Creating Script Files..."
for file in "${SCRIPT_FILES[@]}"; do create_vim_file "$file"; done

echo "Creating Source Files..."
for file in "${SRC_FILES[@]}" ; do create_vim_file "$file"; done

echo "Setting Permissions"
for file in "${DATA_FILES[@]}"; do
chmod 644 "$file"
echo " Permissions set for data file : $file"
done

for file in "${SCRIPT_FILES[@]}"; do
chmod 755 "$file"
echo "Permissions set for script file : $file"
done

echo "Script complete . Structure created successfully."
