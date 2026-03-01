#!/bin/bash
SOURCE_URL="http://192.168.1.210:6334"
TARGET_URL="http://192.168.1.201:6334"
COLLECTIONS_FILE="collections.txt"
# =========================
# Get list of collections
# =========================
curl -s "${SOURCE_URL/6334/6333}/collections" | jq -r '.result.collections[].name' > collections.txt
echo "Collections to migrate:"
cat collections.txt

echo "Comparing points count for collections..."
echo "-----------------------------------------"
printf "%-50s %-15s %-15s %-10s\n" "Collection" "Source Count" "Target Count" "Match"
while read col; do
  # Get points_count from source
  src_count=$(curl -s "$SOURCE_URL/collections/$col" | jq -r '.result.points_count // "N/A"')

  # Get points_count from target
  tgt_count=$(curl -s "$TARGET_URL/collections/$col" | jq -r '.result.points_count // "N/A"')

  # Compare
  if [ "$src_count" = "$tgt_count" ]; then
    match="✅"
  else
    match="❌"
  fi

  printf "%-50s %-15s %-15s %-10s\n" "$col" "$src_count" "$tgt_count" "$match"
done < "$COLLECTIONS_FILE"
