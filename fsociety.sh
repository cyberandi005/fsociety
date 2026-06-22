#!/bin/bash
# ========== WARNA ==========
R='\033[1;31m'
G='\033[1;32m'
Y='\033[1;33m'
B='\033[1;34m'
M='\033[1;35m'
C='\033[1;36m'
W='\033[1;37m'
NC='\033[0m'

# ========== DIREKTORI ==========
BASE_DIR="$HOME/fsociety"
LOG_DIR="$BASE_DIR/logs"
OUTPUT_DIR="$BASE_DIR/output"
WORDLIST_DIR="$BASE_DIR/wordlists"
PAYLOAD_DIR="$BASE_DIR/payloads"
PHISH_DIR="$BASE_DIR/phishing"
STEGO_DIR="$BASE_DIR/stego"

for dir in "$BASE_DIR" "$LOG_DIR" "$OUTPUT_DIR" "$WORDLIST_DIR" "$PAYLOAD_DIR" "$PHISH_DIR" "$STEGO_DIR"; do
    mkdir -p "$dir"
done

LOG_FILE="$LOG_DIR/fsociety-$(date +%Y%m%d-%H%M%S).log"

# ========== FUNGSI UTILITAS ==========
log() { echo -e "${G}[$(date +%H:%M:%S)]${NC} $1" | tee -a "$LOG_FILE"; }
error() { echo -e "${R}[!]${NC} $1" | tee -a "$LOG_FILE"; }
warn() { echo -e "${Y}[!]${NC} $1" | tee -a "$LOG_FILE"; }
info() { echo -e "${C}[*]${NC} $1" | tee -a "$LOG_FILE"; }
press() { echo ""; echo -ne "${Y}[+] Tekan Enter untuk kembali...${NC}"; read -r; }

banner() {
    clear
    echo -e "${R}"
    echo "  ███████╗░██████╗░█████╗░░█████╗░██╗███████╗████████╗██╗░░░██╗"
    echo "  ██╔════╝██╔════╝██╔══██╗██╔══██╗██║██╔════╝╚══██╔══╝╚██╗░██╔╝"
    echo "  █████╗░░╚█████╗░██║░░╚═╝██║░░██║██║█████╗░░░░░██║░░░░╚████╔╝░"
    echo "  ██╔══╝░░░╚═══██╗██║░░██╗██║░░██║██║██╔══╝░░░░░██║░░░░░╚██╔╝░░"
    echo "  ██║░░░░██████╔╝╚█████╔╝╚█████╔╝██║██║░░░░░░░░██║░░░░░░██║░░░"
    echo "  ╚═╝░░░░╚═════╝░░╚════╝░░╚════╝░╚═╝╚═╝░░░░░░░░╚═╝░░░░░░╚═╝░░░"
    echo -e "${W}  ┌──────────────────────────────────────────────────────────┐"
    echo -e "  │ ${C}FSOCIETY PROFESSIONAL v4.0 ${W}- ${G}ADVANCED PENTEST SUITE   │"
    echo -e "  │ ${Y}150+ Tools Terintegrasi untuk Termux                  │"
    echo -e "  │ ${M}[!] FOR AUTHORIZED USE ONLY                              │"
    echo -e "  └──────────────────────────────────────────────────────────┘${NC}"
    echo ""
}

show_header() {
    banner
    echo -e "${Y}═══════════════════════════════════════════════════════════════${NC}"
    echo -e "${W}  MODULE:${NC} ${G}$1${NC}"
    echo -e "${Y}═══════════════════════════════════════════════════════════════${NC}"
    echo ""
}

