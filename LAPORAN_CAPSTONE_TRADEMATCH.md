# LAPORAN CAPSTONE PROJECT

---

## SAMPUL DEPAN (COVER)

<div align="center">

**Capstone Project**

### **TRADEMATCH: APLIKASI BARTER BARANG BERBASIS MOBILE DENGAN SISTEM *SWIPE-MATCH*, OBROLAN *REAL-TIME*, DAN PELACAKAN JANJI TEMU**

`[SISIPKAN LOGO FAKULTAS ILMU KOMPUTER DAN TEKNOLOGI INFORMASI USU DI SINI]`

**OLEH:**

| Nama Lengkap | NIM |
| :--- | :--- |
| `[Nama Anggota 1 - Project Manager]` | `[NIM 1]` |
| `[Nama Anggota 2 - Lead Mobile Developer]` | `[NIM 2]` |
| `[Nama Anggota 3 - Backend & Database Engineer]` | `[NIM 3]` |
| `[Nama Anggota 4 - UI/UX Designer]` | `[NIM 4]` |
| `[Nama Anggota 5 - QA & Testing Engineer]` | `[NIM 5]` |
| `[Nama Anggota 6 - Documentation & DevOps]` | `[NIM 6]` |
| `[Nama Anggota 7 - Opsional jika 7 orang]` | `[NIM 7]` |

**Dosen Pengampu:** `[Nama Lengkap & Gelar Dosen Pengampu MPTI]`

**PROGRAM STUDI TEKNOLOGI INFORMASI**  
**FAKULTAS ILMU KOMPUTER DAN TEKNOLOGI INFORMASI**  
**UNIVERSITAS SUMATERA UTARA**  
**MEDAN**  
**2026**

</div>

---

## RINGKASAN EKSEKUTIF

Proyek *Capstone Project* pada mata kuliah Manajemen Proyek Teknologi Informasi (MPTI) ini menghasilkan perangkat lunak berbasis *mobile* bernama **TradeMatch**, yaitu aplikasi barter barang modern yang dirancang untuk memfasilitasi pertukaran barang bekas layak pakai secara aman, efisien, dan interaktif tanpa transaksi uang tunai.

Permasalahan utama yang diangkat adalah banyaknya barang layak pakai yang menumpuk di masyarakat (khususnya mahasiswa dan masyarakat urban), sementara praktik barter konvensional di media sosial atau forum daring sering kali tidak terstruktur, sulit menemukan kecocokan kebutuhan dua arah (*double coincidence of wants*), tidak memiliki sistem negosiasi terpadu, serta minim jaminan keamanan saat pertemuan tatap muka (*meet-up*).

Untuk menyelesaikan permasalahan tersebut, tim merancang dan membangun aplikasi **TradeMatch** menggunakan kerangka kerja **Flutter** (Dart SDK `^3.9.2`) pada sisi klien (*client*) serta arsitektur *serverless* **Supabase** pada sisi peladen (*backend*) yang mencakup basis data **PostgreSQL** dengan *Row Level Security* (RLS), **Supabase Auth** (JWT), **Supabase Storage**, **Supabase Realtime** (WebSocket), dan 6 **Edge Functions** berbasis TypeScript/Deno. Fitur utama yang berhasil diimplementasikan meliputi: (1) autentikasi dan manajemen profil pengguna; (2) pengelolaan inventaris barang (*Barang Saya*) lengkap dengan unggah foto hingga 5 gambar dan estimasi nilai dalam Rupiah (IDR); (3) halaman **Jelajah** dengan mekanisme *swipe* kanan/kiri, peninjauan spesifikasi detail barang (*Spek*), serta pencarian dan filter berdasarkan kata kunci, kategori, rentang harga, dan kondisi; (4) pencocokan otomatis (*mutual match*); (5) ruang obrolan *real-time* dengan fitur berbagi lokasi; (6) penjadwalan janji temu (*meet-up*) dan pelacakan lokasi langsung (*live tracking*) berbasis *OpenStreetMap* (`flutter_map`); serta (7) konfirmasi barter dua pihak dan sistem ulasan/rating.

Pelaksanaan proyek dijalankan selama 14 minggu dengan mengintegrasikan pendekatan *Agile Scrum* dan standar **PMBOK (9 Knowledge Areas)**, mulai dari tahap inisiasi, perencanaan ruang lingkup, penjadwalan, manajemen sumber daya dan risiko, implementasi, hingga pengujian otomatis (*unit & widget testing* dengan hasil 5/5 skenario pengujian lulus) serta verifikasi langsung pada emulator Android.

---

## DAFTAR ISI

*(Catatan: Saat disalin ke Microsoft Word, gunakan fitur **References → Table of Contents → Automatic Table** agar nomor halaman romawi i, ii, iii dan angka arab 1, 2, 3 terisi otomatis sesuai tata letak A4.)*

- RINGKASAN EKSEKUTIF .............................................................................................. i
- DAFTAR ISI ................................................................................................................... ii
- DAFTAR TABEL ............................................................................................................ iii
- DAFTAR GAMBAR ........................................................................................................ iv
- DAFTAR LAMPIRAN ..................................................................................................... v
- **BAB I PENDAHULUAN**
  - 1.1. Latar Belakang Masalah
  - 1.2. Rumusan Masalah
  - 1.3. Tujuan
  - 1.4. Batasan Masalah
  - 1.5. Integrasi Mata Kuliah yang Terkait dengan Produk
- **BAB II TINJAUAN PUSTAKA**
  - 2.1. Konsep Barter Digital dan Ekonomi Sirkular
  - 2.2. Pengembangan Aplikasi *Mobile* dengan Flutter
  - 2.3. Arsitektur *Serverless* dan *Backend-as-a-Service* (Supabase)
  - 2.4. *Location-Based Service* (LBS) dan *OpenStreetMap*
  - 2.5. Manajemen Proyek Teknologi Informasi (PMBOK & *Agile*)
- **BAB III METODE PERANCANGAN**
  - 3.1. Metode yang Digunakan
  - 3.2. Tahapan Perancangan
- **BAB IV HASIL DAN PEMBAHASAN**
  - 4.1. Hasil Perancangan dan Implementasi Produk *TradeMatch*
  - 4.2. Penerapan Manajemen Proyek TI (*9 Knowledge Areas*)
- **BAB V KESIMPULAN**
  - 5.1. Kesimpulan
  - 5.2. Saran Pengembangan Berkelanjutan
- **DAFTAR PUSTAKA**
- **LAMPIRAN**

---

## DAFTAR TABEL

- Tabel 1.1. Integrasi Mata Kuliah Terkait Produk *TradeMatch*
- Tabel 3.1. Spesifikasi Perangkat Keras dan Perangkat Lunak Pengembangan
- Tabel 4.1. Spesifikasi Teknis Aplikasi *TradeMatch*
- Tabel 4.2. Daftar *Supabase Edge Functions* pada *TradeMatch*
- Tabel 4.3. Struktur Tabel Utama Basis Data PostgreSQL
- Tabel 4.4. Ringkasan Modul dan Fitur Implementasi Aplikasi *TradeMatch*
- Tabel 4.5. Hasil Pengujian Fungsional (*Black-Box* & Otomatis)
- Tabel 4.6. Jadwal Pelaksanaan Proyek 14 Minggu (*Time Management*)
- Tabel 4.7. Estimasi Rencana Anggaran Biaya Proyek (*Cost Management*)
- Tabel 4.8. Struktur Organisasi dan Pembagian Peran Tim (*Human Resource Management*)
- Tabel 4.9. Matriks Komunikasi Proyek (*Communications Management*)
- Tabel 4.10. Register dan Mitigasi Risiko Proyek (*Risk Management*)

---

## DAFTAR GAMBAR

