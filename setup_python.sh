#!/bin/bash

# Script de configuração do ambiente Python para CocoIndex
# Compatível com placas gráficas AMD (instala PyTorch CPU)

set -e  # Parar em caso de erro

echo "🚀 Configurando ambiente Python para CocoIndex..."

# Verificar se Python 3.11+ está disponível
if ! command -v python3.11 &> /dev/null; then
    echo "❌ Python 3.11 não encontrado. Por favor, instale o Python 3.11+"
    exit 1
fi

echo "✅ Python 3.11 encontrado"

# Criar ambiente virtual se não existir
if [ ! -d "venv" ]; then
    echo "📦 Criando ambiente virtual..."
    python3.11 -m venv venv
else
    echo "✅ Ambiente virtual já existe"
fi

# Ativar ambiente virtual
echo "🔧 Ativando ambiente virtual..."
source venv/bin/activate

# Atualizar pip
echo "⬆️ Atualizando pip..."
pip install --upgrade pip

# Instalar PyTorch para CPU (compatível com AMD)
echo "🧠 Instalando PyTorch para CPU (compatível com placas AMD)..."
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu

# Instalar sentence-transformers
echo "🤖 Instalando sentence-transformers..."
pip install sentence-transformers

# Instalar cocoindex
echo "📊 Instalando cocoindex..."
pip install cocoindex

# Instalar dependências adicionais
echo "📚 Instalando dependências adicionais..."
pip install psycopg2-binary python-dotenv

# Gerar requirements.txt
echo "📝 Gerando requirements.txt..."
pip freeze > requirements.txt

echo ""
echo "✅ Configuração concluída com sucesso!"
echo ""
echo "🎯 Próximos passos:"
echo "1. Ativar o ambiente virtual: source venv/bin/activate"
echo "2. Iniciar o PostgreSQL: docker-compose up -d"
echo "3. Executar o processamento: cocoindex update main.py"
echo ""
echo "🐋 Para verificar o banco de dados:"
echo "   docker-compose ps"
echo "   docker exec -it cocoindex-postgres psql -U cocoindex -d cocoindex"
