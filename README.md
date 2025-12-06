
* *Nama Lengkap:* Dwi Bagus Purwo Aji
* *NIM:* H1D023041
* *Shift Baru:* C | *Shift Asal:* D

---

## Video Demo
![resonsi2bgs](https://github.com/user-attachments/assets/464b1130-0d9a-433a-b47f-b20fdc2ff937)

---

## Penjelasan Kode & Fungsi (Code Breakdown)
Berikut adalah analisis mendalam mengenai fungsi-fungsi utama yang membangun aplikasi ini:

### 1. Autentikasi (login_page.dart & register_page.dart)
Sistem keamanan awal untuk membatasi akses pengguna.
* **Fungsi login()**:
  * Memvalidasi input agar tidak kosong.
  * Mengirim request HTTP POST ke endpoint /login.php dengan body username dan password.
  * *Logika:* Jika server merespons is_success: true, aplikasi menggunakan Navigator.pushReplacement untuk berpindah ke Home (agar user tidak bisa kembali ke login dengan tombol Back).
* **Fungsi register()**:
  * Mengirim data pengguna baru ke /register.php.
  * Password dienkripsi menggunakan MD5 di sisi server untuk keamanan dasar.

### 2. Dashboard & Tampil Data (home_page.dart)
Halaman utama yang memuat daftar buku dalam bentuk list vertikal.
* **Fungsi _getdata()**:
  * Berjalan secara asynchronous saat aplikasi dibuka (initState).
  * Mengambil data JSON dari endpoint /read.php menggunakan HTTP GET.
  * Mengubah state variabel _listdata dan mematikan loading indicator (setState).
* **Fungsi _deleteData(id)**:
  * Menerima parameter id buku yang dipilih.
  * Mengirim request HTTP POST ke /delete.php.
  * Jika sukses, fungsi otomatis memanggil kembali _getdata() untuk me-refresh tampilan tanpa perlu reload aplikasi.

### 3. Manajemen Input (add_edit_page.dart)
Halaman cerdas yang memiliki peran ganda (Dual Purpose) untuk efisiensi kode.
* **Logika Deteksi Mode (initState):
  * Sistem mengecek parameter widget.listData.
  * *Mode Edit:* Jika data tersedia, form input otomatis diisi dengan data lama (controller.text = ...).
  * *Mode Tambah:* Jika data kosong (null), form dibiarkan kosong.
* **Fungsi submitData()**:
  * Melakukan validasi input wajib.
  * Menentukan URL tujuan secara dinamis:
    * Jika sedang mengedit ➔ kirim ke /update.php.
    * Jika input baru ➔ kirim ke /create.php.
  * Mengirimkan 7 parameter wajib: judul, harga, jumlah, tanggal_masuk, volume, penulis, penerbit.

---

## 🔌 Spesifikasi Endpoint API
Backend dibangun menggunakan PHP Native yang menghubungkan aplikasi Flutter dengan Database MySQL.

| Method | Endpoint | Fungsi | Parameter Wajib |
| :--- | :--- | :--- | :--- |
| POST | /login.php | Cek kredensial user | username, password |
| POST | /register.php | Simpan user baru | username, password |
| GET | /read.php | Ambil semua data buku | - |
| POST | /create.php | Tambah stok buku | judul, harga, jumlah, tgl, vol, penulis, penerbit |
| POST | /update.php | Ubah data buku | id + semua param create |
| POST | /delete.php | Hapus buku | id |

---

## 🛠 Langkah Instalasi (Deployment)
1. *Persiapan Database:*
   * Buat database bernama responsi_abimart di localhost.
   * Import tabel users dan books.
2. *Setup Backend:*
   * Pindahkan folder responsi_api ke direktori htdocs (XAMPP).
   * Pastikan Apache & MySQL berjalan (Start).
3. *Eksekusi Mobile App:*
   * Buka terminal di folder project.
   * Jalankan flutter pub get untuk mengunduh dependency.
   * Jalankan flutter run.
   * Catatan: Gunakan IP 10.0.2.2 untuk Emulator atau IP LAN untuk Real Device.
