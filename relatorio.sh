#!/bin/bash

RELATORIO="relatorio_$(date +%d-%m-%Y).txt"

{
echo "================================"
echo "       KALI SYSTEM REPORT"
echo "================================"

echo ""
echo "DATA E HORA:"
date

echo ""
echo "USUARIO:"
whoami

echo ""
echo "NOME DO COMPUTADOR:"
hostname

echo ""
echo "SISTEMA OPERACIONAL:"
cat /etc/os-release | grep PRETTY_NAME

echo ""
echo "MEMORIA RAM:"
free -h

echo ""
echo "ARMAZENAMENTO:"
df -h /

echo ""
echo "TEMPO LIGADO:"
uptime -p

echo ""
echo "================================"
echo "       FIM DO RELATORIO"
echo "================================"

} > "$RELATORIO"

echo "[+] Relatorio gerado: $RELATORIO"
