#!/bin/bash

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 <IP>"
  exit 1
fi

target="$1"

sudo nmap -sS -sV -O "$target" -oN rapport_scan.txt -oX rapport_scan.xml

echo "Rapports générés : rapport_scan.txt et rapport_scan.xml"
