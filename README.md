# TP 7 : Scan Nmap

## Objectif
Analyser une cible avec Nmap pour détecter les ports ouverts, les versions des services et le système d'exploitation, puis produire un rapport texte et XML.

## Contenu du dossier
- `rapport_scan.txt` : sortie Nmap texte
- `rapport_scan.xml` : sortie Nmap XML
- `scan_nmap.sh` : script de lancement

## Commandes utilisées
```bash
sudo nmap -sS <IP>                          # SYN Scan basique
sudo nmap -sS -sV -O <IP>                  # Détection version + OS
sudo nmap -sS -sV -O <IP> -oN rapport_scan.txt -oX rapport_scan.xml
```

## Interprétation des états de ports
| État | Signification |
|------|--------------|
| open | Service actif qui répond |
| closed | Machine présente, rien n'écoute |
| filtered | Firewall/IDS bloque silencieusement |

## Résumé du scan
- Hôte scanné : `192.168.57.3`
- OS probable : Linux 2.6.X
- Services détectés : FTP, SSH, Telnet, SMTP, DNS, HTTP, RPC, Samba, MySQL, PostgreSQL, VNC, X11, IRC, Tomcat, NFS, etc.
- MAC Address : `08:00:27:36:D0:67` (Oracle VirtualBox)

## Utilisation
Lancer le script de scan :
```bash
bash scan_nmap.sh 192.168.57.3
```

> Ce dossier est prêt à être envoyé sur GitHub.
