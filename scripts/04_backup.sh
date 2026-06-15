#!/bin/bash

# ==============================================================================
# Script: 04_backup.sh
# Descrição: Backup automatizado .tar.gz dos dados do Marketplace com timestamp.
# Aluno: Guilherme Afonso Casa
# Tema: Infraestrutura para um Pequeno Marketplace (Tema 25)
# ==============================================================================

# Variáveis obrigatórias de diretório (Edital)
ORIGEM="/app/marketplace"
DESTINO="/app/source/backups"
LOG_FILE="/app/source/logs/marketplace_backup.log"

# Função obrigatória para gerenciar e validar o backup
realizar_backup() {
    echo "========= [$(date '+%Y-%m-%d %H:%M:%S')] Inicializando Rotina de Backup =========" >> "$LOG_FILE"
    
    # Valida se a pasta de origem realmente existe antes de tentar compactar
    if [ ! -d "$ORIGEM" ]; then
        echo "[ERRO] Diretório de origem $ORIGEM não existe. Crie a estrutura primeiro." | tee -a "$LOG_FILE"
        return 1
    fi

    # Cria o nome do arquivo com o padrão exigido: tema + data + hora
    TIMESTAMP=$(date '+%Y-%m-%d_%H-%M')
    NOME_ARQUIVO="backup_marketplace_$TIMESTAMP.tar.gz"
    
    echo "-> Compactando dados de produtos, pedidos e lojistas..."
    
    # Executa o comando tar para gerar o .tar.gz
    # -c (criar), -z (compactar com gzip), -f (definir nome do arquivo)
    if tar -czf "$DESTINO/$NOME_ARQUIVO" -C "$ORIGEM" . >> "$LOG_FILE" 2>&1; then
        
        echo "-> Validando a integridade do arquivo gerado..."
        # Validação obrigatória: Verifica se o arquivo realmente existe e tem tamanho maior que 0
        if [ -s "$DESTINO/$NOME_ARQUIVO" ]; then
            echo "[SUCESSO] Backup '$NOME_ARQUIVO' criado e validado com sucesso!" | tee -a "$LOG_FILE"
            return 0
        else
            echo "[ERRO] O arquivo de backup foi gerado, mas está corrompido ou vazio." | tee -a "$LOG_FILE"
            return 1
        fi
    else
        echo "[ERRO] Falha na execução do comando tar." | tee -a "$LOG_FILE"
        return 1
    fi
}

# --- Execução Principal ---
echo "=================================================="
echo "   MARKETPLACE OS - BACKUP SISTÊMICO AUTOMATIZADO"
echo "=================================================="

if realizar_backup; then
    echo -e "\n\033[0;32m[SUCESSO] Processo de backup concluído com segurança!\033[0m"
    echo "Arquivo salvo em: $DESTINO"
else
    echo -e "\n\033[0;31m[FALHA] Não foi possível concluir o backup. Verifique os logs.\033[0m"
fi
echo "=================================================="