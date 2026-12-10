// Uji logika validasi. Jalankan: node tests/validator.test.js
const { Validator } = require("../js/script.js");

const cases = [
  ["nama kosong ditolak",        Validator.nama(""),                       true],
  ["nama valid diterima",        Validator.nama("Budi Santoso"),           false],
  ["nama berisi angka ditolak",  Validator.nama("Budi123"),                true],
  ["NIM kosong ditolak",         Validator.nim(""),                        true],
  ["NIM huruf ditolak",          Validator.nim("abc12345"),                true],
  ["NIM terlalu pendek ditolak", Validator.nim("1234"),                    true],
  ["NIM valid diterima",         Validator.nim("2024123456"),              false],
  ["email kosong ditolak",       Validator.email(""),                      true],
  ["email tanpa @ ditolak",      Validator.email("budimail.com"),          true],
  ["email tanpa domain ditolak", Validator.email("budi@mail"),             true],
  ["email valid diterima",       Validator.email("budi@mail.com"),         false],
  ["prodi kosong ditolak",       Validator.prodi(""),                      true],
  ["prodi valid diterima",       Validator.prodi("Informatika"),           false],
  ["alasan kosong ditolak",      Validator.alasan(""),                     true],
  ["alasan pendek ditolak",      Validator.alasan("ingin"),                true],
  ["alasan valid diterima",      Validator.alasan("Ingin belajar dan berkolaborasi"), false],
];

let pass = 0;
for (const [name, msg, expectError] of cases) {
  const ok = !!msg === expectError;
  if (ok) pass++;
  console.log((ok ? "LULUS  " : "GAGAL  ") + name + (msg ? "  -> " + msg : ""));
}
console.log(`\n${pass}/${cases.length} tes lulus`);
process.exit(pass === cases.length ? 0 : 1);
