#!/bin/bash

# ==============================================================================
# Script: 05_deploy.sh
# Descrição: Limpeza de ambiente e deploy do site estático do Marketplace.
# Aluno: Guilherme Afonso Casa
# Tema: Infraestrutura para um Pequeno Marketplace (Tema 25)
# ==============================================================================

ORIGEM="/app/source"
DESTINO="/var/www/html"
LOG_FILE="/app/source/logs/marketplace_deploy.log"

# Função obrigatória para gerenciar o deploy automatizado
executar_deploy() {
    echo "========= [$(date '+%Y-%m-%d %H:%M:%S')] Iniciando Deploy do Marketplace =========" >> "$LOG_FILE"
    
    echo "-> Limpando arquivos residuais do diretório do Apache ($DESTINO)..."
    # Remove tudo de forma limpa antes do deploy para não misturar códigos
    rm -rf "$DESTINO"/* >> "$LOG_FILE" 2>&1

    echo "-> Publicando novas páginas do e-commerce (HTML/Assets)..."
    # Copia as páginas index, sobre e a pasta assets do tema
    cp "$ORIGEM/index.html" "$DESTINO/" >> "$LOG_FILE" 2>&1
    cp "$ORIGEM/sobre.html" "$DESTINO/" >> "$LOG_FILE" 2>&1
    
    # Se houver arquivos de mídia dentro da pasta assets, faz a cópia recursiva
    if [ -d "$ORIGEM/assets" ]; then
        cp -r "$ORIGEM/assets" "$DESTINO/" >> "$LOG_FILE" 2>&1
    fi

    echo "-> Validando a integridade da publicação em produção..."
    # Validação obrigatória: Garante que o arquivo principal index.html está no destino
    if [ -f "$DESTINO/index.html" ]; then
        echo "[SUCESSO] Deploy validado. O index.html está online." | tee -a "$LOG_FILE"
        
        echo -e "\n-> Lista de arquivos publicados em /var/www/html:" | tee -a "$LOG_FILE"
        ls -lh "$DESTINO" | tee -a "$LOG_FILE" # Exigência do edital de listar arquivos publicados
        
        return 0
    else
        echo "[ERRO CRÍTICO] Falha no Deploy: index.html não foi encontrado no destino!" | tee -a "$LOG_FILE"
        return 1
    fi
}

# --- Execução Principal ---
echo "=================================================="
echo "   MARKETPLACE PRODUCTION - DEPLOY AUTOMÁTICO"
echo "=================================================="

if executar_deploy; then
    echo -e "\n\033[0;32m[SUCESSO] Site do Marketplace atualizado e publicado no Apache!\033[0m"
    echo "Acesse pelo navegador: http://localhost:8080"
else
    echo -e "\n\033[0;31m[FALHA] O deploy quebrou. Verifique o log em logs/marketplace_deploy.log.\033[0m"
fi
echo "=================================================="