- Gambar 3.1. Tahapan Perancangan Aplikasi *TradeMatch*
- Gambar 4.1. Arsitektur Sistem *Serverless* *TradeMatch*
- Gambar 4.2. Alur Status Transaksi Barter (*Swap Status Flow*)
- Gambar 4.3. *Entity Relationship Diagram* (ERD) Basis Data *TradeMatch* *(tambahkan gambar visual manual)*
- Gambar 4.4. Tampilan Antarmuka *Splash Screen* dan *Welcome Page* *(sisipkan screenshot manual)*
- Gambar 4.5. Tampilan Halaman Jelajah (*Explore*), Filter Pencarian, dan Detail Spesifikasi Barang *(sisipkan screenshot manual)*
- Gambar 4.6. Tampilan Halaman Barang Saya (*Library*) dan Form Tambah Barang *(sisipkan screenshot manual)*
- Gambar 4.7. Tampilan Dialog *Match*, Ruang Obrolan *Real-Time*, dan Pelacakan Janji Temu (*Meet-Up*) *(sisipkan screenshot manual)*
- Gambar 4.8. Tampilan Halaman Profil dan Riwayat Barter *(sisipkan screenshot manual)*

---

## DAFTAR LAMPIRAN

- Lampiran 1. *Log Book* Kegiatan Tim (Minggu 1 s.d. Minggu 14)
- Lampiran 2. Struktur *Source Code* dan Tautan Repositori Produk
- Lampiran 3. Buku Manual Penggunaan Aplikasi *TradeMatch*
- Lampiran 4. Gambar Rancangan (*Wireframe* / *Mockup* / ERD)
- Lampiran 5. *Softcopy* Poster Produk (Ukuran A0) dan Tautan Video Promosi

---

# BAB I  
# PENDAHULUAN

### 1.1. Latar Belakang Masalah

Perkembangan gaya hidup konsumtif di kalangan masyarakat modern, termasuk mahasiswa dan pekerja muda, menyebabkan banyak barang berkualitas seperti perangkat elektronik, buku, pakaian, perlengkapan olahraga, dan perlengkapan rumah tangga menumpuk tanpa terpakai meskipun masih sangat layak digunakan. Di sisi lain, kebutuhan akan barang baru terus meningkat sementara daya beli masyarakat sering kali terbatas. Konsep barter atau tukar-menukar barang sebenarnya merupakan solusi ekonomi sirkular yang efektif untuk mengurangi limbah barang sekaligus memenuhi kebutuhan tanpa harus mengeluarkan uang tunai.

Meskipun demikian, praktik barter di era digital saat ini masih banyak dilakukan secara manual melalui grup media sosial, forum daring, atau aplikasi pesan instan umum. Cara konvensional tersebut memiliki berbagai kelemahan nyata:
1. **Sulitnya menemukan kecocokan dua arah (*double coincidence of wants*)**: Pengguna harus menelusuri unggahan satu per satu secara acak tanpa mekanisme pencocokan berdasarkan barang yang dimiliki dan barang yang diinginkan.
2. **Informasi barang tidak terstruktur**: Detail kondisi, estimasi nilai barang dalam Rupiah, foto barang, serta lokasi pemilik sering kali tidak lengkap sehingga menyulitkan pengambilan keputusan sebelum menawarkan barter.
3. **Proses negosiasi dan janji temu tidak terintegrasi**: Pengguna harus berpindah-pindah aplikasi untuk berdiskusi, menentukan titik temu (*meet-up*), dan memantau posisi lawan transaksi, yang meningkatkan risiko pembatalan sepihak maupun kerawanan keamanan.
4. **Minimnya rekam jejak kepercayaan**: Tidak adanya sistem konfirmasi penyelesaian barter dua pihak serta ulasan (*review*) dan peringkat (*rating*) membuat pengguna ragu terhadap kredibilitas calon rekan barter.

Berdasarkan permasalahan nyata tersebut, melalui mata kuliah *Capstone Project* Manajemen Proyek Teknologi Informasi (MPTI), tim merancang dan mengembangkan **TradeMatch**, sebuah aplikasi barter barang berbasis *mobile* yang mengadaptasi mekanisme interaksi *swipe-match* (geser kanan untuk menyukai, geser kiri untuk melewati) yang intuitif, dilengkapi dengan peninjauan spesifikasi barang, pencarian dan filter terstruktur, obrolan *real-time*, penjadwalan serta pelacakan lokasi janji temu berbasis peta, dan sistem ulasan pasca-barter.

### 1.2. Rumusan Masalah

Berdasarkan latar belakang di atas, rumusan masalah dalam *Capstone Project* ini adalah:
1. Bagaimana merancang dan membangun aplikasi *mobile* barter barang yang memudahkan pengguna menemukan pasangan barter yang cocok secara cepat dan terstruktur?
2. Bagaimana menyediakan mekanisme komunikasi *real-time*, penjadwalan janji temu berbasis lokasi (*maps*), serta konfirmasi dan ulasan pasca-barter untuk meningkatkan kenyamanan dan kepercayaan pengguna?
3. Bagaimana menerapkan kaidah Manajemen Proyek Teknologi Informasi berdasarkan *9 Knowledge Areas* (PMBOK) dalam merencanakan, mengeksekusi, memantau, dan mengendalikan pembangunan perangkat lunak *TradeMatch* secara kolaboratif dalam tim selama satu semester?

### 1.3. Tujuan

Tujuan pelaksanaan *Capstone Project* ini adalah:
1. Menghasilkan perangkat lunak berbasis *mobile* Android bernama **TradeMatch** yang mampu memfasilitasi proses barter barang dari tahap unggah barang, eksplorasi *swipe-match*, negosiasi obrolan *real-time*, janji temu berbasis peta, hingga konfirmasi selesai dan pemberian ulasan.
2. Mengintegrasikan pengetahuan dan keterampilan dari berbagai mata kuliah inti Program Studi S-1 Teknologi Informasi USU ke dalam satu produk perangkat lunak yang fungsional dan siap didemonstrasikan.
3. Melatih penerapan prinsip Manajemen Proyek TI (*Scope, Time, Cost, Quality, Human Resource, Communications, Risk, Procurement*, dan *Integration Management*) serta mengasah *softskill* kerja sama tim, kepemimpinan, komunikasi, dan pengambilan keputusan.

### 1.4. Batasan Masalah

Agar pengembangan proyek tetap fokus, terukur, dan selesai sesuai jadwal 14 minggu, ditetapkan batasan masalah sebagai berikut:
1. Platform target implementasi dan pengujian utama adalah perangkat **Android** (melalui Android Emulator maupun perangkat fisik Android) menggunakan Flutter.
2. Transaksi yang didukung adalah **barter barang dengan barang** (non-tunai); estimasi nilai barang dalam mata uang Rupiah (IDR) berfungsi sebagai referensi kewajaran nilai tukar, bukan integrasi *payment gateway*.
3. Fitur peta dan pelacakan lokasi janji temu menggunakan layanan terbuka **OpenStreetMap** melalui pustaka `flutter_map` dan GPS perangkat (`geolocator`), tanpa bergantung pada layanan peta berbayar.
4. Layanan *backend* menggunakan paket *cloud* **Supabase** (PostgreSQL, Auth, Storage, Realtime, dan Edge Functions) untuk skala prototipe dan demonstrasi produk *Capstone Project*.
5. Notifikasi pada versi saat ini menggunakan *Supabase Realtime* yang dipadukan dengan notifikasi lokal (`flutter_local_notifications`) saat aplikasi aktif/terhubung, belum menggunakan *push notification* latar belakang penuh berbasis Firebase Cloud Messaging (FCM).

### 1.5. Integrasi Mata Kuliah yang Terkait dengan Produk

Produk *TradeMatch* mengintegrasikan kompetensi dari berbagai mata kuliah pada kurikulum Program Studi S-1 Teknologi Informasi USU (sesuai Tabel 1 Panduan *Capstone Project*), sebagaimana dirincikan pada Tabel 1.1.

**Tabel 1.1. Integrasi Mata Kuliah Terkait Produk *TradeMatch***

