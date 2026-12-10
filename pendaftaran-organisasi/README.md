# Website Pendaftaran Anggota Organisasi Mahasiswa (HIMA Informatika)

## Tujuan
Menggantikan pendaftaran manual dengan formulir online yang tervalidasi, sehingga data calon anggota lebih rapi dan mudah dikelola panitia.

## Fitur
- Halaman utama: profil, tujuan, dan informasi kegiatan organisasi.
- Formulir pendaftaran: nama lengkap, NIM, email, program studi, alasan bergabung.
- Validasi input: semua kolom wajib diisi, NIM hanya angka (8-15 digit), format email diperiksa, alasan minimal 10 karakter, NIM ganda ditolak.
- Interaktivitas JavaScript: validasi real-time (blur/input), penghitung karakter, tombol Daftar/Reset, notifikasi berhasil/gagal, menu mobile, daftar pendaftar terbaru.
- Desain responsif: komputer, tablet, dan smartphone (CSS media query).

## Teknologi
HTML5, CSS3 (Grid, Flexbox, media query), JavaScript (vanilla, tanpa library). Data disimpan di `localStorage` browser sebagai simulasi.

## Struktur Proyek
```
pendaftaran-organisasi/
├── index.html
├── css/style.css
├── js/script.js
├── tests/validator.test.js
└── README.md
```

## Cara Menjalankan
1. Clone repository atau unduh ZIP, lalu ekstrak.
2. Buka `index.html` di browser (klik dua kali).
3. (Opsional) Jalankan uji validasi: `node tests/validator.test.js`

## Deployment ke GitHub Pages
1. Buat repository baru di GitHub, misalnya `pendaftaran-organisasi`.
2. Unggah semua file proyek (`git add . && git commit -m "Initial commit" && git push`).
3. Buka **Settings > Pages**, pada *Source* pilih branch `main` dan folder `/ (root)`, lalu **Save**.
4. Tunggu 1-2 menit; situs tersedia di `https://<username>.github.io/pendaftaran-organisasi/`.

## Catatan
Data tersimpan hanya di browser pengguna. Untuk penggunaan nyata, hubungkan formulir ke backend atau layanan seperti Google Forms/Formspree.
