#!/bin/bash
# =========================
# Configuration variables
# =========================
source_url="http://192.168.1.210:6334"
target_url="http://192.168.1.201:6334"
# =========================
# Get list of collections
# =========================
curl -s "${source_url/6334/6333}/collections" | jq -r '.result.collections[].name' > collections.txt
echo "Collections to migrate:"
cat collections.txt
# =========================
# Migrate collections
# =========================
while read col; do
    echo "Migrating collection '$col'..."

    docker run --rm \
      registry.cloud.qdrant.io/library/qdrant-migration qdrant \
        --source.url "$source_url" \
        --source.collection "$col" \
        --target.url "$target_url" \
        --target.collection "$col"

    if [ $? -eq 0 ]; then
        echo "✅ Migration succeeded for '$col'"
    else
        echo "❌ Migration failed for '$col'"
    fi
done < collections.txt
echo "All migrations complete!"
