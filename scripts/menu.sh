#!/bin/bash

# ==============================================================================
# Script: menu.sh
# Descrição: Painel Central de Automação e Gerenciamento do Marketplace.
# Aluno: Guilherme Afonso Casa
# Tema: Infraestrutura para um Pequeno Marketplace (Tema 25)
# ==============================================================================

# Função para limpar a tela e mostrar o cabeçalho personalizado
mostrar_cabecalho() {
    clear
    echo "================================================================="
    echo "       MARKETPLACE CORE OS - REPOSITÓRIO DE AUTOMAÇÃO CLOUD      "
    echo "================================================================="
    echo " Administrador: Guilherme Afonso Casa | Tema: 25 (Marketplace)"
    echo "================================================================="
}

# Loop principal do menu interativo
while true; do
    mostrar_cabecalho
    echo " Escolha uma rotina operacional para executar:"
    echo ""
    echo "  [1] Executar Atualização de Pacotes (01_update.sh)"
    echo "  [2] Instalar e Validar Servidor Apache (02_apache.sh)"
    echo "  [3] Implantar Diretórios do Marketplace (03_estrutura.sh)"
    echo "  [4] Gerar Backup Estrutural .tar.gz (04_backup.sh)"
    echo "  [5] Realizar Deploy do Portal de Compras (05_deploy.sh)"
    echo "  [6] Auditar Processos do Sistema (06_processos.sh)"
    echo "  [7] Iniciar Monitoramento de Hardware (07_monitoramento.sh)"
    echo "  [8] Aplicar Políticas de Usuários/Permissões (08_usuarios_permissoes.sh)"
    echo "  [9] Compilar Relatório Técnico Final (09_relatorio.sh)"
    echo "  [0] Sair do Painel de Automação"
    echo ""
    echo "================================================================="
    read -p "Digite a sua opção (0-9): " OPCAO

    case $OPCAO in
        1)
            echo -e "\n[Executando Tarefa 01]..."
            /app/scripts/01_update.sh
            ;;
        2)
            echo -e "\n[Executando Tarefa 02]..."
            /app/scripts/02_apache.sh
            ;;
        3)
            echo -e "\n[Executando Tarefa 03]..."
            /app/scripts/03_estrutura.sh
            ;;
        4)
            echo -e "\n[Executando Tarefa 04]..."
            /app/scripts/04_backup.sh
            ;;
        5)
            echo -e "\n[Executando Tarefa 05]..."
            /app/scripts/05_deploy.sh
            ;;
        6)
            echo -e "\n[Executando Tarefa 06]..."
            /app/scripts/06_processos.sh
            ;;
        7)
            echo -e "\n[Executando Tarefa 07]..."
            /app/scripts/07_monitoramento.sh
            ;;
        8)
            echo -e "\n[Executando Tarefa 08]..."
            /app/scripts/08_usuarios_permissoes.sh
            ;;
        9)
            echo -e "\n[Executando Tarefa 09]..."
            /app/scripts/09_relatorio.sh
            ;;
        0)
            echo -e "\nSaindo do Marketplace OS. Até logo!"
            exit 0
            ;;
        *)
            echo -e "\n\033[0;31m[Opção Inválida]\033[0m Por favor, selecione um número de 0 a 9."
            ;;
    esac

    echo -e "\nPressione [ENTER] para voltar ao menu principal..."
    read
done