FROM postgres:15

# Установка зависимостей
RUN apt-get update && apt-get install -y \
    build-essential \
    postgresql-server-dev-15 \
    git \
    libsodium-dev \
    curl \
    bsdmainutils \
    tpm2-tools \
    tpm2-abrmd \
    libtss2-dev \
    && rm -rf /var/lib/apt/lists/*

# Клонирование и сборка pgsodium
RUN git clone https://github.com/michelp/pgsodium.git /tmp/pgsodium \
    && cd /tmp/pgsodium \
    && make \
    && make install \
    && rm -rf /tmp/pgsodium

# Копирование getkey скрипта
COPY ./pgsodium_getkey /usr/share/postgresql/15/extension/pgsodium_getkey
RUN chown postgres:postgres /usr/share/postgresql/15/extension/pgsodium_getkey
RUN chmod 400 /usr/share/postgresql/15/extension/pgsodium_getkey

# Копирование скрипта для автоматического создания расширения
COPY ./docker/postgres/init-pgsodium.sql /docker-entrypoint-initdb.d/