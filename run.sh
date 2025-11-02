#!/bin/bash

# Script de execução rápida do CocoIndex
# Execute: ./run.sh

set -e

echo "🚀 Iniciando CocoIndex Text Embedding Project..."

# Verificar se Docker está rodando
if ! docker info >/dev/null 2>&1; then
    echo "❌ Docker não está rodando. Por favor, inicie o Docker primeiro."
    exit 1
fi

# Iniciar PostgreSQL
echo "🐘 Iniciando PostgreSQL com pgvector..."
docker-compose up -d

# Aguardar o banco ficar pronto
echo "⏳ Aguardando PostgreSQL ficar pronto..."
timeout=30
while ! docker exec cocoindex-postgres pg_isready -U cocoindex -d cocoindex >/dev/null 2>&1; do
    timeout=$((timeout - 1))
    if [ $timeout -eq 0 ]; then
        echo "❌ Timeout aguardando PostgreSQL. Verifique os logs: docker-compose logs postgres"
        exit 1
    fi
    sleep 1
done

echo "✅ PostgreSQL está pronto!"

# Verificar se ambiente virtual existe
if [ ! -d "venv" ]; then
    echo "❌ Ambiente virtual não encontrado. Execute primeiro: ./setup_python.sh"
    exit 1
fi

# Ativar ambiente virtual
echo "🔧 Ativando ambiente virtual..."
source venv/bin/activate

# Verificar se cocoindex está instalado
if ! command -v cocoindex >/dev/null 2>&1; then
    echo "❌ CocoIndex não está instalado. Execute primeiro: ./setup_python.sh"
    exit 1
fi

# Executar processamento
echo "📊 Executando processamento de embeddings..."
cocoindex update main.py

echo ""
echo "✅ Processamento concluído com sucesso!"
echo ""
echo "🔍 Para consultar os dados:"
echo "   docker exec -it cocoindex-postgres psql -U cocoindex -d cocoindex"
echo ""
echo "📊 Para ver estatísticas:"
echo '   SELECT COUNT(*) as total_chunks FROM "TextEmbeddingQuickStart__doc_embeddings";'
echo ""
echo "🛑 Para parar o PostgreSQL:"
echo "   docker-compose down"
