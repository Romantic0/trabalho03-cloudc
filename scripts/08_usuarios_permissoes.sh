#!/bin/bash

# ==============================================================================
# Script: 08_usuarios_permissoes.sh
# Descrição: Gestão de segurança, criação de credenciais e permissões do Marketplace.
# Aluno: Guilherme Afonso Casa
# Tema: Infraestrutura para um Pequeno Marketplace (Tema 25)
# ==============================================================================

LOG_FILE="/app/source/logs/marketplace_seguranca.log"
ALVO_DIR="/app/marketplace"

# Função obrigatória para gerenciar a segurança e acessos do sistema
configurar_seguranca() {
    echo "========= [$(date '+%Y-%m-%d %H:%M:%S')] Auditoria de Segurança =========" >> "$LOG_FILE"
    
    echo "-> 1. Configurando papéis de acesso no sistema operacional..."
    
    # Cria o grupo se não existir
    if ! getent group lojistas_adm > /dev/null; then
        groupadd lojistas_adm >> "$LOG_FILE" 2>&1
        echo "[OK] Grupo 'lojistas_adm' criado." | tee -a "$LOG_FILE"
    fi

    # Cria o usuário sem senha (para automação) e associa ao grupo se não existir
    if ! id -u gerente_market > /dev/null 2>&1; then
        useradd -m -g lojistas_adm -s /bin/bash gerente_market >> "$LOG_FILE" 2>&1
        echo "[OK] Usuário 'gerente_market' (Gerente do Marketplace) criado." | tee -a "$LOG_FILE"
    fi

    echo -e "\n-> 2. Alterando propriedade da infraestrutura ($ALVO_DIR)..."
    # Chown altera o Dono:Grupo recursivamente (-R)
    if chown -R gerente_market:lojistas_adm "$ALVO_DIR" >> "$LOG_FILE" 2>&1; then
        echo "[OK] Dono alterado para 'gerente_market' e Grupo para 'lojistas_adm'." | tee -a "$LOG_FILE"
    else
        echo "[ERRO] Falha ao alterar o proprietário das pastas." | tee -a "$LOG_FILE"
        return 1
    fi

    echo -e "\n-> 3. Aplicando políticas rígidas de privilégios (Permissão 770)..."
    # chmod 770: Dono(7/Tudo), Grupo(7/Tudo), Outros(0/Nada) - Padrão corporativo de segurança
    if chmod -R 770 "$ALVO_DIR" >> "$LOG_FILE" 2>&1; then
        echo "[OK] Permissões 770 aplicadas com sucesso em todo o Marketplace." | tee -a "$LOG_FILE"
    else
        echo "[ERRO] Falha ao aplicar privilégios CHMOD." | tee -a "$LOG_FILE"
        return 1
    fi

    # Validação visual para o relatório
    echo -e "\n-> Validação do estado atual de permissões em $ALVO_DIR:" | tee -a "$LOG_FILE"
    ls -ld "$ALVO_DIR" | tee -a "$LOG_FILE"
    return 0
}

# --- Execução Principal ---
echo "=================================================="
echo "   MARKETPLACE SECURITY - POLÍTICAS DE ACESSO"
echo "=================================================="

if configurar_seguranca; then
    echo -e "\n\033[0;32m[SUCESSO] Segurança aplicada! Dados do Marketplace isolados e protegidos.\033[0m"
else
    echo -e "\n\033[0;31m[FALHA] Erro ao aplicar políticas de segurança. Veja os logs.\033[0m"
fi
echo "=================================================="