# RestDemoWithDocker

Proyek ini adalah contoh sederhana aplikasi **Spring Boot** yang dijalankan di dalam **Docker container**.  
Terdapat dua cara untuk membuat image:

1. **Menggunakan `docker commit`** (cara cepat / eksperimen).
2. **Menggunakan `Dockerfile`** (cara direkomendasikan untuk production).

---

## 🚀 Persiapan
Pastikan project sudah di-build dengan Maven sehingga menghasilkan JAR di folder `target/`:

```sh
mvn clean package -DskipTests
```

Hasil build:
```
target/RestDemoWithDocker-0.0.1-SNAPSHOT.jar
```

---

## 📌 Cara 1: Menggunakan `docker commit`

### 1. Jalankan container dari base image
```sh
docker run -it --name java_test openjdk:22-jdk jshell
```

### 2. Salin JAR ke dalam container
```sh
docker cp target/RestDemoWithDocker-0.0.1-SNAPSHOT.jar java_test:/tmp/
```

### 3. Commit container menjadi image baru
```sh
docker commit \
  --change='CMD ["java","-jar","/tmp/RestDemoWithDocker-0.0.1-SNAPSHOT.jar"]' \
  java_test ahmad/test-demo-docker:v2
```

### 4. Jalankan image
```sh
docker run -p 8080:8080 ahmad/test-demo-docker:v2
```

---

## 📌 Cara 2: Menggunakan Dockerfile (direkomendasikan)

### Dockerfile
```dockerfile
FROM openjdk:22-jdk
WORKDIR /app
COPY target/RestDemoWithDocker-0.0.1-SNAPSHOT.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
```

### 1. Build image
```sh
docker build -t ahmad/test-demo-docker:v3 .
```

### 2. Jalankan container
```sh
docker run -p 8080:8080 ahmad/test-demo-docker:v3
```

Atau jalankan di background:
```sh
docker run -d -p 8080:8080 ahmad/test-demo-docker:v3
```

---

## 🌐 Akses Aplikasi
Buka browser atau gunakan `curl`:

```sh
curl http://localhost:8080/hello
```

Respon:
```
hello world
```

---

## 🛠 Debugging

- Cek container yang sedang jalan:
  ```sh
  docker ps
  ```
- Cek log aplikasi:
  ```sh
  docker logs <container_id>
  ```
- Masuk ke container:
  ```sh
  docker exec -it <container_id> sh
  ```

---

## 🔖 Versi Image
- `ahmad/test-demo-docker:v2` → dibuat dengan `docker commit`
- `ahmad/test-demo-docker:v3` → dibuat dengan `Dockerfile`

Gunakan tag berbeda (`v4`, `v5`, dst) untuk versi berikutnya.
