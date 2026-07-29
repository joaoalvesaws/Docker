# Imagem oficial do Java (JDK 21 - Eclipse Temurin)
FROM eclipse-temurin:21-jdk

# Metadados
LABEL maintainer="Joao"
LABEL description="Ambiente de desenvolvimento Java padronizado (JDK + Maven)"

# Instala o Maven (facilita build/execucao de projetos Java)
RUN apt-get update && \
    apt-get install -y maven && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Diretorio de trabalho da aplicacao
WORKDIR /app

# Copia os arquivos do projeto (quando existirem) para dentro do container
COPY ./app /app

# Mantem o container em execucao, pronto para receber comandos
# (o desenvolvedor entra no container via 'docker exec' para compilar/rodar o projeto)
CMD ["tail", "-f", "/dev/null"]