| No. | Kode Mata Kuliah | Nama Mata Kuliah | Bentuk Penerapan pada Produk *TradeMatch* |
| :-: | :--- | :--- | :--- |
| 1. | TIF1103 | Dasar Pemrograman | Penerapan logika pemrograman, struktur kontrol, fungsi, dan struktur data dasar pada bahasa Dart dan TypeScript. |
| 2. | TIF1201 / TIF2106 | Pemrograman Berorientasi Objek & Lanjutan | Penerapan konsep *class*, enkapsulasi, *singleton pattern* (`SupabaseService`), pemodelan objek domain (`BarterItem`, `Item`, `Meetup`, `ChatMessage`, `User`), serta pewarisan widget Flutter. |
| 3. | TIF1205 / TIF2104 | Sistem Basis Data & Manajemen Sistem Basis Data | Perancangan skema relasional PostgreSQL (9 tabel utama + migrasi skema `001`–`006`), normalisasi, *foreign key*, indeks, serta *trigger* dan kueri relasional. |
| 4. | TIF2201 | Analisis dan Desain Sistem | Identifikasi kebutuhan fungsional/non-fungsional, perancangan alur proses bisnis (*swap status flow*), arsitektur sistem, dan pemodelan ERD/Use Case. |
| 5. | TIF2202 | Jaminan dan Keamanan Informasi | Penerapan autentikasi berbasis *JSON Web Token* (JWT), penyimpanan token aman (`flutter_secure_storage`), dan kebijakan *Row Level Security* (RLS) per pengguna di PostgreSQL. |
| 6. | TIF2204 / TIF3103 | Interaksi Manusia dan Komputer & Desain Interaksi | Perancangan antarmuka modern yang intuitif (*swipe card*, *glassmorphism*, *shimmer loading*, *haptic feedback*, konsistensi Bahasa Indonesia, serta penanganan *empty/error state*). |
| 7. | TIF3106 | Pemrograman Mobile | Pembangunan aplikasi *mobile* menggunakan **Flutter**, integrasi kamera/galeri (`image_picker`), sensor GPS (`geolocator`), penyimpanan lokal (`Hive`), dan izin perangkat (`permission_handler`). |
| 8. | TIF3209 | Sistem Interaktif | Implementasi komunikasi obrolan *real-time* berbasis WebSocket (*Supabase Realtime*) dan pembaruan posisi *live tracking* pada peta interaktif saat hari janji temu. |
| 9. | TIF3213 | Cloud Computing | Pemanfaatan arsitektur *serverless* dan *Backend-as-a-Service* (Supabase), penyimpanan objek *cloud* (*Storage Bucket*), serta eksekusi *Edge Functions* (Deno) di *cloud*. |

---

# BAB II  
# TINJAUAN PUSTAKA

### 2.1. Konsep Barter Digital dan Ekonomi Sirkular

Ekonomi sirkular (*circular economy*) menekankan perpanjangan siklus hidup produk melalui pemanfaatan kembali (*reuse*), perbaikan, dan pertukaran barang untuk menekan volume limbah konsumen. Barter digital memodernisasi sistem pertukaran barang tradisional dengan memanfaatkan teknologi informasi untuk mempertemukan penawaran dan permintaan secara efisien. Adaptasi mekanisme *double opt-in matching* (kedua belah pihak harus sama-sama menyukai barang lawan sebelum ruang negosiasi dibuka) terbukti mengurangi *spam* penawaran dan meningkatkan relevansi interaksi antar pengguna.

### 2.2. Pengembangan Aplikasi *Mobile* dengan Flutter

**Flutter** adalah kerangka kerja (*framework*) antarmuka pengguna sumber terbuka yang dikembangkan oleh Google untuk membangun aplikasi terkompilasi secara *native* untuk *mobile*, web, dan desktop dari satu basis kode (*single codebase*) menggunakan bahasa pemrograman **Dart**. Flutter menggunakan mesin *rendering* grafis mandiri (*Impeller/Skia*) sehingga mampu menghasilkan animasi 60–120 fps, responsivitas tinggi, serta konsistensi tampilan lintas perangkat Android. Pada proyek ini, Flutter dikombinasikan dengan ekosistem paket seperti `appinio_swiper` untuk gestur geser kartu, `cached_network_image` untuk optimalisasi gambar jaringan, dan `Hive` untuk penyimpanan *cache* lokal yang ringan.

### 2.3. Arsitektur *Serverless* dan *Backend-as-a-Service* (Supabase)

*Backend-as-a-Service* (BaaS) memungkinkan tim pengembang fokus pada logika bisnis dan pengalaman pengguna tanpa harus mengelola infrastruktur peladen secara manual. **Supabase** merupakan platform BaaS sumber terbuka berbasis **PostgreSQL** yang menyediakan:
- **PostgreSQL dengan *Row Level Security* (RLS)**: Pengamanan akses data langsung pada level baris tabel berdasarkan identitas pengguna terautentikasi (`auth.uid()`).
- **Supabase Auth**: Manajemen autentikasi pengguna berbasis JWT (*JSON Web Token*).
- **Supabase Realtime**: Sinkronisasi perubahan data basis data secara *real-time* melalui protokol WebSocket (*Postgres Changes*).
- **Supabase Storage**: Layanan penyimpanan berkas media (foto barang dan foto profil) berbasis *bucket*.
- **Supabase Edge Functions**: Fungsi *serverless* berbasis *runtime* Deno/TypeScript untuk mengeksekusi logika bisnis kritis di sisi peladen (seperti pencegahan *race condition* saat *mutual match* dan validasi konfirmasi barter ganda).

### 2.4. *Location-Based Service* (LBS) dan *OpenStreetMap*

*Location-Based Service* (LBS) adalah layanan berbasis informasi geografis yang memanfaatkan posisi perangkat pengguna melalui GPS (*Global Positioning System*). Dalam aplikasi *TradeMatch*, LBS dimanfaatkan untuk mendeteksi kota/lokasi barang secara otomatis (*reverse geocoding* melalui pustaka `geocoding`), menampilkan lokasi barang di sekitar pengguna, memilih titik temu (*meet-up*) pada peta **OpenStreetMap** (`flutter_map`), serta melakukan pelacakan lokasi secara langsung (*live tracking*) pada hari pertemuan yang disepakati.

### 2.5. Manajemen Proyek Teknologi Informasi (PMBOK & *Agile*)

Menurut *Project Management Institute* (PMI) dalam *Project Management Body of Knowledge* (PMBOK), manajemen proyek TI meliputi pengelolaan terpadu terhadap **9 Knowledge Areas** utama, yaitu *Integration, Scope, Time, Cost, Quality, Human Resource, Communications, Risk,* dan *Procurement Management* melalui lima kelompok proses (*Initiating, Planning, Executing, Monitoring & Controlling,* dan *Closing*). Untuk pengembangan perangkat lunak modern, kerangka PMBOK sangat efektif dipadukan dengan metodologi **Agile Scrum** yang membagi pekerjaan ke dalam iterasi pendek (*sprint*) agar tim dapat beradaptasi cepat terhadap umpan balik dosen pembimbing dan hasil pengujian lapangan.

---

# BAB III  
# METODE PERANCANGAN

### 3.1. Metode yang Digunakan

Pengembangan proyek *TradeMatch* menerapkan pendekatan hibrida yang menggabungkan:
1. **Kerangka Manajemen Proyek PMBOK (9 Knowledge Areas)**: Digunakan sebagai standar tata kelola perencanaan ruang lingkup, jadwal 14 minggu, pembagian peran tim, estimasi biaya, pengendalian kualitas, komunikasi, dan mitigasi risiko proyek.
2. **Metodologi Pengembangan Perangkat Lunak *Agile Scrum***: Digunakan pada fase eksekusi dan perancangan produk (Minggu 4 s.d. Minggu 11) dengan siklus iterasi mingguan (*sprint*) yang terdiri dari *sprint planning*, implementasi fitur, *code review*, asistensi dosen, serta pengujian fungsional sebelum melangkah ke modul berikutnya.

