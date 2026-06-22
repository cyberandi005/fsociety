# 📖 Panduan Penggunaan FSOCIETY

## Memulai

### Cara Menjalankan

```bash
# Method 1: Direct run
cd fsociety
./fsociety.sh

# Method 2: Global command (jika sudah installed)
fsociety

# Method 3: Direct path
/full/path/to/fsociety.sh
```

---

## Menu Utama

Setelah run, Anda akan melihat:

```
╔════════════════════════════════════════════╗
║ FSOCIETY PROFESSIONAL v4.0                 ║
║ ADVANCED PENTEST SUITE                     ║
║ FOR AUTHORIZED USE ONLY                    ║
╚════════════════════════════════════════════╝

[1] Information Gathering
[2] Vulnerability Scanner
[3] Exploitation Framework
[0] Exit
```

---

## Module 1: Information Gathering

Module ini untuk reconnaissance dan data collection.

### 1.1 DNS Enumeration Lengkap

**Fungsi**: Mengumpulkan semua DNS records dari domain target

**Menu**:
```
[1] DNS Enumeration Lengkap
```

**Input**:
```
[?] Domain: example.com
```

**Output**:
- A Records (IPv4)
- MX Records (Mail servers)
- NS Records (Nameservers)  
- TXT Records (Various info)
- Zone Transfer attempts

**Contoh**:
```bash
A Records:
93.184.216.34

MX Records:
10 mail.example.com.

NS Records:
 ns1.example.com.
 ns2.example.com.

TXT Records:
v=spf1 include:_spf.example.com ~all

Zone Transfer:
[-] Ditolak oleh ns1.example.com.
```

---

### 1.2 Subdomain Discovery

**Fungsi**: Menemukan subdomain dari target domain

**Method**:
- crt.sh certificate database
- Brute force dari wordlist

**Input**:
```
[?] Domain: example.com
```

**Output**:
```
[+] www.example.com -> 93.184.216.34
[+] mail.example.com -> 93.184.216.35
[+] api.example.com -> 93.184.216.36
[+] admin.example.com -> 93.184.216.37
```

---

### 1.3 Port Scanning (Nmap)

**Fungsi**: Scanning port yang terbuka

**Input**:
```
[?] IP/Domain: example.com
[?] Port range [1-65535]: 1-10000
```

**Output** (saved to `output/nmap-example.com.txt`):
```
22/tcp   open  ssh
80/tcp   open  http
443/tcp  open  https
3306/tcp open  mysql
```

**Tips**:
- Range kecil (1-1000) untuk scanning cepat
- Range medium (1-10000) untuk accuracy
- Range full (1-65535) untuk comprehensive scan

---

### 1.4 Directory Brute Force

**Fungsi**: Menemukan direktori tersembunyi di web server

**Input**:
```
[?] URL (http://site.com): http://example.com
```

**Output**:
```
[200] http://example.com/admin
[301] http://example.com/api
[200] http://example.com/wp-admin
[403] http://example.com/config
```

**Status Codes**:
- 200 = Found
- 301/302 = Redirect
- 403 = Forbidden
- 404 = Not found (skip)

---

### 1.5 Email Extractor

**Fungsi**: Extract email addresses dari website

**Input**:
```
[?] URL: http://example.com
```

**Output**:
```
contact@example.com
support@example.com
info@example.com
```

---

### 1.6 Metadata Extractor

**Fungsi**: Extract metadata dari file (PDF, DOC, JPG, etc)

**Input**:
```
[?] File path: /path/to/document.pdf
```

**Output**:
```
Title: Company Report 2024
Author: John Doe
Created: 2024-01-15
Software: Microsoft Word 16.0
GPS: 40.7128, -74.0060
```

---

### 1.7 CMS Detection

**Fungsi**: Deteksi jenis CMS yang digunakan

**Input**:
```
[?] URL: http://example.com
```

**Output**:
```
[CMS] WordPress 6.2.1
[CMS] WooCommerce 7.8
[Plugin] Yoast SEO 19.1
```

---

### 1.8 WHOIS & DNS Lookup

**Fungsi**: WHOIS information dan DNS records

**Input**:
```
[?] Domain/IP: example.com
```

**Output**:
```
WHOIS:
Registrant: Example Inc.
Registrant Country: US
Creation Date: 1995-08-14
Expiry Date: 2025-08-13

DNS Records:
A: 93.184.216.34
MX: mail.example.com
NS: ns1.example.com
TXT: v=spf1 include:_spf.example.com
```

---

### 1.9 SSL/TLS Scanner

**Fungsi**: Analisis certificate SSL dan cipher strength

**Input**:
```
[?] Domain: example.com
```

**Output**:
```
Subject: CN=example.com
Issuer: DigiCert Inc
Not Before: Jan 15, 2024
Not After: Jan 14, 2025
DNS: example.com, www.example.com

SSL Cipher Strength: Strong
TLS Version: 1.2, 1.3
```

---

### 1.10 Technology Stack Detection

**Fungsi**: Detect server & web framework

**Input**:
```
[?] URL: http://example.com
```

**Output**:
```
Server: Apache/2.4.41
X-Powered-By: PHP/7.4.3
X-AspNet-Version: 4.0.30319
Set-Cookie: JSESSIONID=...
```

---

### 1.11 Wayback Machine

**Fungsi**: Extract URLs dari archive.org

**Input**:
```
[?] Domain: example.com
```

**Output**:
```
http://example.com/admin.php
http://example.com/backup.sql
http://example.com/config.php
http://example.com/old-api/
```

---

### 1.12 Google Dork Generator

**Fungsi**: Generate Google Dork queries untuk advanced search

**Input**:
```
[?] Site target: example.com
```

