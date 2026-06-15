#!/bin/bash

# ==============================================================================
# Script: 02_apache.sh
# Descrição: Instalação, validação e configuração do Apache para o Marketplace.
# Aluno: Guilherme Afonso Casa
# Tema: Infraestrutura para um Pequeno Marketplace (Tema 25)
# ==============================================================================

LOG_FILE="/app/source/logs/marketplace_apache.log"

# 1. Função para instalar o Apache e o ImageMagick (Processador de Fotos de Produtos)
instalar_apache() {
    echo "========= [$(date '+%Y-%m-%d %H:%M:%S')] Instalação do Servidor Web =========" >> "$LOG_FILE"
    echo "-> Instalando o servidor Apache2 para hospedar a plataforma de e-commerce..."
    
    if apt install -y apache2 >> "$LOG_FILE" 2>&1; then
        echo "[OK] Apache instalado com sucesso." | tee -a "$LOG_FILE"
    else
        echo "[ERRO] Falha ao instalar o Apache." | tee -a "$LOG_FILE"
        return 1
    fi

    echo "-> Instalando o ImageMagick para processamento de imagens dos produtos do Marketplace..."
    if apt install -y imagemagick >> "$LOG_FILE" 2>&1; then
        echo "[OK] ImageMagick instalado com sucesso." | tee -a "$LOG_FILE"
    else
        echo "[AVISO] Falha ao instalar o ImageMagick complementar." | tee -a "$LOG_FILE"
    fi
    
    # Inicia o serviço (no Docker com Ubuntu o apache usa o apache2ctl)
    apache2ctl start >> "$LOG_FILE" 2>&1
    return 0
}

# 2. Função para verificar se o Apache está ativo e respondendo
verificar_apache() {
    echo "-> Verificando o status do servidor Web..."
    # Procura pelo processo do apache ativo
    if pgrep apache2 > /dev/null; then
        echo "[OK] O Apache está em execução e pronto para receber clientes." | tee -a "$LOG_FILE"
        return 0
    else
        echo "[ERRO] O serviço do Apache não está rodando!" | tee -a "$LOG_FILE"
        return 1
    fi
}

# 3. Função para exibir a versão instalada do Apache
versao_apache() {
    echo "-> Coletando metadados e versão do serviço..."
    VERSION=$(apache2 -v | head -n 1)
    echo "[INFO] Versão ativa: $VERSION" | tee -a "$LOG_FILE"
}

# --- Execução Principal ---
echo "=================================================="
echo "   MARKETPLACE OS - CONFIGURAÇÃO DO SERVIDOR WEB"
echo "=================================================="

# Executa as funções sequencialmente validando os requisitos
if instalar_apache && verificar_apache; then
    versao_apache
    echo -e "\n\033[0;32m[SUCESSO] Servidor Web do Marketplace configurado e validado!\033[0m"
else
    echo -e "\n\033[0;31m[FALHA] Erro na preparação do servidor web. Veja o arquivo de logs.\033[0m"
fi
echo "=================================================="