### 3.2. Tahapan Perancangan

Tahapan perancangan sistem dilaksanakan secara sistematis sesuai alur berikut:

```
[1. Identifikasi Masalah & Kebutuhan]
                  │
                  ▼
[2. Perancangan Arsitektur & Basis Data (PostgreSQL + RLS + Edge Functions)]
                  │
                  ▼
[3. Perancangan Antarmuka (UI/UX) & Design System]
                  │
                  ▼
[4. Implementasi Modul Aplikasi (Auth, Library, Explore, Chat, Meetup, Review)]
                  │
                  ▼
[5. Pengujian (Unit Test, Widget Test, Black-Box & Emulator Android)]
                  │
                  ▼
[6. Evaluasi, Perbaikan UX/Bahasa, Dokumentasi & Publikasi]
```
*Gambar 3.1. Tahapan Perancangan Aplikasi TradeMatch*

Adapun spesifikasi lingkungan pengembangan yang digunakan tim disajikan pada Tabel 3.1.

**Tabel 3.1. Spesifikasi Perangkat Keras dan Perangkat Lunak Pengembangan**

| Kategori | Komponen | Spesifikasi / Versi |
| :--- | :--- | :--- |
| **Perangkat Keras** | Laptop Pengembangan | Prosesor Intel Core i5 / AMD Ryzen 5 (min. RAM 8–16 GB), OS Windows 11 |
| **Perangkat Uji** | Android Emulator / Perangkat Fisik | Pixel 4 AVD (`sdk gphone64 x86_64`, Android 16 / API 36) & Android SDK |
| **Perangkat Lunak** | Framework & SDK | Flutter Stable, Dart SDK `^3.9.2`, Java JDK 17+ |
| **IDE & Alat Bantu** | Editor & Manajemen Kode | Visual Studio Code / Android Studio, Git & GitHub |
| **Backend & Cloud** | Platform BaaS | Supabase Cloud (PostgreSQL, Deno Edge Functions, Realtime, Storage) |

---

# BAB IV  
# HASIL DAN PEMBAHASAN

### 4.1. Hasil Perancangan dan Implementasi Produk *TradeMatch*

#### 4.1.1. Arsitektur Sistem

Aplikasi *TradeMatch* menerapkan arsitektur *Serverless Modern* yang memisahkan lapisan presentasi *mobile* (Flutter) dari lapisan layanan data dan logika bisnis kritis (*Supabase Platform*). Seluruh komunikasi klien dikonsolidasikan melalui kelas *singleton* `SupabaseService` (`Flutter/lib/services/supabase_service.dart`).

```
┌─────────────────────────────────────────────────────────────────────┐
│                        Flutter Mobile Client                        │
│  ┌─────────────┐  ┌─────────────┐  ┌──────────────┐  ┌───────────┐  │
│  │   Screens   │  │   Widgets   │  │   Services   │  │  Models   │  │
│  │ (UI/UX)     │  │ (Reusable)  │  │ (Supabase &  │  │ (Domain   │  │
│  │             │  │             │  │  Hive Cache) │  │  Entities)│  │
│  └─────────────┘  └─────────────┘  └──────┬───────┘  └───────────┘  │
└───────────────────────────────────────────┼─────────────────────────┘
                                            │ HTTPS / WSS (JWT)
                                            ▼
┌─────────────────────────────────────────────────────────────────────┐
│                          Supabase Platform                          │
│  ┌─────────────┐  ┌─────────────┐  ┌──────────────┐  ┌───────────┐  │
│  │    Auth     │  │  Database   │  │   Realtime   │  │  Storage  │  │
│  │    (JWT)    │  │ (PostgreSQL │  │  (WebSocket  │  │  (Images  │  │
│  │             │  │   + RLS)    │  │   Changes)   │  │   Bucket) │  │
│  └─────────────┘  └──────┬──────┘  └──────────────┘  └───────────┘  │
│                          │                                          │
│  ┌───────────────────────┴───────────────────────────────────────┐  │
│  │               Supabase Edge Functions (Deno/TS)               │  │
│  │  get-explore-feed │ process-swipe │ suggest-location          │  │
│  │  accept-location  │ confirm-trade │ create-review             │  │
│  └───────────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────────┘
```
*Gambar 4.1. Arsitektur Sistem Serverless TradeMatch*

**Tabel 4.1. Spesifikasi Teknis Aplikasi *TradeMatch***

| Aspek | Implementasi Teknis |
| :--- | :--- |
| **Frontend Framework** | Flutter (Dart SDK `^3.9.2`), Material Design + *Custom Design Tokens* (`theme/`) |
| **Backend & Database** | Supabase PostgreSQL dengan *Row Level Security* (RLS) & 6 skrip migrasi SQL |
| **Autentikasi** | Supabase Auth (Email/Password + JWT) & penyimpanan token `flutter_secure_storage` |
| **Interaksi Swipe** | `appinio_swiper` v2.1.0 + animasi hati & *haptic feedback* |
| **Peta & Lokasi** | `flutter_map` v6.1.0 + OpenStreetMap + `geolocator` v11.0.0 + `geocoding` v2.1.1 |
| **Cache & Media** | `Hive` v2.2.3 + `cached_network_image` v3.3.0 + `image_picker` v1.0.7 |
| **Notifikasi** | Supabase Realtime (`PostgresChanges`) + `flutter_local_notifications` v19.5.0 |

**Tabel 4.2. Daftar *Supabase Edge Functions* pada *TradeMatch***

| No. | Nama Edge Function | Fungsi dan Tanggung Jawab Bisnis |
| :-: | :--- | :--- |
| 1. | `get-explore-feed` | Menghasilkan daftar barang barter terpersonalisasi, menyaring barang milik sendiri serta barang yang sudah pernah di-*swipe*. |
| 2. | `process-swipe` | Memproses aksi *like* atau *skip*, mendeteksi kecocokan dua arah (*mutual match*), dan membuat catatan `swaps` baru secara atomik. |
| 3. | `suggest-location` | Menyimpan usulan lokasi dan jadwal pertemuan (*meet-up*) pada transaksi `swaps` aktif. |
| 4. | `accept-location` | Mengonfirmasi kesepakatan titik temu dan jadwal pertemuan antara kedua belah pihak (`location_agreed`). |
| 5. | `confirm-trade` | Memvalidasi konfirmasi penyelesaian barter dari kedua pemilik barang hingga status berubah menjadi `completed`. |
| 6. | `create-review` | Menyimpan ulasan dan rating pasca-barter serta menegakkan aturan satu ulasan per pengguna per transaksi. |

#### 4.1.2. Perancangan Basis Data dan Alur Status Barter

Skema basis data PostgreSQL dibangun melalui 6 berkas migrasi berurutan (`001_initial_schema.sql` hingga `006_meetup_live_tracking.sql`) yang mencakup 9 tabel inti (ditambah tabel pelacakan lokasi langsung saat *meet-up*), sebagaimana tercantum pada Tabel 4.3.

**Tabel 4.3. Struktur Tabel Utama Basis Data PostgreSQL**

