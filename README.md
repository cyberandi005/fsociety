# 🔓 FSOCIETY - Advanced Penetration Testing Toolkit

![License](https://img.shields.io/badge/license-Apache%202.0-blue)
![Platform](https://img.shields.io/badge/platform-Linux%2FTermux-green)
![Version](https://img.shields.io/badge/version-4.0-brightgreen)

**Perangkat pengujian penetrasi tingkat lanjut untuk profesional keamanan resmi**

FSOCIETY adalah suite komprehensif yang dirancang untuk profesional keamanan siber yang berwenang. Menggabungkan lebih dari 150+ tools terintegrasi untuk reconnaissance, vulnerability scanning, dan exploitation.

---

## ⚠️ DISCLAIMER PENTING

```
⚠️ FOR AUTHORIZED USE ONLY ⚠️

Toolkit ini hanya dapat digunakan untuk:
✓ Pengujian keamanan pada sistem yang Anda miliki
✓ Penetration testing dengan izin tertulis dari pemilik sistem
✓ Tujuan pendidikan dan penelitian keamanan
✗ Aktivitas ilegal atau tidak sah
✗ Hacking tanpa otorisasi

Penggunaan toolkit ini tanpa otorisasi adalah ILEGAL dan dapat mengakibatkan 
konsekuensi hukum serius. Pengguna sepenuhnya bertanggung jawab atas tindakan mereka.

Pembuat tool tidak bertanggung jawab atas penggunaan yang tidak sah.
```

---

## 🚀 Fitur Utama

### 📍 Information Gathering
- **DNS Enumeration** - Enumerasi lengkap DNS records
- **Subdomain Discovery** - Penemuan subdomain otomatis dari crt.sh & brute force
- **Port Scanning** - Scanning port dengan Nmap
- **Directory Brute Force** - Penemuan direktori tersembunyi
- **Email Extraction** - Ekstraksi email dari website
- **Metadata Extraction** - Ekstraksi metadata file
- **CMS Detection** - Deteksi jenis CMS
- **WHOIS & DNS Lookup** - Informasi WHOIS lengkap
- **SSL/TLS Scanner** - Analisis sertifikat SSL
- **Technology Stack Detection** - Deteksi teknologi website
- **Wayback Machine** - Ekstraksi URL dari archive.org
- **Google Dork Generator** - Generator Google Dork queries

### 🔍 Vulnerability Scanner
- **SQL Injection Detection** - Deteksi kerentanan SQLi
- **XSS Scanner** - Scanning Cross-Site Scripting
- **LFI/RFI Scanner** - Local & Remote File Inclusion
- **Command Injection** - Deteksi command injection
- **SSRF Scanner** - Server-Side Request Forgery detection
- **Open Redirect** - Scanning open redirect vulnerabilities
- **CORS Misconfiguration** - CORS security check
- **Security Headers Analysis** - Analisis security headers
- **CVE Checker** - Pencarian CVE dengan searchsploit
- **Auto Vulnerability Scanner** - Scanning otomatis kerentanan

### ⚡ Exploitation Framework
- **Metasploit Integration** - Integrasi dengan Metasploit
- **Payload Generation** - Generator payload dengan msfvenom
- **Reverse Shell** - Generator reverse shell
- **Bind Shell** - Generator bind shell
- **Web Shell** - Generator web shell
- **Exploit Suggester** - Automatic exploit recommendation

---

## 📋 Requirement

### Dependensi
```bash
# Tools yang diperlukan:
- bash (≥4.0)
- curl
- dig (dnsutils)
- nmap
- whois
- openssl
- python3 (≥3.6)
- msfconsole (optional untuk exploitation)
- searchsploit (optional untuk CVE checking)
- exiftool (optional untuk metadata extraction)
```

### Instalasi Dependensi

**Debian/Ubuntu:**
```bash
sudo apt-get update
sudo apt-get install -y curl dnsutils nmap whois openssl python3 python3-pip
sudo pip3 install requests beautifulsoup4
```

**Termux (Android):**
```bash
pkg update
pkg install -y curl dnsutils nmap whois openssl python3 python3-pip
pip3 install requests beautifulsoup4
```

**Kali Linux:**
```bash
sudo apt-get install -y fsociety  # jika tersedia di repos
# Atau:
sudo apt-get update && sudo apt-get install -y curl nmap whois openssl python3
```

---

## 💾 Instalasi

### Metode 1: Clone Repository
```bash
git clone https://github.com/cyberandi005/fsociety.git
cd fsociety
chmod +x fsociety.sh
./fsociety.sh
```

### Metode 2: Direct Download
```bash
curl -O https://raw.githubusercontent.com/cyberandi005/fsociety/main/fsociety.sh
chmod +x fsociety.sh
./fsociety.sh
```

### Metode 3: Instalasi Global (Linux/Termux)
```bash
sudo cp fsociety.sh /usr/local/bin/fsociety
sudo chmod +x /usr/local/bin/fsociety
# Sekarang bisa dijalankan dari mana saja dengan: fsociety
```

---

## 📖 Penggunaan

### Menjalankan Tool
```bash
./fsociety.sh
# atau (jika sudah diinstal global)
fsociety
```

### Menu Utama
```
┌──────────────────────────────────────────────┐
│ FSOCIETY PROFESSIONAL v4.0                   │
│ ADVANCED PENTEST SUITE                       │
│ FOR AUTHORIZED USE ONLY                      │
└──────────────────────────────────────────────┘

[1] Information Gathering
[2] Vulnerability Scanner
[3] Exploitation Framework
[4] Exit
```

### Contoh Penggunaan

#### 1. DNS Enumeration
```bash
# Pilih [1] Information Gathering
# Pilih [1] DNS Enumeration Lengkap
# Input domain: example.com
```

#### 2. Port Scanning
```bash
# Pilih [1] Information Gathering
# Pilih [3] Port Scanner (Nmap)
# Input: example.com
# Port range: 1-10000
```

#### 3. SQL Injection Detection
```bash
# Pilih [2] Vulnerability Scanner
# Pilih [1] SQL Injection Scanner
# Input: http://example.com/page.php?id=
```

#### 4. Subdomain Discovery
```bash
# Pilih [1] Information Gathering
# Pilih [2] Subdomain Discovery
# Input: example.com
```

---

## 📁 Struktur Direktori

```
fsociety/
├── fsociety.sh              # Main script
├── README.md                # Dokumentasi
├── LICENSE                  # Apache 2.0 License
├── .gitignore               # Git ignore rules
├── modules/
│   ├── info_gathering.sh    # Information gathering tools
│   ├── scanner.sh           # Vulnerability scanner
│   ├── exploitation.sh      # Exploitation tools
│   └── utils.sh             # Utility functions
├── wordlists/               # Default wordlists
├── payloads/                # Payload templates
├── phishing/                # Phishing templates
└── docs/                    # Documentation
    ├── USAGE.md
    ├── INSTALLATION.md
    └── EXAMPLES.md
```

---

## 🔧 Konfigurasi

### Environment Variables
```bash
# Customize paths
export BASE_DIR="/custom/path/fsociety"
export WORDLIST_DIR="/path/to/wordlists"
export PAYLOAD_DIR="/path/to/payloads"

# Jalankan script
./fsociety.sh
```

### Custom Wordlist
```bash
# Tempatkan wordlist di: ~/fsociety/wordlists/
# Tool akan otomatis mendeteksi dan menggunakan
```

---

## 🐛 Troubleshooting

### Error: Command not found
```bash
# Solusi: Install missing dependencies
sudo apt-get install curl dnsutils nmap whois openssl python3
```

### Permission Denied
```bash
# Solusi: Berikan permission executable
chmod +x fsociety.sh
```

### Port Scanning Lambat
```bash
# Solusi: Gunakan aggressive timing
# Pilih port range lebih kecil: 1-1000
# Atau edit script dan ubah timing template: -T4 menjadi -T5
```

### Metasploit Tidak Terdeteksi
```bash
# Solusi: Install Metasploit Framework
# https://docs.metasploit.com/docs/using-metasploit/basics/installation.html
```

---

## 📚 Dokumentasi Lengkap

- [Panduan Instalasi Lengkap](docs/INSTALLATION.md)
- [Petunjuk Penggunaan Detail](docs/USAGE.md)
- [Contoh Penggunaan Real-World](docs/EXAMPLES.md)
- [Troubleshooting Guide](docs/TROUBLESHOOTING.md)

---

## 🤝 Kontribusi

Kami menerima kontribusi! Silakan:

1. Fork repository ini
2. Buat branch feature (`git checkout -b feature/AmazingFeature`)
3. Commit perubahan (`git commit -m 'Add some AmazingFeature'`)
4. Push ke branch (`git push origin feature/AmazingFeature`)
5. Buat Pull Request

---

## 📝 License

Proyek ini dilisensikan di bawah **Apache License 2.0** - lihat file [LICENSE](LICENSE) untuk detail lengkap.

```
Copyright 2024 FSOCIETY Contributors

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
```

---

## ⚖️ Legal Notice

Pengguna yang menggunakan toolkit ini menerima tanggung jawab penuh atas tindakan mereka. Toolkit ini disediakan untuk tujuan pendidikan dan pengujian keamanan yang sah dengan otorisasi.

**Penggunaan untuk aktivitas ilegal adalah tanggung jawab pengguna sepenuhnya.**

---

## 📞 Kontak & Support

- **GitHub Issues**: [Report Issues](https://github.com/cyberandi005/fsociety/issues)
- **Discussion**: [GitHub Discussions](https://github.com/cyberandi005/fsociety/discussions)
- **Security Issues**: Silakan laporkan ke maintainers secara private

---

## 🎯 Roadmap

- [ ] Tambah module untuk Active Directory pentesting
- [ ] Integrasi dengan Burp Suite
- [ ] Web UI interface
- [ ] Parallel scanning capabilities
- [ ] Database untuk menyimpan hasil scan
- [ ] Integrasi dengan more tools (SQLmap, Nikto, etc)
- [ ] Report generation (HTML, PDF)
- [ ] API mode untuk automation

---

## 📊 Stats

- **150+** Tools Terintegrasi
- **25+** Vulnerability Checks
- **15+** Information Gathering Modules
- **10+** Exploitation Frameworks

---

## 🙏 Terima Kasih

Terima kasih kepada semua kontributor dan komunitas keamanan siber yang telah mendukung proyek ini!

---

**Made with ❤️ for Authorized Security Professionals**

⚠️ **Use Responsibly. Use Legally. Use Ethically.** ⚠️