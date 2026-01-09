#!/bin/bash

create_vim_file() {
    local file_path=$1
    echo "  Creating: $file_path"
    vim -c ':wq' "$file_path" > /dev/null 2>&1
}

read -p "Enter destination directory: " DEST_DIR
read -p "Enter project name: " PROJECT_NAME

BASE_PATH="$DEST_DIR/$PROJECT_NAME"

if [ -d "$BASE_PATH" ]; then
    echo "Error: Directory '$BASE_PATH' already exists."
    exit 1
fi

mkdir -p "$BASE_PATH"
cd "$BASE_PATH" || exit

declare -a DIRS=("data" "script" "src/orders" "src/products" "src/users" "src/utils")
declare -a DATA_FILES=("data/orders.csv" "data/products.csv" "data/users.csv")
declare -a SCRIPT_FILES=("script/script1.sh" "script/script2.sh")
declare -a SRC_FILES=("src/orders/o1.txt" "src/orders/o2.txt" "src/orders/o3.txt" "src/products/p1.txt" "src/products/p2.txt" "src/users/u1.txt" "src/users/u2.txt" "src/utils/util1.txt" "src/utils/util2.txt")

echo " Building Folders..."
for dir in "${DIRS[@]}"; do
    mkdir -p "$dir"
    echo "  Folder created: $dir"
done

echo " Building Files with..."
for f in "${DATA_FILES[@]}"; do create_vim_file "$f"; done
for f in "${SCRIPT_FILES[@]}"; do create_vim_file "$f"; done
for f in "${SRC_FILES[@]}"; do create_vim_file "$f"; done

echo " Applying Permissions ..."
for f in "${DATA_FILES[@]}"; do
    chmod 644 "$f"
    echo "  Permission 644: $f"
done

for f in "${SCRIPT_FILES[@]}"; do
    chmod 755 "$f"
    echo "  Permission 755: $f"
done

echo "Script complete. Structure created successfully."

if command -v tree &> /dev/null; then
    tree "$BASE_PATH"
else
    echo "Tree structure (recursive):"
    ls -R "$BASE_PATH"
fi