| No. | Nama Tabel | Deskripsi dan Atribut Utama |
| :-: | :--- | :--- |
| 1. | `users` | Data profil pengguna (`id`, `name`, `email`, `phone`, `default_location_city`, `profile_picture_url`, `rating`). |
| 2. | `categories` | Master kategori barang (`id`, `name`: Elektronik, Fashion, Buku, Olahraga, Rumah Tangga, Gaming, Lainnya). |
| 3. | `items` | Data barang barter (`id`, `user_id`, `title`, `description`, `category_id`, `condition`, `estimated_value`, `currency`, `location_city`, `location_lat`, `location_lon`, `wants_description`, `status`). |
| 4. | `item_images` | Relasi multi-foto untuk setiap barang beserta urutan tampil (`item_id`, `image_url`, `display_order`). |
| 5. | `item_wants` | Preferensi kategori barang yang diinginkan pemilik sebagai penukar (`item_id`, `category_id`). |
| 6. | `swipes` | Riwayat interaksi *swipe* pengguna (`swiper_user_id`, `swiper_item_id`, `swiped_on_item_id`, `action`). |
| 7. | `swaps` | Data transaksi barter yang sudah *match* (`item_a_id`, `item_b_id`, `status`, data jadwal/lokasi *meet-up*, konfirmasi dua pihak). |
| 8. | `messages` | Pesan obrolan dalam ruang `swaps`, mendukung pesan teks, berbagi titik lokasi, dan penanda baca (`read_at`). |
| 9. | `notifications` | Notifikasi aktivitas sistem (`new_swap`, `new_message`, perubahan status transaksi). |
| 10. | `meetup_live_locations` | Penyimpanan koordinat GPS sementara secara *real-time* saat hari janji temu (*live tracking* migrasi `006`). |

Alur perubahan status transaksi barter (*Swap Status Flow*) diilustrasikan pada Gambar 4.2.

```
[Swipe Kanan (Like)] ──► [Mutual Match] ──► [Swap Aktif (active)]
                                                   │
                          ┌────────────────────────┼────────────────────────┐
                          ▼                        ▼                        ▼
                 [location_suggested]         [Negosiasi]              [cancelled]
                          │
                          ▼
                  [location_agreed] ──► [Live Tracking Hari-H]
                          │
                          ▼
                [Konfirmasi Dua Pihak] ──► [completed] ──► [Ulasan & Rating]
```
*Gambar 4.2. Alur Status Transaksi Barter (Swap Status Flow)*

#### 4.1.3. Implementasi Fitur Utama Aplikasi

Seluruh rancangan telah diimplementasikan ke dalam modul-modul layar Flutter (terintegrasi dalam navigasi 4 tab utama: **Jelajah**, **Obrolan**, **Barangku**, **Profil**, serta tombol aksi cepat `+` untuk menambah barang) sebagaimana dirangkum pada Tabel 4.4.

**Tabel 4.4. Ringkasan Modul dan Fitur Implementasi Aplikasi *TradeMatch***

| No. | Modul / Halaman | Berkas Utama (`Flutter/lib/`) | Fungsionalitas yang Diimplementasikan |
| :-: | :--- | :--- | :--- |
| 1. | **Splash, Welcome & Autentikasi** | `main.dart`, `auth/welcome_page.dart`, `auth/auth_page.dart` | *Splash screen* dengan logo *TradeMatch* (`#F28B00`), pengecekan sesi JWT otomatis, registrasi, dan login email/kata sandi. |
| 2. | **Jelajah (*Explore*) & Filter** | `screens/explore_screen.dart`, `screens/search_filter_page.dart`, `screens/item_detail_page.dart` | Kartu *swipe* kanan (*like*) / kiri (*skip*), pemilih barang milik sendiri yang ditawarkan, tombol **Spek** & ketuk kartu untuk melihat spesifikasi lengkap barang, tombol **Filter** (kata kunci, kategori, rentang harga Rupiah, kondisi barang) dengan indikator filter aktif, navigasi cepat ke Profil, serta penanganan *error state* koneksi yang informatif. |
| 3. | **Barang Saya (*Library*) & Tambah/Edit Barang** | `screens/library_screen.dart`, `screens/add_item_page.dart` | Grid inventaris barang milik pengguna dengan badge status (`AKTIF`/`SELESAI`), form tambah/edit barang hingga 5 foto, input estimasi nilai dalam **Rupiah (Rp/IDR)**, pilihan kondisi Bahasa Indonesia, dan deteksi lokasi otomatis via GPS. |
| 4. | **Obrolan *Real-Time* (*Chat*)** | `chat/chat_list.dart`, `chat/chat_detail.dart`, `chat/location_picker_modal.dart` | Daftar obrolan pasangan *match* dengan badge pesan belum dibaca, pengiriman pesan teks *real-time* via WebSocket, dan fitur berbagi lokasi pada peta. |
| 5. | **Janji Temu (*Meet-Up*) & *Live Tracking*** | `chat/meetup_scheduler_sheet.dart`, `chat/meetup_banner.dart`, `screens/meetup_tracking_page.dart` | Pengajuan & persetujuan jadwal serta titik lokasi pertemuan di peta OpenStreetMap, diikuti fitur *live tracking* posisi kedua pengguna pada hari-H pertemuan. |
| 6. | **Konfirmasi Barter, Riwayat & Ulasan** | `widgets/trade_complete_dialog.dart`, `screens/trade_history_page.dart`, `screens/submit_review_page.dart`, `screens/reviews_page.dart` | Konfirmasi penyelesaian barter oleh kedua belah pihak, pencatatan riwayat barter, serta pemberian rating bintang dan komentar ulasan. |
| 7. | **Profil & Pengaturan** | `profile/profile.dart`, `profile/edit_profile_page.dart`, `profile/settings_page.dart` | Tampilan profil pengguna dengan avatar *default* logo *TradeMatch*, edit biodata/foto profil, riwayat barter, dan *logout*. |

*(Catatan: Sisipkan tangkapan layar/screenshot aplikasi dari Android Emulator di bawah bagian ini sebagai Gambar 4.4 s.d. Gambar 4.8.)*

#### 4.1.4. Hasil Pengujian Perangkat Lunak

Pengujian dilakukan menggunakan dua pendekatan: (1) pengujian otomatis (`flutter test` dan `dart analyze`) serta (2) pengujian *black-box* langsung pada Android Emulator (`Pixel 4`, API 36). Hasil pengujian disajikan pada Tabel 4.5.

**Tabel 4.5. Hasil Pengujian Fungsional (*Black-Box* & Otomatis)**

| No. | Skenario Pengujian | Jenis Uji | Hasil yang Diharapkan | Status |
| :-: | :--- | :--- | :--- | :-: |
| 1. | Parsing model `Meetup` & deteksi hari *live tracking* (`meetup_test.dart`) | *Unit Test* | Status `location_agreed` pada hari-H mengaktifkan *tracking*; `location_suggested` tidak aktif. | **Lulus (4/4)** |
| 2. | Render halaman pembuka `WelcomePage` (`widget_test.dart`) | *Widget Test* | Menampilkan identitas `TradeMatch` dan tombol aksi autentikasi tanpa error. | **Lulus (1/1)** |
| 3. | Analisis statis kode (`dart analyze`) | *Static Analysis* | 0 *compile error* pada seluruh modul inti yang dikembangkan. | **Lulus** |
| 4. | Login & sesi otomatis pada Android Emulator | *Black-Box* | Pengguna berhasil login dan diarahkan ke halaman utama `/main` (tab Jelajah). | **Lulus** |
| 5. | Tambah & kelola barang dengan harga IDR (Rp) | *Black-Box* | Barang tersimpan di Supabase (`currency: IDR`) dengan foto dan lokasi, tampil di tab Barangku. | **Lulus** |
| 6. | Cek spesifikasi barang & Filter di halaman Jelajah | *Black-Box* | Ketuk kartu/tombol **Spek** membuka detail barang; filter menyaring feed sesuai kriteria & dapat di-reset. | **Lulus** |
| 7. | *Swipe* kanan/kiri, *Match*, dan Obrolan *Real-Time* | *Black-Box* | *Mutual like* memunculkan dialog *Match* dan membuka ruang obrolan *real-time*. | **Lulus** |
| 8. | Penanganan error koneksi pada halaman Jelajah | *Black-Box* | Saat jaringan gagal/timeout, tampil pesan *"Gagal memuat daftar barang"* + tombol **Coba Lagi**. | **Lulus** |

---

### 4.2. Penerapan Manajemen Proyek TI (*9 Knowledge Areas*)

