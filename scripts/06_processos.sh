#!/bin/bash

# ==============================================================================
# Script: 06_processos.sh
# Descrição: Monitoramento de recursos, filtros do Apache e gerência de processos.
# Aluno: Guilherme Afonso Casa
# Tema: Infraestrutura para um Pequeno Marketplace (Tema 25)
# ==============================================================================

LOG_FILE="/app/source/logs/marketplace_processos.log"

# Função obrigatória para gerenciar os processos do servidor
gerenciar_processos() {
    echo "========= [$(date '+%Y-%m-%d %H:%M:%S')] Auditoria de Processos =========" >> "$LOG_FILE"
    
    echo "-> 1. Listando os 5 processos que mais consomem CPU no Marketplace:"
    # ps -eo: escolhe as colunas | --sort=-pcpu: ordena por CPU decrescente | head -n 6: pega o cabeçalho + top 5
    ps -eo pid,ppid,cmd,%cpu,%mem --sort=-pcpu | head -n 6 | tee -a "$LOG_FILE"
    
    echo -e "\n-> 2. Filtrando instâncias ativas do Servidor Apache (HTTPd):"
    # Procura por processos do apache2, ignorando o próprio comando grep
    if ps aux | grep apache2 | grep -v grep >> "$LOG_FILE" 2>&1; then
        echo "[OK] O monitor identificou processos ativos do Apache em execução."
    else
        echo "[AVISO] Nenhum processo ativo do Apache foi listado no momento." | tee -a "$LOG_FILE"
    fi

    echo -e "\n-> 3. Simulando e finalizando uma tarefa em segundo plano no Marketplace..."
    # Cria um processo fantasma em segundo plano usando o sleep (simulando uma tarefa presa)
    sleep 300 &
    LOG_PID=$! # Captura o PID desse último processo criado
    
    echo "   [INFO] Processo de teste criado com PID: $LOG_PID" | tee -a "$LOG_FILE"
    echo "   [AÇÃO] Encerrando o processo $LOG_PID de forma segura (SIGTERM)..."
    
    # Mata o processo criado usando o comando kill conforme exigido no edital
    if kill $LOG_PID >> "$LOG_FILE" 2>&1; then
        echo "[SUCESSO] Processo $LOG_PID finalizado e liberado da memória." | tee -a "$LOG_FILE"
        return 0
    else
        echo "[ERRO] Não foi possível encerrar o processo $LOG_PID." | tee -a "$LOG_FILE"
        return 1
    fi
}

# --- Execução Principal ---
echo "=================================================="
echo "   MARKETPLACE OS - GERENCIAMENTO DE PROCESSOS"
echo "=================================================="

if gerenciar_processos; then
    echo -e "\n\033[0;32m[SUCESSO] Auditoria de processos concluída e gravada com sucesso!\033[0m"
else
    echo -e "\n\033[0;31m[FALHA] Ocorreu um erro no gerenciamento de processos. Veja os logs.\033[0m"
fi
echo "=================================================="