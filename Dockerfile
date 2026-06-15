FROM ubuntu:latest

# Define que o terminal não será interativo durante a instalação de pacotes
ENV DEBIAN_FRONTEND=noninteractive

# Atualiza os repositórios básicos e instala utilitários essenciais
RUN apt-get update && apt-get install -y \
    curl \
    vim \
    sudo \
    systemd \
    && rm -rf /var/lib/apt/lists/*

# Cria o diretório de trabalho da aplicação dentro do container
WORKDIR /app

# O Apache será instalado via script posteriormente, então expomos a porta padrão dele
EXPOSE 80

# Mantém o container vivo e rodando o bash por padrão
CMD ["/bin/bash"]