Pelaksanaan *Capstone Project TradeMatch* dikelola menggunakan sembilan area pengetahuan manajemen proyek TI (*9 Knowledge Areas* PMBOK) sebagai berikut:

#### 4.2.1. *Project Integration Management*
Tim menyusun *Project Charter* (Proposal *Capstone Project*) pada awal semester yang menyepakati visi produk *TradeMatch*, ruang lingkup fitur inti, target luaran perangkat lunak Android, serta mekanisme kontrol perubahan (*change control*). Setiap perubahan spesifikasi—seperti penyesuaian estimasi harga dari USD ke Rupiah (IDR), penambahan tombol tinjau spesifikasi (*Spek*) di halaman Jelajah, serta penyeragaman antarmuka ke Bahasa Indonesia—dicatat, dievaluasi dampaknya terhadap jadwal, dan diintegrasikan melalui sistem kontrol versi Git.

#### 4.2.2. *Project Scope Management*
Ruang lingkup proyek didefinisikan dalam *Work Breakdown Structure* (WBS) yang terbagi menjadi 5 paket pekerjaan utama: (1) Inisiasi & Analisis Kebutuhan; (2) Perancangan UI/UX & Skema Basis Data; (3) Pengembangan Backend Supabase (Migrasi SQL, RLS, 6 Edge Functions); (4) Pengembangan Aplikasi Mobile Flutter (7 Modul Utama); serta (5) Pengujian, Dokumentasi Laporan, Poster A0, dan Video Promosi. Untuk mencegah *scope creep*, fitur di luar batasan (seperti *payment gateway* tunai dan versi iOS) ditempatkan sebagai saran pengembangan lanjut.

#### 4.2.3. *Project Time Management*
Penjadwalan proyek disusun mengikuti rentang waktu 14 minggu perkuliahan sesuai Panduan *Capstone Project* MPTI USU, seperti ditunjukkan pada Tabel 4.6.

**Tabel 4.6. Jadwal Pelaksanaan Proyek 14 Minggu (*Time Management*)**

| Minggu | Fase Proyek | Rincian Aktivitas & *Deliverables* |
| :-: | :--- | :--- |
| 1 | Inisiasi | Kontrak kuliah, pembentukan tim proyek, dan pemetaan keahlian anggota. |
| 2–3 | Perencanaan | Pemilihan topik *TradeMatch*, perumusan masalah & solusi, penyusunan proposal, penentuan metode *Agile* + PMBOK, dan pengumpulan data kebutuhan pengguna. |
| 4–5 | Perancangan | Perancangan arsitektur sistem, ERD basis data PostgreSQL, skrip migrasi awal, dan desain *wireframe*/UI aplikasi. |
| 6–8 | Eksekusi (*Sprint* 1–2) | Implementasi Auth, Profil, Barang Saya (*Library*), Tambah Barang, halaman Jelajah (*Swipe*), serta Edge Functions (`get-explore-feed`, `process-swipe`). |
| 9–10 | Eksekusi (*Sprint* 3) | Implementasi Obrolan *Real-Time*, fitur Janji Temu (*Meet-Up*) & *Live Tracking* OpenStreetMap, Konfirmasi Barter, serta Ulasan/Rating. |
| 11 | Monitoring & Pengujian | Pengujian menyeluruh di emulator Android, perbaikan bug & UI (konversi harga ke IDR, tombol Spek, penyambungan Filter & Profil, *error handling*, penyeragaman Bahasa Indonesia), serta asistensi dosen. |
| 12 | Penyusunan Laporan | Penyusunan dan pengumpulan Laporan Akhir *Capstone Project* beserta lampiran *Log Book* dan buku manual. |
| 13–14 | Penutupan & Pameran | Penyusunan PPT presentasi, pembuatan Poster A0, produksi & unggah Video promosi (1–5 menit), presentasi produk, dan pameran kampus. |

#### 4.2.4. *Project Cost Management*
Karena proyek memanfaatkan perangkat lunak sumber terbuka dan layanan *cloud* paket gratis (*free tier*), biaya operasional pengembangan dapat ditekan seminimal mungkin. Rincian estimasi biaya proyek disajikan pada Tabel 4.7.

**Tabel 4.7. Estimasi Rencana Anggaran Biaya Proyek (*Cost Management*)**

