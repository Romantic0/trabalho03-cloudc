# Trabalho 03 - Linux, Shell Script e Automação Operacional aplicada à Cloud

**Curso:** Sistemas de Informação - UNIDAVI  
**Disciplina:** Cloud Computing  
**Professor:** Esp. Ademar Perfoll Junior  
**Aluno:** Guilherme Afonso Casa  
**Tema 25:** Infraestrutura para um Pequeno Marketplace  

---

## 1. Descrição do Projeto
Este projeto consiste em um ambiente Linux containerizado via Docker, focado na automação de rotinas operacionais (DevOps) de administração de sistemas para um **Pequeno Marketplace**. 

Toda a estrutura de diretórios, logs, permissões, políticas de segurança e a interface web estática foram customizadas para simular os módulos críticos de um e-commerce (Gestão de Vendedores, Catálogo de Produtos e Processamento de Pedidos).

---

## 2. Estrutura de Diretórios do Repositório
A árvore de arquivos do projeto está organizada da seguinte forma:

trabalho03-cloud-shell/
├── Dockerfile
├── docker-compose.yml
├── README.md
├── scripts/
│   ├── menu.sh
│   ├── 01_update.sh
│   ├── 02_apache.sh
│   ├── 03_estrutura.sh
│   ├── 04_backup.sh
│   ├── 05_deploy.sh
│   ├── 06_processos.sh
│   ├── 07_monitoramento.sh
│   ├── 08_usuarios_permissoes.sh
│   └── 09_relatorio.sh
└── source/
    ├── index.html
    ├── sobre.html
    ├── assets/
    ├── backups/
    ├── logs/
    └── evidencias/

---

## 3. Mapeamento dos Scripts Desenvolvidos
Todos os scripts foram criados em Shell Script (.sh), utilizam funções obrigatórias, geram logs estruturados em source/logs/ e estão adaptados ao cenário de Marketplace:

* **01_update.sh (Atualização do Sistema):** Atualiza os repositórios (apt update) e pacotes do Ubuntu Server de produção.
* **02_apache.sh (Instalação e Validação):** Instala o servidor web Apache2 e o pacote complementar imagemagick (utilizado pelo Marketplace para processar e otimizar fotos de produtos). Valida o status do serviço e imprime sua versão.
* **03_estrutura.sh (Estrutura de Diretórios Temática):** Remove estruturas antigas e cria uma árvore lógica dedicada para o e-commerce: /app/marketplace/{produtos,pedidos,vendedores,logs,backups}.
* **04_backup.sh (Backup Automatizado):** Compacta recursivamente a pasta de dados do Marketplace gerando um arquivo .tar.gz com timestamp (data/hora) e valida se o arquivo foi criado com integridade.
* **05_deploy.sh (Deploy do Site Estático):** Limpa o diretório público do Apache (/var/www/html), publica as páginas do Marketplace (index.html e sobre.html), lista os arquivos publicados e valida a presença do index.
* **06_processos.sh (Gerenciamento de Processos):** Lista as tarefas que mais consomem CPU no servidor, filtra os processos do Apache2 e demonstra o encerramento seguro (kill) de uma tarefa simulada em segundo plano.
* **07_monitoramento.sh (Monitoramento em Tempo Real):** Executa um loop controlado (5 interações com pausas de 2 segundos) coletando e registrando em tempo real o IP do container, uso de memória RAM (MB) e espaço em disco.
* **08_usuarios_permissoes.sh (Usuários e Permissões):** Cria o grupo corporativo lojistas_adm e o usuário do sistema gerente_market. Modifica o proprietário da aplicação (chown) e aplica a máscara de privilégios rígida chmod 770 para blindar os dados do Marketplace.
* **09_relatorio.sh (Relatório Operacional):** Consolida os metadados do sistema, realiza contagem de linhas de log (wc -l), rastreia palavras-chave (grep) e gera o arquivo final relatorio_final.txt.
* **menu.sh (Painel Centralizador):** Fornece um menu interativo completo para executar qualquer uma das tarefas acima de forma rápida e visual.

---

## 4. Instruções de Execução
Para validar o ambiente exatamente como simulado na avaliação, execute os seguintes passos no terminal:

### Passo 1: Iniciar o Ambiente Docker
docker compose up -d --build

### Passo 2: Acessar o terminal do Container Linux
docker exec -it trabalho03-linux bash

### Passo 3: Dar permissão de execução e rodar o Painel Central
chmod +x /app/scripts/*.sh
/app/scripts/menu.sh

### Passo 4: Validação no Navegador
Abra o seu navegador web local e acesse o endereço abaixo para visualizar o painel do e-commerce rodando no Apache:
http://localhost:8080

---

## 5. Uso de IA e Aprendizados do Projeto

### Como utilizei a Inteligência Artificial
Para o desenvolvimento deste projeto, utilizei a IA (Gemini) como uma parceira de programação. Como o volume de scripts em Shell era grande e o edital exigia 'regras' como o uso obrigatório de funções, logs estruturados e tratamentos de erros, usei a IA para validar a sintaxe dos comandos mais complexos, como os filtros do awk no script de monitoramento e a estrutura do menu interativo. 

O ponto mais importante foi a adaptação ao tema: toda a lógica sugerida passou por uma revisão minha para garantir que os nomes de diretórios, usuários (gerente_market) e pacotes extras (imagemagick) estivessem perfeitamente integrados ao cenário do nosso Pequeno Marketplace.

