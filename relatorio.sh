#!/bin/bash

# KALI SYSTEM REPORTER 2.0
pausa() {
    echo ""
    read -p "Pressione ENTER para continuar..."
}

relatorio_completo() {
    echo "Gerando relatorio..."

    echo "KALI SYSTEM REPORT" > "$RELATORIO"
    echo "Data: $(date)" >> "$RELATORIO"
    echo "Usuario: $(whoami)" >> "$RELATORIO"
    echo "Sistema: $(hostname)" >> "$RELATORIO"
    echo "" >> "$RELATORIO"

    free -h >> "$RELATORIO"
    df -h / >> "$RELATORIO"
    uptime -p >> "$RELATORIO"

    echo "Relatorio salvo em: $RELATORIO"
    pausa
}

RELATORIO="relatorio_$(date +%d-%m-%Y).txt"

menu() {
    clear

    echo "================================"
    echo "       KALI SYSTEM REPORTER"
    echo "================================"
    echo ""
    echo "[1] Gerar relatorio completo"
    echo "[2] Consultar memoria RAM"
    echo "[3] Consultar armazenamento"
    echo "[4] Consultar sistema operacional"
    echo "[5] Consultar tempo ligado"
    echo "[0] Sair"
    echo ""
    echo "================================"
    read -p "Escolha uma opcao: " opcao

    case $opcao in
        1) relatorio_completo ;;
        2) free -h; pausa ;;
        3) df -h /; pausa ;;
        4) cat /etc/os-release | grep PRETTY_NAME; pausa ;;
        5) uptime -p; pausa ;;
        0) echo "Encerrando..."; exit 0 ;;
        *) echo "Opcao invalida!"; pausa ;;
    esac
}
while true; do
    menu
done