| No. | Komponen Biaya | Keterangan | Estimasi Biaya (Rp) |
| :-: | :--- | :--- | ---: |
| 1. | Layanan *Cloud Backend* | Supabase Free Tier (PostgreSQL, Auth, Storage, Edge Functions) | Rp 0 |
| 2. | Peta & *Geocoding* | OpenStreetMap (`flutter_map`) — Sumber Terbuka | Rp 0 |
| 3. | *Tools* Pengembangan | Flutter SDK, VS Code, Android Studio, GitHub | Rp 0 |
| 4. | Cetak Laporan & Jilid | Cetak laporan akhir kertas A4 + jilid (sesuai kebutuhan prodi) | Rp 50.000 |
| 5. | Cetak Poster Pameran | Cetak Poster Promosi ukuran A0 (bahan *albatros*/*luster*) | Rp 75.000 |
| 6. | Kuota Internet & Akomodasi Tim | Koordinasi daring, pengujian *cloud*, dan pembuatan video | Rp 100.000 |
| | **Total Estimasi Biaya** | | **Rp 225.000** |

#### 4.2.5. *Project Quality Management*
Pengendalian kualitas (*Quality Assurance & Quality Control*) diterapkan melalui:
- **Standar Kode & Analisis Statis**: Menggunakan `flutter_lints` dan verifikasi rutin `dart analyze` agar tidak ada kesalahan sintaks atau *dead code*.
- **Pengujian Otomatis**: Menjalankan `flutter test` (`meetup_test.dart` dan `widget_test.dart`) setiap selesai perubahan besar (hasil akhir 5/5 lulus).
- **Uji Kegunaan (*Usability*)**: Melakukan iterasi perbaikan UI/UX berdasarkan evaluasi langsung di emulator, seperti menambahkan tombol **Spek** sebelum *swipe*, mengganti koordinat mentah menjadi kartu lokasi rapi, mengonversi tampilan mata uang ke Rupiah, serta menyeragamkan bahasa antarmuka.

#### 4.2.6. *Project Human Resource Management*
Tim proyek terdiri dari 6–7 mahasiswa semester 7 Program Studi S-1 Teknologi Informasi USU dengan pembagian peran dan tanggung jawab yang jelas (Tabel 4.8) agar seluruh pekerjaan berjalan paralel tanpa tumpang tindih.

**Tabel 4.8. Struktur Organisasi dan Pembagian Peran Tim (*Human Resource Management*)**

| No. | Peran (*Role*) | Nama Anggota | Tanggung Jawab Utama |
| :-: | :--- | :--- | :--- |
| 1. | *Project Manager* | `[Isi Nama Anggota 1]` | Menyusun jadwal, memantau progres *sprint*, manajemen risiko, koordinasi asistensi dosen. |
| 2. | *Lead Mobile Developer* | `[Isi Nama Anggota 2]` | Arsitektur Flutter, modul Jelajah (*Explore*), *Swipe*, Filter, dan integrasi `SupabaseService`. |
| 3. | *Mobile Feature Developer* | `[Isi Nama Anggota 3]` | Modul Obrolan *Real-Time*, Janji Temu (*Meet-Up*), *Live Tracking* Peta, dan Profil/Library. |
| 4. | *Backend & Database Engineer* | `[Isi Nama Anggota 4]` | Skema PostgreSQL, migrasi SQL, kebijakan RLS, Supabase Storage, dan 6 Edge Functions Deno. |
| 5. | *UI/UX Designer* | `[Isi Nama Anggota 5]` | *Design system* (warna, tipografi, logo *TradeMatch*), *wireframe*, desain poster A0, dan slide presentasi. |
| 6. | *QA & Documentation Engineer* | `[Isi Nama Anggota 6]` | Penyusunan skenario pengujian, *unit/widget test*, pelaporan bug, laporan akhir, dan buku manual. |
| 7. | *Media & Support* *(Opsional)* | `[Isi Nama Anggota 7]` | Produksi & penyuntingan video promosi produk (1–5 menit) serta dukungan pengujian perangkat. |

#### 4.2.7. *Project Communications Management*
Untuk menjaga keselarasan antar anggota tim dan dosen pengampu, ditetapkan pola komunikasi terstruktur sebagaimana pada Tabel 4.9.

**Tabel 4.9. Matriks Komunikasi Proyek (*Communications Management*)**

| Jenis Komunikasi | Frekuensi | Media / Saluran | Peserta | Tujuan |
| :--- | :--- | :--- | :--- | :--- |
| *Daily/Quick Sync* | 2–3x per minggu | Grup WhatsApp / Discord | Seluruh Anggota Tim | Pembaruan progres singkat dan identifikasi hambatan teknis. |
| *Weekly Sprint Review* | Mingguan | Rapat Tatap Muka / Google Meet | Seluruh Anggota Tim | Demo hasil *sprint*, *code review* di GitHub, dan rencana minggu berikutnya. |
| Asistensi Dosen | Berkala (Minggu 4–11) | Tatap Muka di Kampus / LMS | Perwakilan Tim & Dosen Pengampu | Konsultasi arah produk, validasi kesesuaian panduan, dan umpan balik perbaikan. |

#### 4.2.8. *Project Risk Management*
Tim mengidentifikasi risiko teknis maupun non-teknis sejak fase perencanaan serta menyiapkan rencana mitigasi dan tindak lanjut yang terukur pada Tabel 4.10.

**Tabel 4.10. Register dan Mitigasi Risiko Proyek (*Risk Management*)**

| ID | Deskripsi Risiko | Dampak | Probabilitas | Strategi Mitigasi yang Dilakukan |
| :-: | :--- | :---: | :---: | :--- |
| R1 | Keterlambatan sinkronisasi antara skema basis data Supabase dan model Flutter. | Tinggi | Sedang | Menerapkan skrip migrasi SQL berurutan (`001`–`006`) dan pengujian integrasi langsung setiap perubahan tabel. |
| R2 | Perbedaan dependensi/versi Gradle & emulator Android di laptop anggota tim. | Sedang | Tinggi | Menyediakan panduan setup Windows di `README.md` serta skrip `run_tradematch.bat` untuk standardisasi lingkungan. |
| R3 | Kegagalan koneksi jaringan atau *timeout* pada *Edge Function* saat demo. | Tinggi | Sedang | Menerapkan penanganan *error state* yang jelas (`rethrow` + layar *"Gagal memuat daftar barang"* + tombol **Coba Lagi**) dan *cache* lokal Hive. |
| R4 | Ketidakseimbangan beban kerja atau bentrok jadwal kuliah anggota tim. | Sedang | Sedang | Membagi modul secara terpisah di repositori Git dan memantau progres mingguan melalui *Log Book*. |
| R5 | Risiko keamanan privasi pengguna saat berbagi lokasi *meet-up*. | Tinggi | Rendah | Mengaktifkan *Row Level Security* (RLS) di PostgreSQL dan membatasi *live tracking* hanya saat status `location_agreed` pada hari-H. |

#### 4.2.9. *Project Procurement Management*
Pengadaan dalam proyek ini berfokus pada pemilihan dan pemanfaatan komponen perangkat lunak pihak ketiga (*third-party packages* dan layanan *cloud*) secara legal sesuai lisensi sumber terbuka (*MIT/BSD/Apache 2.0*). Seluruh pustaka dikelola secara terpusat melalui berkas `Flutter/pubspec.yaml` dan `supabase/functions/deno.json`, sedangkan layanan infrastruktur (Supabase dan OpenStreetMap) dipilih dengan mempertimbangkan keandalan, dokumentasi lengkap, serta efisiensi biaya (Rp 0 untuk fase pengembangan dan demonstrasi).

---

# BAB V  
# KESIMPULAN

### 5.1. Kesimpulan

Berdasarkan seluruh rangkaian kegiatan perancangan, implementasi, pengujian, dan penerapan manajemen proyek pada *Capstone Project* ini, dapat disimpulkan bahwa:
1. Aplikasi *mobile* **TradeMatch** berhasil dirancang dan dibangun menggunakan **Flutter** dan arsitektur *serverless* **Supabase** untuk menyelesaikan permasalahan barter barang konvensional melalui mekanisme *swipe-match*, tinjauan spesifikasi barang (*Spek*), filter pencarian terstruktur, manajemen inventaris barang dalam mata uang Rupiah (IDR), obrolan *real-time*, janji temu berbasis peta *OpenStreetMap* dengan *live tracking*, serta konfirmasi dan ulasan pasca-barter.
2. Seluruh modul inti telah melalui pengujian otomatis (*unit & widget test* 5/5 lulus, `dart analyze` 0 error) dan verifikasi langsung pada Android Emulator, serta telah disempurnakan dari sisi konsistensi Bahasa Indonesia dan penanganan *error* jaringan.
3. Penerapan **9 Knowledge Areas** Manajemen Proyek TI (PMBOK) yang dipadukan dengan iterasi *Agile Scrum* selama 14 minggu membantu tim menjaga ketepatan ruang lingkup, pembagian tugas yang efektif, pengendalian kualitas perangkat lunak, serta mitigasi risiko teknis secara terukur.

### 5.2. Saran Pengembangan Berkelanjutan

Untuk pengembangan produk *TradeMatch* ke tahap komersial atau *start-up* di masa mendatang, disarankan beberapa peningkatan berikut:
1. **Integrasi *Push Notification* Latar Belakang (FCM)**: Menambahkan Firebase Cloud Messaging agar pengguna tetap menerima notifikasi *match* dan pesan baru meskipun aplikasi sedang tertutup.
2. **Fitur Pelaporan dan Pemblokiran (*Report & Block*)**: Menyediakan mekanisme pelaporan barang fiktif atau pengguna yang melanggar aturan komunitas disertai panel moderasi admin.
3. **Rekomendasi Berbasis Pembelajaran Mesin (*Machine Learning*)**: Mengembangkan algoritma rekomendasi barang yang lebih personal berdasarkan riwayat *swipe*, kategori favorit, dan kedekatan radius geografis.
4. **Dukungan Multi-Platform (iOS & Web) serta Pembaruan *Build Toolchain***: Melakukan kompilasi untuk iOS dan memperbarui versi Gradle/AGP/Kotlin agar siap dipublikasikan ke Google Play Store dan Apple App Store.

---

# DAFTAR PUSTAKA

1. Aptikom. (2023). *Panduan Kurikulum Berbasis Outcome-Based Education (OBE) Bidang Informatika dan Komputer*. Jakarta: Asosiasi Pendidikan Tinggi Informatika dan Komputer.
2. Badan Akreditasi Nasional Perguruan Tinggi (BAN-PT). (2022). *Peraturan BAN-PT Nomor 8 Tahun 2022 tentang Instrumen Akreditasi Program Studi (IAPS) Sarjana Infokom*. Jakarta: BAN-PT.
3. Flutter Dev Team. (2025). *Flutter Documentation: Build apps for any screen*. Diakses dari https://docs.flutter.dev/
4. OpenStreetMap Contributors. (2025). *OpenStreetMap Documentation & Tile Usage Policy*. Diakses dari https://www.openstreetmap.org/
5. Pressman, R. S., & Maxim, B. R. (2020). *Software Engineering: A Practitioner's Approach* (9th ed.). New York: McGraw-Hill Education.
6. Project Management Institute (PMI). (2021). *A Guide to the Project Management Body of Knowledge (PMBOK® Guide)* (7th ed.). Newtown Square, PA: Project Management Institute.
7. Program Studi S-1 Teknologi Informasi Fasilkom-TI USU. (2024). *Panduan Capstone Project Mata Kuliah Manajemen Proyek Teknologi Informasi*. Medan: Universitas Sumatera Utara.
8. Sommerville, I. (2016). *Software Engineering* (10th ed.). Harlow: Pearson Education.
9. Supabase Inc. (2025). *Supabase Documentation: Postgres Database, Auth, Realtime, Storage, and Edge Functions*. Diakses dari https://supabase.com/docs

---

# LAMPIRAN

### Lampiran 1. Template *Log Book* Kegiatan Tim (Minggu 1 s.d. Minggu 14)

*(Isi tanggal aktual, nama anggota yang hadir, dan tanda tangan/paraf dosen pembimbing saat asistensi)*

| Minggu | Tanggal | Kegiatan yang Dilakukan | Anggota Terlibat | Hasil / Bukti Progres | Kendala & Solusi |
| :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | `[tgl]` | Kontrak kuliah & pembentukan tim | Semua | Struktur tim & peran disepakati | - |
| 2 | `[tgl]` | Diskusi topik & identifikasi masalah barter | Semua | Rumusan masalah & judul *TradeMatch* | - |
| 3 | `[tgl]` | Penyusunan proposal & rancangan awal | Semua | Dokumen Proposal *Capstone* | - |
| 4 | `[tgl]` | Desain UI/UX & skema ERD PostgreSQL | `[Nama]` | *Wireframe* & `001_initial_schema.sql` | - |
| 5 | `[tgl]` | Setup Flutter, Supabase Auth & Storage | `[Nama]` | Login/Register berjalan di emulator | - |
| 6 | `[tgl]` | Implementasi *Library* & Tambah Barang | `[Nama]` | CRUD barang + upload foto berjalan | - |
| 7 | `[tgl]` | Implementasi *Explore* (*Swipe*) & `process-swipe` | `[Nama]` | Kartu *swipe* & *mutual match* berjalan | - |
| 8 | `[tgl]` | Implementasi *Chat Real-Time* & Notifikasi | `[Nama]` | Pesan WebSocket & badge unread aktif | - |
| 9 | `[tgl]` | Implementasi *Meet-Up* & Peta OpenStreetMap | `[Nama]` | Usul & setujui titik temu berjalan | - |
| 10 | `[tgl]` | Implementasi *Live Tracking*, Konfirmasi & Review | `[Nama]` | `006_meetup_live_tracking.sql` & ulasan | - |
| 11 | `[tgl]` | Uji emulator, perbaikan UI IDR, Filter, Spek & Bahasa | Semua | `flutter test` 5/5 lulus, UI rapi | Emulator *background* → jalankan interaktif |
| 12 | `[tgl]` | Penyusunan Laporan Akhir & Buku Manual | Semua | Dokumen Laporan Akhir lengkap | - |
| 13 | `[tgl]` | Pembuatan Poster A0, PPT & Video Demo | Semua | Poster A0, PPT, dan Video 1–5 menit | - |
| 14 | `[tgl]` | Presentasi Produk & Pameran Kampus | Semua | Produk dipresentasikan & dievaluasi | - |

### Lampiran 2. Struktur *Source Code* Produk

- **Tautan Repositori GitHub**: `[Masukkan URL GitHub Repositori Tim Anda di sini]`
- **Struktur Direktori Utama**:
  - `Flutter/lib/main.dart` — Titik masuk aplikasi, *Splash Screen*, dan navigasi utama (`MainPage`).
  - `Flutter/lib/auth/` — Halaman *Welcome*, Login, Registrasi, dan Lupa Kata Sandi.
  - `Flutter/lib/screens/` — Halaman Jelajah (`explore_screen.dart`), Cari & Filter (`search_filter_page.dart`), Detail Spek (`item_detail_page.dart`), Barang Saya (`library_screen.dart`), Tambah/Edit Barang (`add_item_page.dart`), Pelacakan Janji Temu (`meetup_tracking_page.dart`), Riwayat Barter, Notifikasi, dan Ulasan.
  - `Flutter/lib/chat/` — Daftar Obrolan, Detail Obrolan *Real-Time*, Pemilih Lokasi Peta, dan Lembar Penjadwalan Janji Temu.
  - `Flutter/lib/profile/` — Halaman Profil, Edit Profil, dan Pengaturan.
  - `Flutter/lib/services/` — `supabase_service.dart`, `meetup_service.dart`, `notification_service.dart`, `storage_service.dart`, `permission_service.dart`.
  - `Flutter/lib/models/` — Model domain (`BarterItem`, `Item`, `Meetup`, `ChatMessage`, `User`, `Category`, `Review`, `Notification`).
  - `Flutter/test/` — Pengujian otomatis (`meetup_test.dart`, `widget_test.dart`).
  - `supabase/migrations/` — 6 berkas migrasi skema basis data PostgreSQL (`001`–`006`).
  - `supabase/functions/` — 6 *Edge Functions* Deno/TypeScript (`get-explore-feed`, `process-swipe`, `suggest-location`, `accept-location`, `confirm-trade`, `create-review`).

### Lampiran 3. Buku Manual Penggunaan Aplikasi *TradeMatch*

1. **Instalasi & Menjalankan Aplikasi**: Pasang berkas APK *TradeMatch* pada perangkat Android (minimal Android 8.0) atau jalankan melalui Android Emulator.
2. **Registrasi & Masuk Akun**: Buka aplikasi, pada halaman *Welcome* pilih **Daftar** untuk membuat akun baru dengan email dan kata sandi, atau **Masuk** jika sudah memiliki akun.
3. **Menambahkan Barang Barter**: Ketuk tombol **`+`** di bagian tengah bawah layar. Unggah 1–5 foto barang, isi nama barang, kategori, kondisi barang, perkiraan nilai dalam Rupiah (Rp), barang yang diinginkan, dan deteksi lokasi Anda, lalu simpan. Barang akan muncul pada tab **Barangku**.
4. **Menjelajah & Mencari Barang**: Buka tab **Jelajah**. Pilih barang milik Anda yang ingin ditawarkan pada menu *dropdown* di atas kartu.
   - Ketuk tombol **Spek** atau ketuk kartu barang untuk melihat detail foto, deskripsi, nilai estimasi, lokasi, dan rating pemilik.
   - Ketuk ikon **Filter** di pojok kanan atas untuk menyaring barang berdasarkan kata kunci, kategori, rentang harga (Rp), atau kondisi.
   - **Geser Kanan** (atau tekan tombol hati) jika tertarik barter; **Geser Kiri** (atau tekan tombol silang) untuk melewati.
5. **Match & Obrolan *Real-Time***: Jika pemilik barang lawan juga menyukai barang Anda, akan muncul notifikasi **Match!**. Masuk ke tab **Obrolan** untuk berdiskusi dan menyepakati barter.
6. **Penjadwalan Janji Temu (*Meet-Up*) & *Live Tracking***: Di dalam ruang obrolan, gunakan fitur penjadwalan janji temu untuk mengusulkan waktu dan titik lokasi di peta OpenStreetMap. Setelah kedua pihak menyetujui (`location_agreed`), gunakan fitur **Pelacakan Langsung** pada hari-H pertemuan.
7. **Konfirmasi Barter Selesai & Ulasan**: Setelah barang berhasil ditukar secara langsung, kedua pihak menekan tombol **Konfirmasi Barter Selesai**, lalu memberikan rating bintang dan ulasan kepada rekan barter.

### Lampiran 4. Gambar Rancangan (*Wireframe*, ERD, & *Screenshot*)
`[Sisipkan gambar ERD, Wireframe/Figma, dan Screenshot aplikasi TradeMatch dari emulator di sini]`

### Lampiran 5. *Softcopy* Poster Produk (A0) dan Tautan Video Promosi
- **Gambar Poster A0**: `[Sisipkan versi gambar/PDF Poster A0 di sini]`
- **Tautan Video Promosi (YouTube / Google Drive, durasi 1–5 menit)**: `[Masukkan URL Video di sini]`
