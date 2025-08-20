# 🚀 RestDemoWithDocker – Running Spring Boot JAR in Docker

Panduan langkah demi langkah untuk build, copy, dan menjalankan aplikasi Spring Boot di dalam Docker container berbasis OpenJDK.

---

## 1. Jalankan Container OpenJDK
Buat container dari image `openjdk:22-jdk` dan biarkan tetap hidup dengan perintah dummy:

```bash
docker run -d --name java_test openjdk:22-jdk tail -f /dev/null
```

---

## 2. Masuk ke Dalam Container
Jika ingin masuk ke terminal Linux di dalam container:

```bash
docker exec -it java_test bash
```

---

## 3. Copy JAR ke Container
Salin hasil build JAR ke dalam container (di folder `/tmp`):

```bash
docker cp target/RestDemoWithDocker-0.0.1-SNAPSHOT.jar java_test:/tmp
```

Output:
```
Successfully copied 21MB to java_test:/tmp
```

---

## 4. Verifikasi JAR di Dalam Container
Cek isi folder `/tmp` di dalam container:

```bash
docker exec java_test ls /tmp
```

Output:
```
RestDemoWithDocker-0.0.1-SNAPSHOT.jar
hsperfdata_root
```

---

## 5. Commit Container menjadi Image Baru
Simpan container `java_test` menjadi image baru:

```bash
docker commit java_test ahmad/test-demo-docker:v1
```

Output:
```
sha256:afabef4f4c36141633b7660479058c1edc4aba482374f0484d3100ad27a94b21
```

---

## 6. Buat Image dengan Default CMD
Supaya container otomatis menjalankan JAR saat `docker run`, commit ulang dengan `CMD`:

```bash
docker commit --change='CMD ["java","-jar","/tmp/RestDemoWithDocker-0.0.1-SNAPSHOT.jar"]' java_test ahmad/test-demo-docker:v2
```

Output:
```
sha256:9f753e6c6d969267d8d88348ba11f260c82cf782566b3820429d3390c2697265
```

---

## 7. Jalankan Aplikasi
Sekarang jalankan aplikasi langsung dari image baru:

```bash
docker run -p 8080:8080 ahmad/test-demo-docker:v2
```

- `-p 8080:8080` → memetakan port 8080 di container ke 8080 di host
- Akses aplikasi Spring Boot di browser atau Postman:
  ```
  http://localhost:8080
  ```

---

## 8. Hentikan & Hapus Container
Jika sudah tidak dipakai:

```bash
docker ps   # cek container yang jalan
docker stop <container_id>
docker rm <container_id>
```

---

✅ Dengan langkah ini, aplikasi Spring Boot kamu sudah berhasil dijalankan di Docker.  
Cukup build ulang JAR, copy ke container, lalu commit menjadi image versi baru sesuai kebutuhan.  
