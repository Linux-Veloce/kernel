<div align="center">
  <!-- Tutaj w przyszłości podmienisz link na swoje wgrane logo, np. ./logo.png -->
  <img src="https://github.com" alt="Veloce Linux Logo" width="140"/>
  
  # Veloce Linux
  **Szybka, lekka i nowoczesna dystrybucja oparta na Arch Linux.**

  ![Arch Linux](https://shields.io)
  ![Kernel](https://shields.io)
  ![Status](https://shields.io)
</div>

---

## ⚡ O projekcie

**Veloce Linux** (z wł. *veloce* – szybki) to system operacyjny zaprojektowany z myślą o maksymalnej responsywności, prostocie i wydajności na nowoczesnym sprzęcie.

### Główne cechy:
* 🚀 **Autorski kernel `linux-veloce`:** Zoptymalizowany pod niskie opóźnienia (1000 Hz, pełne wywłaszczanie `PREEMPT`) i nowoczesne procesory.
* 🛡️ **Prywatność i szybkość na start:** Domyślna przeglądarka **Brave** z wbudowaną blokadą reklam i trackerów.
* 🪶 **Zero zbędnego obciążenia:** Czysta baza Arch Linuksa bez niepotrzebnych usług działających w tle.
* 🔄 **Rolling Release:** Zawsze najnowsze pakiety i sterowniki prosto z repozytoriów Arch.

---

## 🛠️ Struktura projektu

* `kernel/` – przepis (`PKGBUILD`) oraz skrypty budujące zoptymalizowane jądro `linux-veloce`.
* `iso/` – konfiguracja `archiso` do generowania gotowego obrazu instalacyjnego `.iso` *(wkrótce)*.

---

## 📦 Jak zbudować kernel `linux-veloce`?

Na systemie bazującym na Arch Linux uruchom:

```bash
git clone https://github.com/Linux-Veloce/
cd kernel
./build-veloce.sh
```

---

<div align="center">
  <sub>Tworzone z pasją dla szybkości • Veloce Linux Project</sub>
</div>