# ================================================================
# 1. INFORMATION GATHERING
# ================================================================
info_gathering() {
    while true; do
        show_header "INFORMATION GATHERING"
        echo -e "${G}[01]${NC} DNS Enumeration Lengkap"
        echo -e "${G}[02]${NC} Subdomain Discovery"
        echo -e "${G}[03]${NC} Port Scanner (Nmap)"
        echo -e "${G}[04]${NC} Directory Brute Force"
        echo -e "${G}[05]${NC} Email Extractor"
        echo -e "${G}[06]${NC} Metadata Extractor"
        echo -e "${G}[07]${NC} CMS Detector"
        echo -e "${G}[08]${NC} WHOIS & DNS Lookup"
        echo -e "${G}[09]${NC} SSL/TLS Scanner"
        echo -e "${G}[10]${NC} Technology Stack Detector"
        echo -e "${G}[11]${NC} Wayback Machine URL Extractor"
        echo -e "${G}[12]${NC} Google Dork Generator"
        echo -e "${G}[00]${NC} Kembali ke Menu Utama"
        echo -e "${Y}═══════════════════════════════════════════════════════════════${NC}"
        echo -ne "${C}[?] Pilih [0-12]: ${NC}"
        read -r ig

        case $ig in
            1)
                echo -ne "${Y}[?] Domain: ${NC}"; read -r domain
                log "DNS Enumeration: $domain"
                echo -e "${Y}A Records:${NC}"; dig +short A "$domain"
                echo -e "${Y}MX Records:${NC}"; dig +short MX "$domain"
                echo -e "${Y}NS Records:${NC}"; dig +short NS "$domain"
                echo -e "${Y}TXT Records:${NC}"; dig +short TXT "$domain"
                echo -e "${Y}Zone Transfer:${NC}"
                for ns in $(dig +short NS "$domain"); do
                    result=$(dig axfr "$domain" @"$ns" 2>/dev/null)
                    [[ -n "$result" && "$result" != *"failed"* ]] && \
                        echo -e "${R}[VULN]${NC} Zone Transfer via $ns" || \
                        echo -e "${Y}[-]${NC} Ditolak oleh $ns"
                done
                press
                ;;
            2)
                echo -ne "${Y}[?] Domain: ${NC}"; read -r domain
                log "Subdomain Discovery: $domain"
                echo -e "${Y}From crt.sh:${NC}"
                curl -s "https://crt.sh/?q=%25.$domain&output=json" 2>/dev/null | \
                    python3 -c "import sys,json; data=json.load(sys.stdin); seen=set(); [print(f'[+] {c[\"name_value\"]}') for c in data if c['name_value'] not in seen and not seen.add(c['name_value'])]" 2>/dev/null | head -50
                echo -e "${Y}Brute Force:${NC}"
                for sub in www mail ftp ssh api dev test admin blog forum wiki app vpn dns webmail cpanel whm ns1 ns2 mx smtp pop3 imap remote git jenkins jira confluence grafana prometheus kibana elastic staging beta alpha prod backup k8s docker swarm monitor status help support docs download upload assets images video stream live tv radio news shop store cart checkout pay payment billing invoice account profile user login register signup signin logout forgot reset change update config setup install upgrade migration db database sql mysql redis mongo couchdb oracle sap erp crm hrm lms vdi citrix rdp teamviewer anydesk plex jellyfin emby nextcloud owncloud seafile syncthing nzbget sabnzbd transmission deluge rtorrent qbittorrent; do
                    ip=$(dig +short A "$sub.$domain" 2>/dev/null)
                    [[ -n "$ip" ]] && echo -e "${G}[+]${NC} $sub.$domain -> $ip"
                done
                press
                ;;
            3)
                echo -ne "${Y}[?] IP/Domain: ${NC}"; read -r target
                echo -ne "${Y}[?] Port range [1-65535]: ${NC}"; read -r range
                range=${range:-1-10000}
                log "Port Scan: $target:$range"
                nmap -sS -sV -p "$range" --min-rate=5000 -T4 --open "$target" -oN "$OUTPUT_DIR/nmap-$target.txt" 2>/dev/null
                echo -e "${G}[+]${NC} Hasil: $OUTPUT_DIR/nmap-$target.txt"
                press
                ;;
            0) return ;;
            *) error "Pilihan tidak valid!"; press ;;
        esac
    done
}

# ================================================================
# 2. VULNERABILITY SCANNER
# ================================================================
vuln_scanner() {
    while true; do
        show_header "VULNERABILITY SCANNER"
        echo -e "${G}[01]${NC} SQL Injection Scanner"
        echo -e "${G}[02]${NC} XSS Scanner"
        echo -e "${G}[03]${NC} LFI/RFI Scanner"
        echo -e "${G}[04]${NC} Command Injection Scanner"
        echo -e "${G}[05]${NC} SSRF Scanner"
        echo -e "${G}[06]${NC} Open Redirect Scanner"
        echo -e "${G}[07]${NC} CORS Misconfiguration"
        echo -e "${G}[08]${NC} Security Headers Check"
        echo -e "${G}[09]${NC} CVE Checker (searchsploit)"
        echo -e "${G}[10]${NC} Auto Vulnerability Scanner"
        echo -e "${G}[00]${NC} Kembali ke Menu Utama"
        echo -e "${Y}═══════════════════════════════════════════════════════════════${NC}"
        echo -ne "${C}[?] Pilih [0-10]: ${NC}"
        read -r vs

        case $vs in
            1)
                echo -ne "${Y}[?] URL (dengan parameter): ${NC}"; read -r url
                log "SQLi Scan: $url"
                for p in "'" "''" "1'" "' OR '1'='1" "' OR 1=1--" "' UNION SELECT 1,2,3--" "' AND 1=1--" "' AND 1=2--" "\" OR \"1\"=\"1"; do
                    resp=$(curl -s "${url}$(python3 -c "import urllib.parse; print(urllib.parse.quote('$p'))" 2>/dev/null)" 2>/dev/null)
                    err=$(echo "$resp" | grep -ciP "(sql|error|syntax|mysql|warning|odbc|driver)")
                    [[ $err -gt 0 ]] && echo -e "${R}[VULN]${NC} SQLi: $p"
                done
                press
                ;;
            0) return ;;
            *) error "Pilihan tidak valid!"; press ;;
        esac
    done
}

# Main Menu
while true; do
    banner
    echo -e "${G}[1]${NC} Information Gathering"
    echo -e "${G}[2]${NC} Vulnerability Scanner"
    echo -e "${G}[3]${NC} Exit"
    echo -e "${Y}═══════════════════════════════════════════════════════════════${NC}"
    echo -ne "${C}[?] Pilih menu: ${NC}"
    read -r menu
    
    case $menu in
        1) info_gathering ;;
        2) vuln_scanner ;;
        3) echo -e "${G}Terima kasih telah menggunakan FSOCIETY!${NC}"; exit 0 ;;
        *) error "Pilihan tidak valid!" ;;
    esac
done