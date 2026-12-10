const Validator = {
  nama(v) {
    v = v.trim();
    if (!v) return "Nama lengkap wajib diisi.";
    if (v.length < 3) return "Nama minimal 3 karakter.";
    if (!/^[A-Za-zÀ-ɏ.'\- ]+$/.test(v)) return "Nama hanya boleh berisi huruf.";
    return "";
  },

  nim(v) {
    v = v.trim();
    if (!v) return "NIM wajib diisi.";
    if (!/^\d+$/.test(v)) return "NIM hanya boleh berisi angka.";
    if (v.length < 8 || v.length > 15) return "NIM harus 8-15 digit.";
    return "";
  },

  email(v) {
    v = v.trim();
    if (!v) return "Email wajib diisi.";
    if (!/^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(v)) {
      return "Format email tidak valid (contoh: nama@mail.com).";
    }
    return "";
  },

  prodi(v) {
    return v ? "" : "Program studi wajib dipilih.";
  },

  alasan(v) {
    v = v.trim();
    if (!v) return "Alasan bergabung wajib diisi.";
    if (v.length < 10) return "Alasan minimal 10 karakter.";
    if (v.length > 300) return "Alasan maksimal 300 karakter.";
    return "";
  }
};

if (typeof module !== "undefined") {
  module.exports = { Validator };
}

// ---------- Bagian DOM (hanya berjalan di browser) ----------
if (typeof document !== "undefined") {
  document.addEventListener("DOMContentLoaded", () => {
    const STORAGE_KEY = "hima_pendaftar";
    const MAX_ALASAN = 300;
    const fields = ["nama", "nim", "email", "prodi", "alasan"];

    const form = document.getElementById("formDaftar");
    const notif = document.getElementById("notif");
    const btnDaftar = document.getElementById("btnDaftar");
    const counter = document.getElementById("counter");
    const alasan = document.getElementById("alasan");
    const nimInput = document.getElementById("nim");
    const menuToggle = document.getElementById("menuToggle");
    const mainNav = document.getElementById("mainNav");

    // 1. Menu mobile & tutup otomatis saat klik di luar menu
    if (menuToggle && mainNav) {
      menuToggle.addEventListener("click", () => {
        const open = mainNav.classList.toggle("open");
        menuToggle.setAttribute("aria-expanded", String(open));
      });

      mainNav.addEventListener("click", (e) => {
        if (e.target.tagName === "A") {
          mainNav.classList.remove("open");
          menuToggle.setAttribute("aria-expanded", "false");
        }
      });

      document.addEventListener("click", (e) => {
        if (!mainNav.contains(e.target) && !menuToggle.contains(e.target)) {
          mainNav.classList.remove("open");
          menuToggle.setAttribute("aria-expanded", "false");
        }
      });
    }

    // 2. Sorotan tautan navigasi aktif saat scroll
    const navLinks = document.querySelectorAll('.main-nav a[href^="#"]');
    const sections = Array.from(navLinks)
      .map((link) => document.querySelector(link.getAttribute("href")))
      .filter(Boolean);

    function updateActiveNav() {
      const scrollPos = window.scrollY + 120;
      let currentId = "";

      sections.forEach((sec) => {
        if (sec.offsetTop <= scrollPos) {
          currentId = sec.id;
        }
      });

      navLinks.forEach((link) => {
        const isActive = link.getAttribute("href") === `#${currentId}`;
        link.style.background = isActive ? "rgba(255, 255, 255, 0.16)" : "";
        link.style.color = isActive ? "#ffffff" : "";
      });
    }

    if (sections.length > 0) {
      window.addEventListener("scroll", updateActiveNav, { passive: true });
      updateActiveNav();
    }

    // 3. Validasi satu field
    function checkField(id) {
      const el = document.getElementById(id);
      const errEl = document.getElementById("err-" + id);
      if (!el || !errEl) return true;

      const msg = Validator[id](el.value);
      errEl.textContent = msg;
      el.classList.toggle("is-invalid", !!msg);
      el.classList.toggle("is-valid", !msg);
      el.setAttribute("aria-invalid", msg ? "true" : "false");

      return !msg;
    }

    // 4. Update tampilan counter karakter
    function updateCounter() {
      if (!alasan || !counter) return;
      const len = alasan.value.length;
      counter.textContent = `${len}/${MAX_ALASAN}`;
      counter.style.color = len >= MAX_ALASAN - 20 ? "var(--danger)" : "";
      counter.style.fontWeight = len >= MAX_ALASAN - 20 ? "600" : "";
    }

    // 5. Bersihkan status validasi & counter form
    function resetFormUI() {
      fields.forEach((id) => {
        const el = document.getElementById(id);
        const errEl = document.getElementById("err-" + id);
        if (el) {
          el.classList.remove("is-valid", "is-invalid");
          el.removeAttribute("aria-invalid");
        }
        if (errEl) errEl.textContent = "";
      });
      updateCounter();
    }

    // Event listener untuk setiap input
    fields.forEach((id) => {
      const el = document.getElementById(id);
      if (!el) return;

      el.addEventListener("blur", () => checkField(id));
      el.addEventListener("input", () => {
        if (el.classList.contains("is-invalid") || el.classList.contains("is-valid")) {
          checkField(id);
        }
      });
      el.addEventListener("change", () => checkField(id));
    });

    // Penghitung karakter & pembatas panjang teks
    if (alasan) {
      alasan.setAttribute("maxlength", String(MAX_ALASAN));
      alasan.addEventListener("input", updateCounter);
    }

    // NIM: hanya angka & maksimal 15 digit
    if (nimInput) {
      nimInput.setAttribute("maxlength", "15");
      nimInput.addEventListener("input", (e) => {
        e.target.value = e.target.value.replace(/\D/g, "");
      });
    }

    // 6. Notifikasi
    function showNotif(text, type) {
      if (!notif) return;
      notif.textContent = text;
      notif.className = "notif " + type;
      notif.hidden = false;
      notif.scrollIntoView({ behavior: "smooth", block: "center" });
    }

    // 7. Penyimpanan localStorage
    function loadData() {
      try {
        return JSON.parse(localStorage.getItem(STORAGE_KEY)) || [];
      } catch (e) {
        return [];
      }
    }

    function saveData(list) {
      try {
        localStorage.setItem(STORAGE_KEY, JSON.stringify(list));
      } catch (e) {
        // Abaikan jika storage penuh atau diblokir
      }
    }

    function renderList() {
      const list = loadData();
      const box = document.getElementById("daftarPeserta");
      const ul = document.getElementById("listPeserta");
      if (!box || !ul) return;

      ul.innerHTML = "";
      box.hidden = list.length === 0;

      list.slice(-5).reverse().forEach((p) => {
        const li = document.createElement("li");
        li.textContent = `${p.nama} — ${p.nim} (${p.prodi})`; // textContent: aman dari XSS
        ul.appendChild(li);
      });
    }

    // 8. Submit form
    if (form) {
      form.addEventListener("submit", (e) => {
        e.preventDefault();

        const results = fields.map(checkField);
        if (results.includes(false)) {
          showNotif("Pendaftaran gagal. Periksa kembali kolom yang bertanda merah.", "fail");
          const firstBad = fields.find((id) =>
            document.getElementById(id)?.classList.contains("is-invalid")
          );
          if (firstBad) document.getElementById(firstBad).focus();
          return;
        }

        const list = loadData();
        const nim = nimInput.value.trim();

        if (list.some((p) => p.nim === nim)) {
          document.getElementById("err-nim").textContent = "NIM ini sudah terdaftar.";
          nimInput.classList.remove("is-valid");
          nimInput.classList.add("is-invalid");
          nimInput.setAttribute("aria-invalid", "true");
          nimInput.focus();
          showNotif("Pendaftaran gagal: NIM sudah terdaftar.", "fail");
          return;
        }

        const data = {
          nama: document.getElementById("nama").value.trim(),
          nim,
          email: document.getElementById("email").value.trim(),
          prodi: document.getElementById("prodi").value,
          alasan: alasan.value.trim(),
          waktu: new Date().toISOString()
        };

        btnDaftar.disabled = true;
        btnDaftar.textContent = "Memproses...";

        setTimeout(() => {
          list.push(data);
          saveData(list);
          form.reset();
          resetFormUI();

          btnDaftar.disabled = false;
          btnDaftar.textContent = "Daftar";

          showNotif(
            `Pendaftaran berhasil! Terima kasih, ${data.nama}. Kami akan menghubungi Anda melalui email.`,
            "success"
          );
          renderList();
        }, 600);
      });

      // 9. Reset form
      form.addEventListener("reset", () => {
        resetFormUI();
        if (notif) notif.hidden = true;
      });
    }

    renderList();
  });
}