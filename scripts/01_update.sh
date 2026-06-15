#!/bin/bash

# ==============================================================================
# Script: 01_update.sh
# Descrição: Atualização do Sistema do Marketplace e Registro de Logs.
# Aluno: Guilherme Afonso Casa
# Tema: Infraestrutura para um Pequeno Marketplace (Tema 25)
# ==============================================================================

# Caminho do arquivo de log adaptado ao tema do Marketplace
LOG_FILE="/app/source/logs/marketplace_update.log"

# Função obrigatória para atualizar o sistema
atualizar_sistema() {
    echo "========= [$(date '+%Y-%m-%d %H:%M:%S')] Iniciando Manutenção do Marketplace =========" >> "$LOG_FILE"
    echo "-> Atualizando a lista de pacotes do servidor de e-commerce..."
    
    # Executa o apt update direcionando a saída para o log
    if apt update >> "$LOG_FILE" 2>&1; then
        echo "[OK] Lista de pacotes atualizada com sucesso." | tee -a "$LOG_FILE"
    else
        echo "[ERRO] Falha ao atualizar lista de pacotes." | tee -a "$LOG_FILE"
        return 1
    fi

    echo "-> Aplicando atualizações de segurança no ambiente de produção..."
    # Executa a atualização dos pacotes (-y para aceitar automaticamente)
    if apt upgrade -y >> "$LOG_FILE" 2>&1; then
        echo "[SUCESSO] O sistema do Marketplace foi atualizado completamente!" | tee -a "$LOG_FILE"
        return 0
    else
        echo "[ERRO] Falha crítica na atualização dos pacotes." | tee -a "$LOG_FILE"
        return 1
    fi
}

# --- Execução Principal ---
# Exibe mensagem inicial no terminal
echo "=================================================="
echo "   MARKETPLACE OS - ROTINA DE ATUALIZAÇÃO"
echo "=================================================="

# Chama a função e valida o retorno para mostrar a mensagem de sucesso/falha exigida
if atualizar_sistema; then
    echo -e "\n\033[0;32m[SUCESSO] Script concluído. Ambiente pronto para o comércio eletrônico.\033[0m"
else
    echo -e "\n\033[0;31m[FALHA] Houve um problema na atualização. Verifique os logs em source/logs/.\033[0m"
fi

echo "=================================================="