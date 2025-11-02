# ⚡ Execução Rápida

Para executar este projeto em uma nova máquina:

## 🚀 Instalação Rápida (1 comando)
```bash
./setup_python.sh && ./run.sh
```

## 📋 Passo a Passo

### 1. Configurar Python
```bash
./setup_python.sh
```

### 2. Executar Projeto
```bash
./run.sh
```

## 🔧 Comandos Manuais

### Configuração manual:
```bash
# 1. Criar ambiente virtual
python3.11 -m venv venv
source venv/bin/activate

# 2. Instalar PyTorch CPU (compatível AMD)
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu

# 3. Instalar dependências
pip install -r requirements.txt

# 4. Iniciar PostgreSQL
docker-compose up -d

# 5. Executar processamento
cocoindex update main.py
```

## 🗄️ Verificar Resultados
```bash
# Conectar ao banco
docker exec -it cocoindex-postgres psql -U cocoindex -d cocoindex

# Ver quantos chunks foram processados
SELECT COUNT(*) FROM "TextEmbeddingQuickStart__doc_embeddings";

# Ver alguns exemplos
SELECT filename, text FROM "TextEmbeddingQuickStart__doc_embeddings" LIMIT 3;
```

## 🛑 Parar Serviços
```bash
docker-compose down
```
