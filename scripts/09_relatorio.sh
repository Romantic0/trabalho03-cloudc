#!/bin/bash

# ==============================================================================
# Script: 09_relatorio.sh
# Descrição: Consolidação de logs, contagem de linhas e relatório final.
# Aluno: Guilherme Afonso Casa
# Tema: Infraestrutura para um Pequeno Marketplace (Tema 25)
# ==============================================================================

LOG_DEPLOY="/app/source/logs/marketplace_deploy.log"
RELATORIO_FINAL="/app/source/evidencias/relatorio_final.txt"

# Função obrigatória para compilar o relatório técnico
gerar_relatorio() {
    echo "-> Compilando dados operativos para o relatório final..."
    
    # Valida se o arquivo de log de origem existe para a auditoria
    if [ ! -f "$LOG_DEPLOY" ]; then
        echo "[ERRO] Log de deploy não encontrado. Execute os scripts anteriores primeiro."
        return 1
    fi

    # 1. Contagem de linhas exigida pelo edital (usando wc -l)
    QTD_LINHAS=$(wc -l < "$LOG_DEPLOY")

    # 2. Captura de ocorrências de sucesso exigida pelo edital (usando grep)
    OCORRENCIAS_SUCESSO=$(grep -c "\[SUCESSO\]" /app/source/logs/*.log)

    # Criação estruturada do arquivo de relatório técnico final
    {
        echo "================================================================="
        echo "           RELATÓRIO OPERACIONAL DE INFRAESTRUTURA CLOUD"
        echo "================================================================="
        echo " Data/Hora de Emissão : $(date '+%Y-%m-%d %H:%M:%S')"
        echo " Aluno Responsável    : Guilherme Afonso Casa"
        echo " Tema Sorteado (25)   : Infraestrutura para um Pequeno Marketplace"
        echo "================================================================="
        echo ""
        echo "1. AUDITORIA DE LOGS DO AMBIENTE:"
        echo "   - Volume de eventos registrados no deploy: $QTD_LINHAS linhas."
        echo "   - Total de marcos de [SUCESSO] validados nos scripts: $OCORRENCIAS_SUCESSO"
        echo ""
        echo "2. ESTADO DOS SERVIÇOS DO WEB SERVER (APACHE):"
        if pgrep apache2 > /dev/null; then
            echo "   - Status do Apache: ATIVO / EM EXECUÇÃO"
            echo "   - Versão do Servidor: $(apache2 -v | head -n 1)"
        else
            echo "   - Status do Apache: INATIVO / ERRO CRÍTICO"
        fi
        echo ""
        echo "3. SEGURANÇA E ESTRUTURA DE DIRETÓRIOS:"
        echo "   - Pasta Base: /app/marketplace"
        echo "   - Dono/Grupo Atual: $(stat -c '%U:%G' /app/marketplace)"
        echo "   - Permissões Aplicadas: $(stat -c '%a (%A)' /app/marketplace)"
        echo ""
        echo "================================================================="
        echo "             FIM DO RELATÓRIO - AMBIENTE HOMOLOGADO"
        echo "================================================================="
    } > "$RELATORIO_FINAL"

    # Exibe o relatório gerado na tela para visualização do usuário/professor
    cat "$RELATORIO_FINAL"
    return 0
}

# --- Execução Principal ---
echo "=================================================="
echo "   MARKETPLACE OS - COMPILADOR DE RELATÓRIOS"
echo "=================================================="

if gerar_relatorio; then
    echo -e "\n\033[0;32m[SUCESSO] Relatório consolidado em source/evidencias/relatorio_final.txt!\033[0m"
else
    echo -e "\n\033[0;31m[FALHA] Não foi possível compilar as evidências.\033[0m"
fi
echo "=================================================="