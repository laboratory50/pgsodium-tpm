#!/bin/bash

HANDLE=${1:-0x81000000}

if ! tpm2_readpublic -c "$HANDLE"  > /dev/null 2>&1; then
    echo "Ключ не найден. Генерируем новый..."
    openssl rand 32 > /tmp/root.key
    tpm2_createprimary -C o -c /tmp/primary.ctx
    tpm2_create -C /tmp/primary.ctx -i /tmp/root.key -u /tmp/key.pub -r /tmp/key.priv -c /tmp/key.ctx
    tpm2_evictcontrol -C o -c /tmp/key.ctx "$HANDLE"
    rm /tmp/root.key /tmp/primary.ctx /tmp/key.pub /tmp/key.priv /tmp/key.ctx
    echo "Ключ успешно сохранен в TPM"
else
    echo "Ключ уже присутствует в TPM."
fi