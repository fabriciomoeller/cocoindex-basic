# CocoIndex Text Embedding Project

Este projeto demonstra como usar o CocoIndex para criar embeddings de texto a partir de arquivos Markdown e armazená-los em um banco de dados PostgreSQL com busca vetorial.

## 📋 Pré-requisitos

- Python 3.11+
- Docker e Docker Compose
- Git

## 🚀 Configuração e Execução

### 1. Clone o repositório
```bash
git clone <seu-repositorio>
cd cocoindex-basic
```

### 2. Configure o ambiente Python

#### Opção A: Usando o script de configuração
```bash
chmod +x setup_python.sh
./setup_python.sh
```

#### Opção B: Configuração manual
```bash
# Criar ambiente virtual
python3.11 -m venv venv

# Ativar ambiente virtual
# No Linux/Mac:
source venv/bin/activate
# No Windows:
# venv\Scripts\activate

# Atualizar pip
pip install --upgrade pip

# Instalar PyTorch para CPU (compatível com placas AMD)
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu

# Instalar dependências
pip install -r requirements.txt
```

### 3. Configure o banco de dados PostgreSQL

```bash
# Iniciar o PostgreSQL com pgvector
docker-compose up -d

# Verificar se o banco está funcionando
docker-compose ps
```

### 4. Configure as variáveis de ambiente

O arquivo `.env` já está configurado com:
```
COCOINDEX_DATABASE_URL=postgres://cocoindex:cocoindex@localhost:5439/cocoindex
```

### 5. Execute o processamento

```bash
# Ativar ambiente virtual se não estiver ativo
source venv/bin/activate

# Executar o CocoIndex
cocoindex update main.py
```

## 📁 Estrutura do Projeto

```
.
├── main.py                 # Script principal do CocoIndex
├── docker-compose.yaml     # Configuração do PostgreSQL
├── .env                    # Variáveis de ambiente
├── requirements.txt        # Dependências Python
├── setup_python.sh        # Script de configuração
├── markdown_files/         # Arquivos Markdown para processamento
│   ├── API_Manufatura_Novo_Modelo.md
│   ├── API_Manufatura_Requisitos_Escopo.md
│   └── API_Manufatura_Requisitos_Escopo copy.md
└── README.md              # Este arquivo
```

## 🔧 Como Funciona

1. **Leitura de Arquivos**: O CocoIndex lê todos os arquivos Markdown da pasta `markdown_files/`
2. **Divisão em Chunks**: Cada documento é dividido em pedaços de 300 caracteres com sobreposição de 100
3. **Geração de Embeddings**: Cada chunk é transformado em um vetor usando o modelo `sentence-transformers/all-MiniLM-L6-v2`
4. **Armazenamento**: Os embeddings são armazenados no PostgreSQL com suporte a busca vetorial

## 🗄️ Banco de Dados

O projeto usa PostgreSQL com a extensão pgvector para armazenar embeddings vetoriais:

- **Host**: localhost
- **Porta**: 5439
- **Banco**: cocoindex
- **Usuário**: cocoindex
- **Senha**: cocoindex

### Tabelas criadas:
- `cocoindex_setup_metadata`: Metadados do CocoIndex
- `TextEmbeddingQuickStart__cocoindex_tracking`: Rastreamento de processamento
- `TextEmbeddingQuickStart__doc_embeddings`: Embeddings dos documentos

## 🔍 Consultando os Dados

Você pode conectar ao banco para ver os dados processados:

```bash
# Conectar ao PostgreSQL
docker exec -it cocoindex-postgres psql -U cocoindex -d cocoindex

# Ver tabelas
\dt

# Ver embeddings
SELECT filename, text, embedding FROM "TextEmbeddingQuickStart__doc_embeddings" LIMIT 5;
```

## 🛠️ Troubleshooting

### Erro de dependências CUDA
Se você tiver uma placa gráfica AMD (como RX 6600), certifique-se de instalar o PyTorch para CPU:
```bash
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu
```

### Erro de conexão com banco
Verifique se o PostgreSQL está rodando:
```bash
docker-compose ps
docker-compose logs postgres
```

### Erro de sentence-transformers
Instale manualmente:
```bash
pip install sentence-transformers
```

## 📦 Dependências Principais

- `cocoindex`: Framework para processamento de embeddings
- `sentence-transformers`: Geração de embeddings de texto
- `torch`: PyTorch (versão CPU)
- `psycopg2-binary`: Conector PostgreSQL
- `python-dotenv`: Carregamento de variáveis de ambiente

## 🚀 Próximos Passos

1. **Busca Semântica**: Implementar busca por similaridade nos embeddings
2. **API**: Criar uma API REST para consultas
3. **Interface Web**: Desenvolver uma interface para busca
4. **Novos Modelos**: Testar outros modelos de embedding
5. **Otimização**: Melhorar performance com índices vetoriais

## 📝 Licença

Este projeto é para fins educacionais e demonstrativos.

## 🤝 Contribuições

Sinta-se à vontade para fazer fork, abrir issues ou enviar pull requests!