**Output**:
```
Login Pages:
  site:example.com inurl:login
  site:example.com intitle:"login" "username"

Config Files:
  site:example.com ext:env "DB_PASSWORD"
  site:example.com ext:yml "password"

Database Files:
  site:example.com ext:sql
  site:example.com ext:db
```

---

## Module 2: Vulnerability Scanner

Module untuk mencari kerentanan aplikasi web.

### 2.1 SQL Injection Scanner

**Fungsi**: Detect SQL Injection vulnerabilities

**Input**:
```
[?] URL (dengan parameter): http://example.com/page.php?id=
```

**Output**:
```
[VULN] SQLi: '
[VULN] SQLi: ' OR '1'='1
[VULN] SQLi: ' OR 1=1--
```

**Tips**: URL harus include query parameter (`?id=`, `?search=`, etc)

---

### 2.2 XSS Scanner

**Fungsi**: Detect Cross-Site Scripting

**Input**:
```
[?] URL (dengan parameter): http://example.com/search.php?q=
```

**Output**:
```
[VULN] XSS: <script>alert(1)</script>
[VULN] XSS: <img src=x onerror=alert(1)>
[VULN] XSS: <svg onload=alert(1)>
```

---

### 2.3 LFI/RFI Scanner

**Fungsi**: Detect Local/Remote File Inclusion

**Input**:
```
[?] URL (dengan parameter file): http://example.com/page.php?file=
```

**Output**:
```
[VULN] LFI: ../../../../etc/passwd
[VULN] LFI: php://filter/convert.base64-encode/resource=index
```

---

### 2.4 Command Injection

**Fungsi**: Detect Command Injection

**Input**:
```
[?] URL (dengan parameter): http://example.com/ping.php?host=
```

**Output**:
```
[VULN] Command Inj: ;ls
[VULN] Command Inj: |whoami
[VULN] Command Inj: `id`
```

---

### 2.5 SSRF Scanner

**Fungsi**: Detect Server-Side Request Forgery

**Input**:
```
[?] URL (dengan parameter url): http://example.com/proxy.php?url=
```

**Output**:
```
[VULN] SSRF: http://127.0.0.1:22 (HTTP 220)
[VULN] SSRF: http://127.0.0.1:6379 (HTTP 200)
```

---

### 2.6 Open Redirect Scanner

**Fungsi**: Detect Open Redirect vulnerabilities

**Input**:
```
[?] URL (dengan parameter redirect): http://example.com/redirect.php?url=
```

**Output**:
```
[VULN] Open Redirect: next=//evil.com -> evil.com
[VULN] Open Redirect: redirect=https://evil.com -> evil.com
```

---

### 2.7 CORS Misconfiguration

**Fungsi**: Check CORS security

**Input**:
```
[?] URL: http://example.com
```

**Output**:
```
[VULN] CORS: Access-Control-Allow-Origin: * (Origin: https://evil.com)
[VULN] CORS: Access-Control-Allow-Credentials: true
```

---

### 2.8 Security Headers Check

**Fungsi**: Verify security headers

**Input**:
```
[?] URL: http://example.com
```

**Output**:
```
[OK] Strict-Transport-Security
[WARN] X-Frame-Options TIDAK ADA
[WARN] X-Content-Type-Options TIDAK ADA
[OK] Content-Security-Policy
```

---

### 2.9 CVE Checker

**Fungsi**: Search CVE vulnerabilities

**Input**:
```
[?] Service/versi: Apache 2.4.41
```

**Output**:
```
CVE-2021-41773 - Path Traversal
CVE-2021-42013 - Path Traversal
CVE-2020-35476 - Race Condition
```

---

### 2.10 Auto Vulnerability Scanner

**Fungsi**: Automated comprehensive scan

**Input**:
```
[?] URL: http://example.com
```

**Output**:
```
[*] Server: Apache/2.4.41 (Ubuntu)
[*] SQLi: 5 potential vulnerabilities
[*] XSS: 3 potential vulnerabilities
[*] LFI: 2 potential vulnerabilities
[*] OPEN Ports: 22, 80, 443, 3306
[WARN] Missing: X-Frame-Options
[WARN] Missing: X-XSS-Protection
```

---

## Output & Logging

### Log Files

Semua aktivitas di-log ke:
```
~/fsociety/logs/fsociety-YYYYMMDD-HHMMSS.log
```

### Scan Results

Hasil scanning disimpan di:
```
~/fsociety/output/
├── nmap-example.com.txt
├── scan-results-TIMESTAMP.txt
└── vulnerabilities-TIMESTAMP.txt
```

---

## Tips & Tricks

### 1. Save Output to File
```bash
./fsociety.sh | tee scan_$(date +%s).log
```

### 2. Parallel Scanning
Jalankan multiple instances di different terminals:
```bash
# Terminal 1
./fsociety.sh  # Scan domain A

# Terminal 2
./fsociety.sh  # Scan domain B
```

### 3. Customized Wordlist
```bash
echo "admin
login
config" > ~/fsociety/wordlists/custom.txt
```

### 4. Quick Scan Script
```bash
#!/bin/bash
# quick-scan.sh
domain=$1
echo "Scanning: $domain"
# Edit fsociety.sh untuk auto-run options
```

---

## Safety Guidelines

⚠️ **PENTING:**

1. **Hanya test authorized targets**
2. **Dapatkan written permission**
3. **Jangan scan production tanpa izin**
4. **Catat semua aktivitas (logging)**
5. **Respect rate limiting**
6. **Gunakan VPN jika perlu**

---

## Next Steps

- Read [EXAMPLES.md](EXAMPLES.md) untuk real-world usage
- Check [TROUBLESHOOTING.md](TROUBLESHOOTING.md) jika ada issues
- Report bugs di GitHub Issues

---

**Happy Pentesting! 🛡️**