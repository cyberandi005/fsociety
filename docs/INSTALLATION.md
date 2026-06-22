# 📥 Panduan Instalasi FSOCIETY

## Prasyarat Sistem

### Linux (Debian/Ubuntu)
- CPU: 2 GHz atau lebih
- RAM: Minimal 512 MB (recommended 2 GB)
- Disk: 500 MB space kosong
- Koneksi internet aktif

### Termux (Android)
- Android 6.0 atau lebih tinggi
- RAM: Minimal 1 GB
- Storage: 300 MB kosong
- Koneksi internet

---

## Instalasi Step-by-Step

### 1. Ubuntu/Debian

#### Update System
```bash
sudo apt-get update
sudo apt-get upgrade -y
```

#### Install Dependencies
```bash
sudo apt-get install -y \
    curl \
    dnsutils \
    nmap \
    whois \
    openssl \
    python3 \
    python3-pip \
    git \
    wget
```

#### Install Python Modules
```bash
pip3 install --upgrade pip
pip3 install requests beautifulsoup4 urllib3
```

#### Clone & Install
```bash
git clone https://github.com/cyberandi005/fsociety.git
cd fsociety
chmod +x fsociety.sh

# Optional: Install globally
sudo cp fsociety.sh /usr/local/bin/fsociety
sudo chmod +x /usr/local/bin/fsociety
```

---

### 2. Kali Linux

FSOCIETY sudah pre-installed dengan kebanyakan dependencies. Tinggal:

```bash
git clone https://github.com/cyberandi005/fsociety.git
cd fsociety
chmod +x fsociety.sh
./fsociety.sh
```

---

### 3. Termux (Android)

#### Update Termux
```bash
pkg update
pkg upgrade -y
```

#### Install Dependencies
```bash
pkg install -y \
    curl \
    dnsutils \
    nmap \
    openssl \
    python3 \
    python3-pip \
    git \
    wget
```

#### Install Python Modules
```bash
pip3 install --upgrade pip
pip3 install requests beautifulsoup4
```

#### Clone Repository
```bash
cd $HOME
git clone https://github.com/cyberandi005/fsociety.git
cd fsociety
chmod +x fsociety.sh
./fsociety.sh
```

---

### 4. macOS

#### Install Homebrew (jika belum ada)
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

#### Install Dependencies
```bash
brew install \
    curl \
    bind \
    nmap \
    openssl \
    python3 \
    git \
    wget
```

#### Clone & Install
```bash
git clone https://github.com/cyberandi005/fsociety.git
cd fsociety
chmod +x fsociety.sh
./fsociety.sh
```

---

## Advanced Installation

### Docker Installation

```dockerfile
FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    curl dnsutils nmap whois openssl python3 python3-pip git

RUN git clone https://github.com/cyberandi005/fsociety.git /opt/fsociety
WORKDIR /opt/fsociety
RUN chmod +x fsociety.sh

ENTRYPOINT ["./fsociety.sh"]
```

Build dan run:
```bash
docker build -t fsociety .
docker run -it fsociety
```

---

### Dari Source (Development)

```bash
# Clone repository
git clone https://github.com/cyberandi005/fsociety.git
cd fsociety

# Install dependencies
pip3 install -r requirements.txt  # jika ada

# Setup environment
export FSOCIETY_HOME=$(pwd)
export PATH="$PATH:$FSOCIETY_HOME"

# Run
./fsociety.sh
```

---

## Verifikasi Instalasi

### Check Script
```bash
./fsociety.sh --version
# atau
fsociety --version
```

### Verify Dependencies
```bash
bash -c 'for cmd in curl dig nmap whois openssl python3; do 
    command -v $cmd >/dev/null 2>&1 && echo "✓ $cmd" || echo "✗ $cmd missing"
done'
```

### Test Run
```bash
./fsociety.sh
# Pilih [1] Information Gathering
# Pilih [1] DNS Enumeration
# Input: google.com
```

---

## Troubleshooting

### Permission Denied
```bash
chmod +x fsociety.sh
```

### Command Not Found
```bash
# Tambah ke PATH
export PATH="$PATH:$HOME/fsociety"

# Atau buat symlink
sudo ln -s $HOME/fsociety/fsociety.sh /usr/local/bin/fsociety
```

### Missing Dependencies
```bash
# Cek dependencies
dpkg -l | grep -E 'curl|dnsutils|nmap|whois|openssl|python3'

# Reinstall
sudo apt-get install --reinstall -y curl dnsutils nmap whois openssl python3
```

### Python Issues
```bash
# Update pip
pip3 install --upgrade pip

# Reinstall modules
pip3 install --force-reinstall requests beautifulsoup4
```

### Network Issues
```bash
# Test connectivity
curl -I https://google.com
dig google.com

# Check DNS
echo "nameserver 8.8.8.8" | sudo tee /etc/resolv.conf
```

---

## Konfigurasi Post-Install

### Set Default Wordlist
```bash
mkdir -p ~/fsociety/wordlists
# Download wordlists
cd ~/fsociety/wordlists
wget https://raw.githubusercontent.com/danielmiessler/SecLists/master/Passwords/Leaked-Databases/rockyou.txt.tar.gz
tar -xzf rockyou.txt.tar.gz
```

### Metasploit Integration (Optional)
```bash
# Install Metasploit
curl https://raw.githubusercontent.com/rapid7/metasploit-omnibus/master/config/templates/metasploit-framework-wrappers/msfconsole.erb > msfinstall && \
chmod +x msfinstall && \
./msfinstall
```

### Custom Aliases
```bash
# Add to ~/.bashrc atau ~/.zshrc
alias fsociety='~/fsociety/fsociety.sh'
alias fso='~/fsociety/fsociety.sh'
alias pentest='~/fsociety/fsociety.sh'

# Reload shell
source ~/.bashrc
```

---

## Uninstall

```bash
# Remove repository
rm -rf ~/fsociety

# Remove global symlink (jika ada)
sudo rm /usr/local/bin/fsociety

# Remove aliases dari .bashrc/.zshrc
# (Edit manual dan hapus)
```

---

## Support

Jika mengalami masalah instalasi:

1. Check [GitHub Issues](https://github.com/cyberandi005/fsociety/issues)
2. Post di [Discussions](https://github.com/cyberandi005/fsociety/discussions)
3. Review [Troubleshooting Guide](TROUBLESHOOTING.md)

---

**✅ Instalasi selesai! Silakan lanjut ke [USAGE.md](USAGE.md)**