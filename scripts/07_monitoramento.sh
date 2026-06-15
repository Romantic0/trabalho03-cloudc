#!/bin/bash

# ==============================================================================
# Script: 07_monitoramento.sh
# Descrição: Coleta contínua de métricas de hardware (RAM, Disco, Rede) do Marketplace.
# Aluno: Guilherme Afonso Casa
# Tema: Infraestrutura para um Pequeno Marketplace (Tema 25)
# ==============================================================================

LOG_FILE="/app/source/logs/marketplace_monitoramento.log"

# Função obrigatória para coletar e exibir os dados do servidor
coletar_metricas() {
    local rodada=$1
    echo "--------- [$(date '+%Y-%m-%d %H:%M:%S')] Leitura #$rodada --------=" >> "$LOG_FILE"
    
    echo "--------------------------------------------------"
    echo " LEITURA OPERACIONAL #$rodada/5"
    echo "--------------------------------------------------"

    # 1. Coleta o IP interno da rede do contentor
    IP_SERVER=$(hostname -i)
    echo "[REDE] IP do Servidor do Marketplace: $IP_SERVER" | tee -a "$LOG_FILE"

    # 2. Coleta o uso de memória RAM (mostra o total e o que está livre em MB)
    MEM_INFO=$(free -m | awk 'NR==2{printf "Usado: %sMB / Total: %sMB (%.2f%%)", $3, $2, $3*100/$2}')
    echo "[MEMÓRIA] $MEM_INFO" | tee -a "$LOG_FILE"

    # 3. Coleta o espaço em disco da pasta raiz do contentor
    DISK_INFO=$(df -h / | awk 'NR==2{printf "Usado: %s / Disponível: %s (%s)", $3, $4, $5}')
    echo "[DISCO] Armazenamento: $DISK_INFO" | tee -a "$LOG_FILE"
}

# --- Execução Principal ---
echo "=================================================="
echo "   MARKETPLACE OS - MONITORIZAÇÃO EM TEMPO REAL"
echo "=================================================="
echo "Iniciando captura contínua de métricas do e-commerce..." >> "$LOG_FILE"

# Estrutura de repetição obrigatória (Edital): Loop controlado para rodar 5 vezes
for i in {1..5}; do
    coletar_metricas "$i"
    echo "Aguardando próxima leitura..."
    sleep 2 # Pausa obrigatória exigida entre as capturas
done

echo -e "\n\033[0;32m[SUCESSO] Ciclo de monitoramento concluído. Histórico salvo nos logs.\033[0m"
echo "=================================================="