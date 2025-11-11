#!/bin/bash
# scripts/verify-dns.sh

DOMAIN="telitorrhh.com"

echo "🔍 Verificando configuración DNS..."

echo "1. Name Servers:"
dig NS $DOMAIN +short

echo "2. Registro A:"
dig A $DOMAIN +short

echo "3. Registro A (www):"
dig A www.$DOMAIN +short

echo "4. Tiempo de respuesta:"
time curl -s -o /dev/null -w "HTTPS: %{http_code}\n" https://$DOMAIN

echo "✅ Verificación DNS completada"