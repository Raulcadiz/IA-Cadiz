#!/bin/bash

echo "🎭 ═══════════════════════════════════════════════════════════════════"
echo "    ¡¡¡ CONFIGURANDO CARNAVALITO SUPREMO !!!"
echo "    El chat más gaditano de toda Cái"
echo "🎭 ═══════════════════════════════════════════════════════════════════"

# Verificar Node.js
echo "🔍 Verificando Node.js..."
if ! command -v node &> /dev/null; then
    echo "❌ Node.js no está instalado"
    echo "📦 Instálalo desde: https://nodejs.org/"
    exit 1
fi

NODE_VERSION=$(node --version)
echo "✅ Node.js encontrado: $NODE_VERSION"

# Configurar entorno
echo "⚙️ Configurando variables de entorno..."
if [ ! -f .env ]; then
    cp .env.example .env
    echo "✅ Archivo .env creado"
else
    echo "ℹ️ Archivo .env ya existe"
fi

# Instalar dependencias
echo "📦 Instalando dependencias..."
npm install

if [ $? -eq 0 ]; then
    echo "✅ Dependencias instaladas correctamente"
else
    echo "❌ Error instalando dependencias"
    exit 1
fi

# Crear directorios
echo "📁 Creando directorios necesarios..."
mkdir -p logs data/temp config/backups

echo "🎭 ═══════════════════════════════════════════════════════════════════"
echo "    ✅ ¡¡¡ CARNAVALITO SUPREMO CONFIGURADO !!!"
echo ""
echo "🚀 Para iniciar: npm start"
echo "🌐 URL: http://localhost:3001"
echo ""
echo "🎪 Características:"
echo "   ✅ Chat gaditano con IA"
echo "   ✅ Voces Jorge y Pablo"
echo "   ✅ Efectos del carnaval"
echo "   ✅ Diccionario gaditano"
echo "   ✅ Recitar y cantar"
echo ""
echo "🎭 ¡¡¡ VIVA ER CARNAVAL DE CÁI !!!"
echo "🎭 ═══════════════════════════════════════════════════════════════════"
