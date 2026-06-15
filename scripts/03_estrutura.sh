#!/bin/bash

# ==============================================================================
# Script: 03_estrutura.sh
# Descrição: Criação da estrutura de diretórios dedicada ao Marketplace.
# Aluno: Guilherme Afonso Casa
# Tema: Infraestrutura para um Pequeno Marketplace (Tema 25)
# ==============================================================================

LOG_FILE="/app/source/logs/marketplace_estrutura.log"
BASE_DIR="/app/marketplace"

# Função obrigatória para criar a estrutura temática do e-commerce
configurar_diretorios() {
    echo "========= [$(date '+%Y-%m-%d %H:%M:%S')] Configuração de Diretórios =========" >> "$LOG_FILE"
    
    # Remove estruturas antigas com segurança se elas existirem, conforme o edital
    if [ -d "$BASE_DIR" ]; then
        echo "-> Removendo estrutura antiga em $BASE_DIR para reinstalação limpa..."
        rm -rf "$BASE_DIR" >> "$LOG_FILE" 2>&1
    fi

    echo "-> Criando ambiente estrutural para o Pequeno Marketplace..."
    
    # Cria a pasta base e as subpastas temáticas de uma vez só
    if mkdir -p "$BASE_DIR"/{produtos,pedidos,vendedores,logs,backups} >> "$LOG_FILE" 2>&1; then
        echo "[OK] Diretórios criados com sucesso em $BASE_DIR" | tee -a "$LOG_FILE"
    else
        echo "[ERRO] Falha crítica ao criar os diretórios do sistema." | tee -a "$LOG_FILE"
        return 1
    fi

    # Criar arquivos iniciais de simulação dentro do marketplace
    echo "ID,Nome,Preco,Estoque" > "$BASE_DIR/produtos/catalogo_inicial.csv"
    echo "0001,Smartphone Pro,2500.00,15" >> "$BASE_DIR/produtos/catalogo_inicial.csv"
    echo "Nenhum pedido processado hoje." > "$BASE_DIR/pedidos/status_transacoes.txt"
    
    echo "[OK] Arquivos de simulação inicial populados." | tee -a "$LOG_FILE"
    return 0
}

# --- Execução Principal ---
echo "=================================================="
echo "   MARKETPLACE OS - INFRAESTRUTURA DE PASTAS"
echo "=================================================="

if configurar_diretorios; then
    echo -e "\n\033[0;32m[SUCESSO] Árvore de diretórios do Marketplace implantada!\033[0m"
    echo "Pastas criadas dentro de: $BASE_DIR"
else
    echo -e "\n\033[0;31m[FALHA] Erro ao criar as pastas do e-commerce. Verifique os logs.\033[0m"
fi
echo "=================================================="