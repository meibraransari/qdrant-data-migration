# 🚀 Qdrant Data Migration: Source → Target Server

This repository demonstrates how to **migrate Qdrant collections from one server to another** safely, including handling empty collections.


## 🎬 Video Demonstration

[![Watch on Youtube](https://i.ytimg.com/vi/sKp9cwJ5yDI/maxresdefault.jpg)](https://youtu.be/sKp9cwJ5yDI)


## 🔹 Prerequisites

- Qdrant container with **gRPC enabled** (`QDRANT__SERVICE__ENABLE_GRPC: true`)  
- Source and target servers accessible via HTTP & gRPC  
- `jq` installed for JSON parsing  

> Example:
```bash
ssh user@192.168.1.210
cd /opt/qdrant
cat compose.yaml
    environment:
      QDRANT__SERVICE__ENABLE_GRPC: "true"
http://192.168.1.210:6333/dashboard
```

## 🔹 Clone Repo
```bash
git clone https://github.com/meibraransari/qdrant-data-migration.git
cd qdrant-data-migration
```

## 🔹 Migration Script

* Uses variables for `source_url` and `target_url`
* Loops through all collections
* Migrates collections using `qdrant-migration` docker image
* Logs success ✅ / failure ❌ per collection

`migration.sh` automates migration from **source** → **target**:

```bash
bash migration.sh
or
date=$(date +%Y-%m-%d_%H-%M-%S)
bash migration.sh 2>&1 | tee "log_migration_$date" 
```

## 🔹 Compare Source and Target

`compare_migration.sh` ensures migration integrity:

```bash
bash compare_migration.sh
```

* Compares `points_count` of each collection
* Prints table:

```bash
Collection         | Source Count | Target Count | Match
--------------------------------------------------------
dummy_collection1     |              |              | ✅
dummy_collection2     |              |              | ✅
dummy_collection3     |              |              | ✅
dummy_collection4     |              |              | ✅
```


## ⚡ Notes / Tips

* Empty collections can cause migration errors; use **dummy vectors** if needed
* Adjust `vector_dim` to match your actual data
* Logs are stored with timestamp: `log_migration_YYYY-MM-DD_HH-MM-SS`
* Automate using cron for regular migrations


## 🧪 Demo Output

```
✅ Collection 'dummy_collections1' populated with 5 dummy points.
Migrating collection 'dummy_collections1'...
✅ Migration succeeded for 'dummy_collections1'
...
```


## 🔗 Useful Links

* [Qdrant Documentation](https://qdrant.tech/documentation/)
* [Qdrant Migration Docker](https://qdrant.tech/documentation/tutorials-operations/migration/)


## 📝 License

This guide is provided as-is for educational and professional use.

## 🤝 Contributing
Feel free to suggest improvements or report issues via pull requests or the issues tab.

## 💼 Connect with Me 👇😊

*   🔥 [**YouTube**](https://www.youtube.com/@DevOpsinAction?sub_confirmation=1)
*   ✍️ [**Blog**](https://ibraransari.blogspot.com/)
*   💼 [**LinkedIn**](https://www.linkedin.com/in/ansariibrar/)
*   👨‍💻 [**GitHub**](https://github.com/meibraransari?tab=repositories)
*   💬 [**Telegram**](https://t.me/DevOpsinActionTelegram)
*   🐳 [**Docker Hub**](https://hub.docker.com/u/ibraransaridocker)

### ⭐ If You Found This Helpful...

***Please star the repo and share it! Thanks a lot!*** 🌟
