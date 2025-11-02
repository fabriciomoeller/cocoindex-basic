# Documento de Requisitos e Escopo - APIs do Módulo Manufatura

## 1. Visão Geral

Este documento define os requisitos e especificações para as APIs do módulo de manufatura do sistema M3 MRPII. O módulo está estruturado em duas principais áreas: **Elementos de Manufatura** e **Ordem de Produção**, proporcionando um ambiente completo para gestão da produção industrial.

### 1.1. Arquitetura do Sistema

O sistema utiliza uma arquitetura em camadas baseada em interfaces Pascal/Delphi:
- **Interface (I20)**: Definição dos contratos de negócio
- **Aplicação (A)**: Camada de apresentação e interface com usuário
- **Negócio (H)**: Camada de regras de negócio
- **Dados (L)**: Camada de acesso a dados

## 2. Módulos Principais

### 2.1. M3ElementosManufatura
Responsável pelos elementos fundamentais da manufatura, organizados nas seguintes categorias:

#### Parâmetros Operacionais
- Parâmetros por filial
- Cadastros de calendário
- Cadastros de turnos

#### Engenharia de Produtos
- Linhas de produção
- Recursos de produção
- Ferramentas de produção
- Listas de materiais (BOM - Bill of Materials)
- Roteiros de produção

#### Controle de Qualidade
- Formulários e laudos de qualidade

### 2.2. M3OrdemProducaoManufatura
Gerencia o ciclo de vida das ordens de produção:
- Documentos de ordem de produção
- Apontamentos de produção
- Baixa de matéria-prima
- Baixa de produtos fabricados
- Controle de horas trabalhadas

## 3. Especificações das APIs

### 3.1. APIs de Elementos de Manufatura (M3ElementosManufatura)

#### 3.1.1. APIs de Parâmetros Operacionais

##### 3.1.1.1. API de Parâmetros por Filial

**Endpoint Base:** `/api/v1/manufatura/parametros-filial`

**Interface:** `I20ParamFilialManufatura`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/operacional/parametros-filial
GET /api/v1/manufatura/operacional/parametros-filial/{id}
POST /api/v1/manufatura/operacional/parametros-filial
PUT /api/v1/manufatura/operacional/parametros-filial/{id}
DELETE /api/v1/manufatura/operacional/parametros-filial/{id}
GET /api/v1/manufatura/operacional/parametros-filial/por-filial/{idFilial}
```

**Exemplo de Request (POST):**
```json
{
  "filial": {
    "id": 1,
    "codigo": "FIL001"
  },
  "controleEstoque": true,
  "controleQualidade": true,
  "sequencialOrdemProducao": "ANUAL",
  "validarDisponibilidadeMaterial": true,
  "permitirApontamentoRetroativo": false,
  "diasLimiteApontamentoRetroativo": 7,
  "configuracoes": {
    "calcularCustoAutomatico": true,
    "integrarModuloEstoque": true,
    "notificarAtrasoProducao": true
  }
}
```

##### 3.1.1.2. API de Calendário de Produção

**Endpoint Base:** `/api/v1/manufatura/operacional/calendarios`

**Interface:** `I20CadastroCalendario`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/operacional/calendarios
GET /api/v1/manufatura/operacional/calendarios/{id}
POST /api/v1/manufatura/operacional/calendarios
PUT /api/v1/manufatura/operacional/calendarios/{id}
DELETE /api/v1/manufatura/operacional/calendarios/{id}
GET /api/v1/manufatura/operacional/calendarios/{id}/dias
GET /api/v1/manufatura/operacional/calendarios/{id}/feriados
GET /api/v1/manufatura/operacional/calendarios/{id}/turnos
```

**Exemplo de Request (POST):**
```json
{
  "codigo": "CAL2024",
  "descricao": "Calendário de Produção 2024",
  "anoBase": 2024,
  "padrao": true,
  "configuracoes": {
    "diasTrabalhados": ["segunda", "terca", "quarta", "quinta", "sexta"],
    "horasTrabalhadasDia": 8.0,
    "intervalos": [
      {
        "inicio": "12:00",
        "fim": "13:00",
        "tipo": "ALMOCO"
      }
    ]
  }
}
```

##### 3.1.1.3. API de Turnos de Produção

**Endpoint Base:** `/api/v1/manufatura/operacional/turnos`

**Interface:** `I20CadastroTurno`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/operacional/turnos
GET /api/v1/manufatura/operacional/turnos/{id}
POST /api/v1/manufatura/operacional/turnos
PUT /api/v1/manufatura/operacional/turnos/{id}
DELETE /api/v1/manufatura/operacional/turnos/{id}
GET /api/v1/manufatura/operacional/turnos/{id}/periodos
```

**Exemplo de Request (POST):**
```json
{
  "codigo": "TURNO1",
  "descricao": "Primeiro Turno",
  "ativo": true,
  "horaInicio": "06:00:00",
  "horaFim": "14:00:00",
  "intervalos": [
    {
      "nome": "Café da Manhã",
      "horaInicio": "09:00:00",
      "horaFim": "09:15:00",
      "remunerado": true
    },
    {
      "nome": "Almoço",
      "horaInicio": "12:00:00", 
      "horaFim": "13:00:00",
      "remunerado": false
    }
  ],
  "diasSemana": ["segunda", "terca", "quarta", "quinta", "sexta"]
}
```

#### 3.1.2. APIs de Engenharia de Produtos

##### 3.1.2.1. API de Família Produto Papel Manufatura

**Endpoint Base:** `/api/v1/manufatura/engenharia/familias-papel`

**Interface:** `I20FamProdPapelManufatura`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/engenharia/familias-papel
GET /api/v1/manufatura/engenharia/familias-papel/{id}
POST /api/v1/manufatura/engenharia/familias-papel
PUT /api/v1/manufatura/engenharia/familias-papel/{id}
DELETE /api/v1/manufatura/engenharia/familias-papel/{id}
POST /api/v1/manufatura/engenharia/familias-papel/{id}/publicar
POST /api/v1/manufatura/engenharia/familias-papel/{id}/replicar
```

**Métodos Específicos:**
- `Publicar()`
- `ReplicarContaGrupoFiliais(aIDFFilialOrigem: Integer; aListaFiliais: string; aListaFilialDest: string; aListaGrupoDest: string; aReplicarUtilizandoSomenteDestino: Boolean)`

##### 3.1.2.2. API de Produto Papel Manufatura

**Endpoint Base:** `/api/v1/manufatura/engenharia/produtos-papel`

**Interface:** `I20ProdutoPapelManufatura`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/engenharia/produtos-papel
GET /api/v1/manufatura/engenharia/produtos-papel/{id}
POST /api/v1/manufatura/engenharia/produtos-papel
PUT /api/v1/manufatura/engenharia/produtos-papel/{id}
DELETE /api/v1/manufatura/engenharia/produtos-papel/{id}
GET /api/v1/manufatura/engenharia/produtos-papel/{id}/configuracoes
```

**Exemplo de Request (POST):**
```json
{
  "produto": {
    "id": 456,
    "codigo": "PROD001"
  },
  "papel": "FABRICADO",
  "linhaProducao": {
    "id": 123,
    "codigo": "LINHA01"
  },
  "roteiroProducao": {
    "id": 789,
    "codigo": "ROT001"
  },
  "listaMateriais": {
    "id": 101,
    "codigo": "BOM001"
  },
  "parametros": {
    "loteMinimo": 100.0,
    "loteMaximo": 1000.0,
    "tempoVida": 30,
    "controleQualidade": true
  }
}
```

##### 3.1.2.3. API de Linhas de Produção

**Endpoint Base:** `/api/v1/manufatura/engenharia/linhas-producao`

**Interface:** `I20LinhaProducao`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/engenharia/linhas-producao
GET /api/v1/manufatura/engenharia/linhas-producao/{id}
POST /api/v1/manufatura/engenharia/linhas-producao
PUT /api/v1/manufatura/engenharia/linhas-producao/{id}
DELETE /api/v1/manufatura/engenharia/linhas-producao/{id}
GET /api/v1/manufatura/engenharia/linhas-producao/{id}/produtos
GET /api/v1/manufatura/engenharia/linhas-producao/{id}/recursos
GET /api/v1/manufatura/engenharia/linhas-producao/{id}/capacidade-disponivel
```

**Exemplo de Request (POST):**
```json
{
  "codigo": "LINHA01",
  "descricao": "Linha de Produção Principal",
  "ativo": true,
  "filial": {
    "id": 1,
    "codigo": "FIL001"
  },
  "tipo": "SEQUENCIAL",
  "capacidadeMaxima": 2000.0,
  "velocidadeMedia": 100.0,
  "unidadeTempo": "HORA",
  "centrosCusto": [
    {
      "id": 123,
      "codigo": "CC001",
      "sequencia": 1
    },
    {
      "id": 124,
      "codigo": "CC002", 
      "sequencia": 2
    }
  ],
  "produtos": [
    {
      "id": 456,
      "codigo": "PROD001",
      "capacidadeHora": 50.0
    }
  ]
}
```

**Exemplo de Response:**
```json
{
  "id": 789,
  "codigo": "LINHA01",
  "descricao": "Linha de Produção Principal",
  "ativo": true,
  "filial": {
    "id": 1,
    "codigo": "FIL001",
    "descricao": "Filial Principal"
  },
  "tipo": "SEQUENCIAL",
  "capacidadeMaxima": 2000.0,
  "velocidadeMedia": 100.0,
  "unidadeTempo": "HORA",
  "centrosCusto": [
    {
      "id": 123,
      "codigo": "CC001",
      "descricao": "Centro de Custo 1",
      "sequencia": 1
    }
  ],
  "produtos": [
    {
      "id": 456,
      "codigo": "PROD001",
      "descricao": "Produto A",
      "capacidadeHora": 50.0
    }
  ],
  "dataCriacao": "2024-10-21T10:30:00Z",
  "dataAlteracao": "2024-10-21T10:30:00Z"
}
```

##### 3.1.2.4. API de Recursos de Produção

**Endpoint Base:** `/api/v1/manufatura/engenharia/recursos`

**Interface:** `I20RecursoProducao`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/engenharia/recursos
GET /api/v1/manufatura/engenharia/recursos/{id}
POST /api/v1/manufatura/engenharia/recursos
PUT /api/v1/manufatura/engenharia/recursos/{id}
DELETE /api/v1/manufatura/engenharia/recursos/{id}
GET /api/v1/manufatura/engenharia/recursos/consultar
GET /api/v1/manufatura/engenharia/recursos/{id}/disponibilidade
GET /api/v1/manufatura/engenharia/recursos/{id}/manutencoes
```

**Exemplo de Request (POST):**
```json
{
  "codigo": "REC001",
  "descricao": "Máquina de Corte CNC",
  "tipo": "MAQUINA",
  "ativo": true,
  "capacidadeMaxima": 100.0,
  "unidadeCapacidade": "PECAS_HORA",
  "custoHora": 75.0,
  "tempoSetup": 30.0,
  "eficienciaMedia": 90.0,
  "especificacoes": {
    "marca": "HAAS",
    "modelo": "VF-2SS",
    "anoFabricacao": 2020,
    "potencia": "15HP"
  }
}
```

**Métodos Específicos:**
- `RetornaRecursos(): OleVariant`

##### 3.1.2.5. API de Ferramentas de Produção

**Endpoint Base:** `/api/v1/manufatura/engenharia/ferramentas`

**Interface:** `I20FerramentaProducao`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/engenharia/ferramentas
GET /api/v1/manufatura/engenharia/ferramentas/{id}
POST /api/v1/manufatura/engenharia/ferramentas
PUT /api/v1/manufatura/engenharia/ferramentas/{id}
DELETE /api/v1/manufatura/engenharia/ferramentas/{id}
GET /api/v1/manufatura/engenharia/ferramentas/{id}/vida-util
GET /api/v1/manufatura/engenharia/ferramentas/por-operacao/{idOperacao}
```

**Exemplo de Request (POST):**
```json
{
  "codigo": "FERR001",
  "descricao": "Fresa de Topo 10mm",
  "tipo": "FERRAMENTA_CORTE",
  "ativo": true,
  "fabricante": "SANDVIK",
  "modelo": "R390-11T308M-PL",
  "vidaUtil": 240.0,
  "unidadeVida": "MINUTOS",
  "custoUnitario": 85.50,
  "operacoes": [
    {
      "id": 123,
      "codigo": "OP010",
      "tempoTroca": 5.0
    }
  ],
  "recursos": [
    {
      "id": 456,
      "codigo": "REC001"
    }
  ]
}
```

##### 3.1.2.6. API de Lista de Materiais (BOM)

**Endpoint Base:** `/api/v1/manufatura/engenharia/listas-materiais`

**Interface:** `I20ListaMateriaisProduto`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/engenharia/listas-materiais
GET /api/v1/manufatura/engenharia/listas-materiais/{id}
POST /api/v1/manufatura/engenharia/listas-materiais
PUT /api/v1/manufatura/engenharia/listas-materiais/{id}
DELETE /api/v1/manufatura/engenharia/listas-materiais/{id}
POST /api/v1/manufatura/engenharia/listas-materiais/{id}/clonar
GET /api/v1/manufatura/engenharia/listas-materiais/{id}/itens
POST /api/v1/manufatura/engenharia/listas-materiais/{id}/explosao
```

**Exemplo de Request (POST):**
```json
{
  "codigo": "BOM001", 
  "descricao": "Lista de Materiais Produto A",
  "produto": {
    "id": 456,
    "codigo": "PROD001"
  },
  "versao": "1.0",
  "padrao": true,
  "ativo": true,
  "itens": [
    {
      "item": 1,
      "produto": {
        "id": 789,
        "codigo": "MAT001",
        "descricao": "Matéria Prima A"
      },
      "quantidade": 2.5,
      "unidade": "KG",
      "perda": 5.0,
      "operacao": 10,
      "opcional": false
    }
  ]
}
```

**Métodos Específicos:**
- `Clonar(aIDLista: Integer): Integer`
- `ExisteListaPadrao(aIDF_Produto, aIDLista: Integer): Boolean`
- `DesmarcaPadraoLista(aIDF_Produto: Integer): Boolean`

##### 3.1.2.7. API de Roteiro de Produção

**Endpoint Base:** `/api/v1/manufatura/engenharia/roteiros`

**Interface:** `I20RoteiroProducao`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/engenharia/roteiros
GET /api/v1/manufatura/engenharia/roteiros/{id}
POST /api/v1/manufatura/engenharia/roteiros
PUT /api/v1/manufatura/engenharia/roteiros/{id}
DELETE /api/v1/manufatura/engenharia/roteiros/{id}
POST /api/v1/manufatura/engenharia/roteiros/{id}/clonar
PUT /api/v1/manufatura/engenharia/roteiros/{id}/marcar-padrao
GET /api/v1/manufatura/engenharia/roteiros/{id}/operacoes
```

**Exemplo de Request (POST):**
```json
{
  "codigo": "ROT001",
  "descricao": "Roteiro de Produção Padrão",
  "produto": {
    "id": 456,
    "codigo": "PROD001"
  },
  "versao": "1.0",
  "padrao": true,
  "ativo": true,
  "operacoes": [
    {
      "sequencia": 10,
      "operacao": {
        "id": 123,
        "codigo": "OP010",
        "descricao": "Preparação"
      },
      "tempoSetup": 30.0,
      "tempoExecucao": 15.0,
      "recursos": [
        {
          "id": 456,
          "codigo": "MAQ001",
          "quantidade": 1
        }
      ]
    }
  ]
}
```

**Métodos Específicos:**
- `Clonar(aIDRoteiro: Integer): Integer`
- `ExisteRoteiroPadrao(aIDF_Produto, aIDRoteiro, aIDF_Filial: Integer): Boolean`
- `DesmarcaPadraoRoteiro(aIDF_Produto, aIDF_Filial: Integer): Boolean`
```

### 3.2. APIs de Ordem de Produção (M3OrdemProducaoManufatura)

#### 3.2.1. APIs de Documentos de Ordem de Produção

##### 3.2.1.1. API de Documento de Ordem de Produção

**Endpoint Base:** `/api/v1/manufatura/controle-producao/ordens-producao`

**Interface:** `I20DoctoOrdProducaoManufatura`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/controle-producao/ordens-producao
GET /api/v1/manufatura/controle-producao/ordens-producao/{id}
POST /api/v1/manufatura/controle-producao/ordens-producao
PUT /api/v1/manufatura/controle-producao/ordens-producao/{id}
DELETE /api/v1/manufatura/controle-producao/ordens-producao/{id}
POST /api/v1/manufatura/controle-producao/ordens-producao/{id}/publicar
GET /api/v1/manufatura/controle-producao/ordens-producao/{id}/sequencia
PUT /api/v1/manufatura/controle-producao/ordens-producao/{id}/situacao
GET /api/v1/manufatura/controle-producao/ordens-producao/{id}/situacao
```

#### 3.2.2. APIs de Apontamentos de Produção

##### 3.2.2.1. API de Apontamento de Ordem de Produção

**Endpoint Base:** `/api/v1/manufatura/controle-producao/apontamentos`

**Interface:** `I20ApontamentoOrdemProducao`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/controle-producao/apontamentos
GET /api/v1/manufatura/controle-producao/apontamentos/{id}
POST /api/v1/manufatura/controle-producao/apontamentos
PUT /api/v1/manufatura/controle-producao/apontamentos/{id}
DELETE /api/v1/manufatura/controle-producao/apontamentos/{id}
POST /api/v1/manufatura/controle-producao/apontamentos/{id}/liberar
GET /api/v1/manufatura/controle-producao/apontamentos/por-ordem/{idOrdem}
```

**Exemplo de Request (POST):**

```json
{
  "ordemProducao": {
    "id": 12345,
    "numero": "OP-2024-001"
  },
  "operacao": {
    "id": 10,
    "sequencia": 10,
    "codigo": "OP010"
  },
  "dataHoraInicio": "2024-01-15T08:00:00",
  "dataHoraFim": "2024-01-15T16:00:00",
  "quantidadeProduzida": 100.0,
  "quantidadeRejeitada": 2.0,
  "observacoes": "Produção normal",
  "operador": {
    "id": 456,
    "nome": "João Silva"
  },
  "recursos": [
    {
      "id": 789,
      "codigo": "MAQ001",
      "tempoSetup": 30.0,
      "tempoProducao": 450.0
    }
  ]
}
```

**Métodos Específicos:**
- `LiberarApontamento(aIDApontamento: Integer): Boolean`
- `ValidarApontamento(aIDApontamento: Integer): Boolean`
- `CalcularTempoTotal(aDataInicio, aDataFim: TDateTime): Double`

##### 3.2.2.2. API de Apontamento de Baixa de Matéria-Prima

**Endpoint Base:** `/api/v1/manufatura/controle-producao/apontamentos-baixa-materia-prima`

**Interface:** `I20ApontamentoBaixaMateriaPrima`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/controle-producao/apontamentos-baixa-materia-prima
GET /api/v1/manufatura/controle-producao/apontamentos-baixa-materia-prima/{id}
POST /api/v1/manufatura/controle-producao/apontamentos-baixa-materia-prima
PUT /api/v1/manufatura/controle-producao/apontamentos-baixa-materia-prima/{id}
DELETE /api/v1/manufatura/controle-producao/apontamentos-baixa-materia-prima/{id}
GET /api/v1/manufatura/controle-producao/apontamentos-baixa-materia-prima/por-ordem/{idOrdem}
```

##### 3.2.2.3. API de Apontamento de Baixa de Produto Fabricado

**Endpoint Base:** `/api/v1/manufatura/controle-producao/apontamentos-baixa-produto-fabricado`

**Interface:** `I20ApontamentoBaixaProdFabricado`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/controle-producao/apontamentos-baixa-produto-fabricado
GET /api/v1/manufatura/controle-producao/apontamentos-baixa-produto-fabricado/{id}
POST /api/v1/manufatura/controle-producao/apontamentos-baixa-produto-fabricado
PUT /api/v1/manufatura/controle-producao/apontamentos-baixa-produto-fabricado/{id}
DELETE /api/v1/manufatura/controle-producao/apontamentos-baixa-produto-fabricado/{id}
GET /api/v1/manufatura/controle-producao/apontamentos-baixa-produto-fabricado/por-ordem/{idOrdem}
```

##### 3.2.2.4. API de Apontamento de Horas Trabalhadas

**Endpoint Base:** `/api/v1/manufatura/controle-producao/apontamentos-horas-trabalhadas`

**Interface:** `I20ApontamentoHorasTrabalhadas`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/controle-producao/apontamentos-horas-trabalhadas
GET /api/v1/manufatura/controle-producao/apontamentos-horas-trabalhadas/{id}
POST /api/v1/manufatura/controle-producao/apontamentos-horas-trabalhadas
PUT /api/v1/manufatura/controle-producao/apontamentos-horas-trabalhadas/{id}
DELETE /api/v1/manufatura/controle-producao/apontamentos-horas-trabalhadas/{id}
GET /api/v1/manufatura/controle-producao/apontamentos-horas-trabalhadas/por-operador/{idOperador}
GET /api/v1/manufatura/controle-producao/apontamentos-horas-trabalhadas/por-periodo
```

#### 3.2.3. APIs de Integração e Parâmetros

##### 3.2.3.1. API de Integração de Ordem de Produção

**Endpoint Base:** `/api/v1/manufatura/controle-producao/integracoes`

**Interface:** `I20IntegracaoOrdProdManuf`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/controle-producao/integracoes
POST /api/v1/manufatura/controle-producao/integracoes/sincronizar
GET /api/v1/manufatura/controle-producao/integracoes/status
```

##### 3.2.3.2. API de Parâmetros de Tipo de Documento

**Endpoint Base:** `/api/v1/manufatura/controle-producao/parametros-tipo-documento`

**Interface:** `I20ParamTpDoctoMnf`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/controle-producao/parametros-tipo-documento
GET /api/v1/manufatura/controle-producao/parametros-tipo-documento/{id}
POST /api/v1/manufatura/controle-producao/parametros-tipo-documento
PUT /api/v1/manufatura/controle-producao/parametros-tipo-documento/{id}
DELETE /api/v1/manufatura/controle-producao/parametros-tipo-documento/{id}
```

## 4. Códigos de Status HTTP

### 4.1. Códigos de Sucesso
- **200 OK**: Operação realizada com sucesso
- **201 Created**: Recurso criado com sucesso
- **204 No Content**: Operação realizada sem retorno de dados

```http
GET /api/v1/manufatura/engenharia/listas-materiais
GET /api/v1/manufatura/engenharia/listas-materiais/{id}
POST /api/v1/manufatura/engenharia/listas-materiais
PUT /api/v1/manufatura/engenharia/listas-materiais/{id}
DELETE /api/v1/manufatura/engenharia/listas-materiais/{id}
POST /api/v1/manufatura/engenharia/listas-materiais/{id}/clonar
GET /api/v1/manufatura/engenharia/listas-materiais/{id}/itens
POST /api/v1/manufatura/engenharia/listas-materiais/{id}/explosao
```

**Exemplo de Request (POST):**
```json
{
  "codigo": "BOM001", 
  "descricao": "Lista de Materiais Produto A",
  "produto": {
    "id": 456,
    "codigo": "PROD001"
  },
  "versao": "1.0",
  "padrao": true,
  "ativo": true,
  "itens": [
    {
      "item": 1,
      "produto": {
        "id": 789,
        "codigo": "MAT001",
        "descricao": "Matéria Prima A"
      },
      "quantidade": 2.5,
      "unidade": "KG",
      "perda": 5.0,
      "operacao": 10,
      "opcional": false
    }
  ]
}
```

**Métodos Específicos:**
- `Clonar(aIDLista: Integer): Integer`
- `ExisteListaPadrao(aIDF_Produto, aIDLista: Integer): Boolean`
- `DesmarcaPadraoLista(aIDF_Produto: Integer): Boolean`

##### 3.1.1.3. API de Produto Papel Manufatura

**Endpoint Base:** `/api/v1/manufatura/engenharia/produtos-papel`

**Interface:** `I20ProdutoPapelManufatura`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/engenharia/produtos-papel
GET /api/v1/manufatura/engenharia/produtos-papel/{id}
POST /api/v1/manufatura/engenharia/produtos-papel
PUT /api/v1/manufatura/engenharia/produtos-papel/{id}
DELETE /api/v1/manufatura/engenharia/produtos-papel/{id}
GET /api/v1/manufatura/engenharia/produtos-papel/{id}/configuracoes
```

**Exemplo de Request (POST):**
```json
{
  "produto": {
    "id": 456,
    "codigo": "PROD001"
  },
  "papel": "FABRICADO",
  "linhaProducao": {
    "id": 123,
    "codigo": "LINHA01"
  },
  "roteiroProducao": {
    "id": 789,
    "codigo": "ROT001"
  },
  "listaMateriais": {
    "id": 101,
    "codigo": "BOM001"
  },
  "parametros": {
    "loteMinimo": 100.0,
    "loteMaximo": 1000.0,
    "tempoVida": 30,
    "controleQualidade": true
  }
}
```

##### 3.1.1.4. API de Família Produto Papel Manufatura

**Endpoint Base:** `/api/v1/manufatura/engenharia/familias-papel`

**Interface:** `I20FamProdPapelManufatura`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/engenharia/familias-papel
GET /api/v1/manufatura/engenharia/familias-papel/{id}
POST /api/v1/manufatura/engenharia/familias-papel
PUT /api/v1/manufatura/engenharia/familias-papel/{id}
DELETE /api/v1/manufatura/engenharia/familias-papel/{id}
POST /api/v1/manufatura/engenharia/familias-papel/{id}/publicar
POST /api/v1/manufatura/engenharia/familias-papel/{id}/replicar
```

**Métodos Específicos:**
- `Publicar()`
- `ReplicarContaGrupoFiliais(aIDFFilialOrigem: Integer; aListaFiliais: string; aListaFilialDest: string; aListaGrupoDest: string; aReplicarUtilizandoSomenteDestino: Boolean)`

##### 3.1.1.5. API de Variáveis de Processo

**Endpoint Base:** `/api/v1/manufatura/engenharia/variaveis-processo`

**Interface:** `I20VariavelProcesso`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/engenharia/variaveis-processo
GET /api/v1/manufatura/engenharia/variaveis-processo/{id}
POST /api/v1/manufatura/engenharia/variaveis-processo
PUT /api/v1/manufatura/engenharia/variaveis-processo/{id}
DELETE /api/v1/manufatura/engenharia/variaveis-processo/{id}
GET /api/v1/manufatura/engenharia/variaveis-processo/por-operacao/{idOperacao}
```

##### 3.1.1.6. API de Recursos de Produção

**Endpoint Base:** `/api/v1/manufatura/engenharia/recursos`

**Interface:** `I20RecursoProducao`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/engenharia/recursos
GET /api/v1/manufatura/engenharia/recursos/{id}
POST /api/v1/manufatura/engenharia/recursos
PUT /api/v1/manufatura/engenharia/recursos/{id}
DELETE /api/v1/manufatura/engenharia/recursos/{id}
GET /api/v1/manufatura/engenharia/recursos/consultar
GET /api/v1/manufatura/engenharia/recursos/{id}/disponibilidade
GET /api/v1/manufatura/engenharia/recursos/{id}/manutencoes
```

**Exemplo de Request (POST):**
```json
{
  "codigo": "REC001",
  "descricao": "Máquina de Corte CNC",
  "tipo": "MAQUINA",
  "ativo": true,
  "capacidadeMaxima": 100.0,
  "unidadeCapacidade": "PECAS_HORA",
  "custoHora": 75.0,
  "tempoSetup": 30.0,
  "eficienciaMedia": 90.0,
  "especificacoes": {
    "marca": "HAAS",
    "modelo": "VF-2SS",
    "anoFabricacao": 2020,
    "potencia": "15HP"
  }
}
```

**Métodos Específicos:**
- `RetornaRecursos(): OleVariant`

##### 3.1.1.7. API de Linhas de Produção

**Endpoint Base:** `/api/v1/manufatura/engenharia/linhas-producao`

**Interface:** `I20LinhaProducao`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/engenharia/linhas-producao
GET /api/v1/manufatura/engenharia/linhas-producao/{id}
POST /api/v1/manufatura/engenharia/linhas-producao
PUT /api/v1/manufatura/engenharia/linhas-producao/{id}
DELETE /api/v1/manufatura/engenharia/linhas-producao/{id}
GET /api/v1/manufatura/engenharia/linhas-producao/{id}/produtos
GET /api/v1/manufatura/engenharia/linhas-producao/{id}/recursos
GET /api/v1/manufatura/engenharia/linhas-producao/{id}/capacidade-disponivel
```

**Exemplo de Request (POST):**
```json
{
  "codigo": "LINHA01",
  "descricao": "Linha de Produção Principal",
  "ativo": true,
  "filial": {
    "id": 1,
    "codigo": "FIL001"
  },
  "tipo": "SEQUENCIAL",
  "capacidadeMaxima": 2000.0,
  "velocidadeMedia": 100.0,
  "unidadeTempo": "HORA",
  "centrosCusto": [
    {
      "id": 123,
      "codigo": "CC001",
      "sequencia": 1
    },
    {
      "id": 124,
      "codigo": "CC002", 
      "sequencia": 2
    }
  ],
  "produtos": [
    {
      "id": 456,
      "codigo": "PROD001",
      "capacidadeHora": 50.0
    }
  ]
}
```

**Exemplo de Response:**
```json
{
  "id": 789,
  "codigo": "LINHA01",
  "descricao": "Linha de Produção Principal",
  "ativo": true,
  "filial": {
    "id": 1,
    "codigo": "FIL001",
    "descricao": "Filial Principal"
  },
  "tipo": "SEQUENCIAL",
  "capacidadeMaxima": 2000.0,
  "velocidadeMedia": 100.0,
  "unidadeTempo": "HORA",
  "centrosCusto": [
    {
      "id": 123,
      "codigo": "CC001",
      "descricao": "Centro de Custo 1",
      "sequencia": 1
    }
  ],
  "produtos": [
    {
      "id": 456,
      "codigo": "PROD001",
      "descricao": "Produto A",
      "capacidadeHora": 50.0
    }
  ],
  "dataCriacao": "2024-10-21T10:30:00Z",
  "dataAlteracao": "2024-10-21T10:30:00Z"
}
```

##### 3.1.1.8. API de Ferramentas de Produção

**Endpoint Base:** `/api/v1/manufatura/engenharia/ferramentas`

**Interface:** `I20FerramentaProducao`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/engenharia/ferramentas
GET /api/v1/manufatura/engenharia/ferramentas/{id}
POST /api/v1/manufatura/engenharia/ferramentas
PUT /api/v1/manufatura/engenharia/ferramentas/{id}
DELETE /api/v1/manufatura/engenharia/ferramentas/{id}
GET /api/v1/manufatura/engenharia/ferramentas/{id}/vida-util
GET /api/v1/manufatura/engenharia/ferramentas/por-operacao/{idOperacao}
```

**Exemplo de Request (POST):**
```json
{
  "codigo": "FERR001",
  "descricao": "Fresa de Topo 10mm",
  "tipo": "FERRAMENTA_CORTE",
  "ativo": true,
  "fabricante": "SANDVIK",
  "modelo": "R390-11T308M-PL",
  "vidaUtil": 240.0,
  "unidadeVida": "MINUTOS",
  "custoUnitario": 85.50,
  "operacoes": [
    {
      "id": 123,
      "codigo": "OP010",
      "tempoTroca": 5.0
    }
  ],
  "recursos": [
    {
      "id": 456,
      "codigo": "REC001"
    }
  ]
}
```

#### 3.1.2. APIs de Elementos Operacionais

##### 3.1.2.1. API de Calendário de Produção

**Endpoint Base:** `/api/v1/manufatura/operacional/calendarios`

**Interface:** `I20CadastroCalendario`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/operacional/calendarios
GET /api/v1/manufatura/operacional/calendarios/{id}
POST /api/v1/manufatura/operacional/calendarios
PUT /api/v1/manufatura/operacional/calendarios/{id}
DELETE /api/v1/manufatura/operacional/calendarios/{id}
GET /api/v1/manufatura/operacional/calendarios/{id}/dias
GET /api/v1/manufatura/operacional/calendarios/{id}/feriados
GET /api/v1/manufatura/operacional/calendarios/{id}/turnos
```

**Exemplo de Request (POST):**
```json
{
  "codigo": "CAL2024",
  "descricao": "Calendário de Produção 2024",
  "anoBase": 2024,
  "padrao": true,
  "configuracoes": {
    "diasTrabalhados": ["segunda", "terca", "quarta", "quinta", "sexta"],
    "horasTrabalhadasDia": 8.0,
    "intervalos": [
      {
        "inicio": "12:00",
        "fim": "13:00",
        "tipo": "ALMOCO"
      }
    ]
  }
}
```

##### 3.1.2.2. API de Turnos de Produção

**Endpoint Base:** `/api/v1/manufatura/operacional/turnos`

**Interface:** `I20CadastroTurno`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/operacional/turnos
GET /api/v1/manufatura/operacional/turnos/{id}
POST /api/v1/manufatura/operacional/turnos
PUT /api/v1/manufatura/operacional/turnos/{id}
DELETE /api/v1/manufatura/operacional/turnos/{id}
GET /api/v1/manufatura/operacional/turnos/{id}/periodos
```

**Exemplo de Request (POST):**
```json
{
  "codigo": "TURNO1",
  "descricao": "Primeiro Turno",
  "ativo": true,
  "horaInicio": "06:00:00",
  "horaFim": "14:00:00",
  "intervalos": [
    {
      "nome": "Café da Manhã",
      "horaInicio": "09:00:00",
      "horaFim": "09:15:00",
      "remunerado": true
    },
    {
      "nome": "Almoço",
      "horaInicio": "12:00:00", 
      "horaFim": "13:00:00",
      "remunerado": false
    }
  ],
  "diasSemana": ["segunda", "terca", "quarta", "quinta", "sexta"]
}
```

### 3.2. APIs de Ordem de Produção

#### 3.2.1. API de Documento de Ordem de Produção

**Endpoint Base:** `/api/v1/manufatura/ordens-producao`

**Interface:** `I20DoctoOrdProducaoManufatura`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/ordens-producao
GET /api/v1/manufatura/ordens-producao/{id}
POST /api/v1/manufatura/ordens-producao
PUT /api/v1/manufatura/ordens-producao/{id}
DELETE /api/v1/manufatura/ordens-producao/{id}
POST /api/v1/manufatura/ordens-producao/{id}/publicar
GET /api/v1/manufatura/ordens-producao/{id}/sequencia
PUT /api/v1/manufatura/ordens-producao/{id}/situacao
GET /api/v1/manufatura/ordens-producao/{id}/situacao
```

**Exemplo de Request (POST):**
```json
{
  "numero": "OP202400001",
  "produto": {
    "id": 456,
    "codigo": "PROD001",
    "descricao": "Produto Fabricado A"
  },
  "quantidade": 1000.0,
  "dataInicio": "2024-10-25T08:00:00Z",
  "dataFim": "2024-10-30T18:00:00Z",
  "status": "PLANEJADA",
  "prioridade": "ALTA",
  "roteiro": {
    "id": 789,
    "codigo": "ROT001"
  },
  "listaMateriais": {
    "id": 101,
    "codigo": "LM001"
  }
}
```

**Métodos Específicos:**
- `Publicar()`
- `KConstSeqDoctoOrProdManufatura(): string`

##### Gestão de Situação da Ordem de Produção

A ordem de produção possui um ciclo de vida controlado pelo campo **situacao** que determina quais operações são permitidas:

**Estados Possíveis:**
- **0 - PLANEJADA**: Estado inicial quando a OP é criada
- **1 - FIRME**: OP liberada para produção (permite apontamentos)
- **2 - RESERVADA**: Materiais reservados
- **3 - BAIXADA**: Materiais baixados
- **4 - EM_ANDAMENTO**: Produção iniciada
- **5 - FINALIZADA**: Produção concluída
- **6 - CONCLUIDA**: OP totalmente encerrada

**API para Alteração de Situação:**

```http
PUT /api/v1/manufatura/ordens-producao/{id}/situacao
```

**Exemplo de Request:**
```json
{
  "situacao": "FIRME",
  "observacao": "OP liberada para início da produção",
  "dataAlteracao": "2024-10-21T10:30:00Z",
  "usuarioResponsavel": {
    "id": 123,
    "nome": "Maria Silva"
  }
}
```

**Exemplo de Response:**
```json
{
  "id": 12345,
  "numero": "OP202400001",
  "situacaoAnterior": "PLANEJADA",
  "situacaoAtual": "FIRME",
  "dataAlteracao": "2024-10-21T10:30:00Z",
  "usuarioResponsavel": {
    "id": 123,
    "nome": "Maria Silva"
  },
  "observacao": "OP liberada para início da produção",
  "permiteApontamento": true
}
```

**Consulta de Situação:**

```http
GET /api/v1/manufatura/ordens-producao/{id}/situacao
```

**Exemplo de Response:**
```json
{
  "ordemProducao": {
    "id": 12345,
    "numero": "OP202400001"
  },
  "situacaoAtual": "FIRME",
  "descricaoSituacao": "Ordem liberada para produção",
  "permiteApontamento": true,
  "permiteAlteracao": true,
  "proximasSituacoesPossiveis": ["RESERVADA", "EM_ANDAMENTO"],
  "historicoSituacoes": [
    {
      "situacao": "PLANEJADA",
      "data": "2024-10-20T08:00:00Z",
      "usuario": "João Santos"
    },
    {
      "situacao": "FIRME", 
      "data": "2024-10-21T10:30:00Z",
      "usuario": "Maria Silva"
    }
  ]
}
```

**Regras de Negócio:**

1. **Transições Válidas:**
   - PLANEJADA → FIRME (liberar para produção)
   - FIRME → RESERVADA (reservar materiais)
   - FIRME → EM_ANDAMENTO (iniciar produção)
   - RESERVADA → BAIXADA (baixar materiais)
   - EM_ANDAMENTO → FINALIZADA (finalizar produção)
   - FINALIZADA → CONCLUIDA (encerrar OP)

2. **Restrições:**
   - Apontamentos só são permitidos em OP com situação ≥ FIRME
   - OP PLANEJADA não permite apontamentos de produção
   - OP FINALIZADA/CONCLUIDA não permite novos apontamentos
   - Alteração de situação deve respeitar o fluxo sequencial

3. **Validações:**
   - Verificar se a transição é válida
   - Validar permissões do usuário
   - Verificar se não há apontamentos pendentes
   - Validar disponibilidade de materiais (para RESERVADA)

#### 3.2.2. API de Apontamento de Produção

**Endpoint Base:** `/api/v1/manufatura/apontamentos`

**Interface:** `I20ApontamentoOrdemProducao`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/apontamentos
GET /api/v1/manufatura/apontamentos/{id}
POST /api/v1/manufatura/apontamentos
PUT /api/v1/manufatura/apontamentos/{id}
DELETE /api/v1/manufatura/apontamentos/{id}
POST /api/v1/manufatura/apontamentos/{id}/estornar
POST /api/v1/manufatura/apontamentos/{id}/liberar
POST /api/v1/manufatura/apontamentos/liberar-lote
```

**Métodos Específicos:**
- `EstornarApontamento(aID_Apontamento: Integer): Integer`

##### API de Liberação de Apontamentos

A liberação de apontamentos é o último passo do processo de apontamento de produção, onde os apontamentos confirmados geram as movimentações de estoque efetivas.

**Liberação Individual:**

```http
POST /api/v1/manufatura/apontamentos/{id}/liberar
```

**Exemplo de Request:**
```json
{
  "dataLiberacao": "2024-10-21T15:30:00Z",
  "observacao": "Liberação de apontamento para movimentação de estoque",
  "usuarioResponsavel": {
    "id": 123,
    "nome": "Maria Silva"
  },
  "validarEstoque": true,
  "gerarMovimentacao": true
}
```

**Exemplo de Response:**
```json
{
  "id": 789,
  "apontamento": {
    "id": 456,
    "numero": "APT-2024-001"
  },
  "dataLiberacao": "2024-10-21T15:30:00Z",
  "usuarioResponsavel": {
    "id": 123,
    "nome": "Maria Silva"
  },
  "movimentacoesGeradas": [
    {
      "id": 1001,
      "tipo": "ENTRADA_PRODUTO_ACABADO",
      "produto": {
        "id": 456,
        "codigo": "PROD001"
      },
      "quantidade": 100.0,
      "valorUnitario": 25.50,
      "lote": "LOTE-001"
    },
    {
      "id": 1002,
      "tipo": "SAIDA_MATERIA_PRIMA",
      "produto": {
        "id": 789,
        "codigo": "MAT001"
      },
      "quantidade": 250.0,
      "valorUnitario": 5.80
    }
  ],
  "status": "LIBERADO",
  "valorTotalMovimentacao": 4095.0
}
```

**Liberação em Lote:**

```http
POST /api/v1/manufatura/apontamentos/liberar-lote
```

**Exemplo de Request:**
```json
{
  "apontamentos": [456, 457, 458],
  "dataLiberacao": "2024-10-21T15:30:00Z",
  "observacao": "Liberação em lote de apontamentos do turno da manhã",
  "usuarioResponsavel": {
    "id": 123,
    "nome": "Maria Silva"
  },
  "validarEstoque": true,
  "processarAsync": true
}
```

**Exemplo de Response:**
```json
{
  "lote": {
    "id": "LOTE-LIB-2024-001",
    "dataLiberacao": "2024-10-21T15:30:00Z",
    "usuarioResponsavel": {
      "id": 123,
      "nome": "Maria Silva"
    }
  },
  "resultados": [
    {
      "apontamentoId": 456,
      "status": "LIBERADO",
      "movimentacoes": 2,
      "valorTotal": 1550.0
    },
    {
      "apontamentoId": 457,
      "status": "LIBERADO", 
      "movimentacoes": 3,
      "valorTotal": 2890.0
    },
    {
      "apontamentoId": 458,
      "status": "ERRO",
      "erro": "Estoque insuficiente para matéria-prima MAT002",
      "codigoErro": "EST_001"
    }
  ],
  "resumo": {
    "totalApontamentos": 3,
    "liberados": 2,
    "erros": 1,
    "valorTotalLiberado": 4440.0,
    "movimentacoesTotais": 5
  },
  "processamentoAssincrono": true,
  "jobId": "job-lib-12345"
}
```

**Regras de Negócio para Liberação:**

1. **Pré-requisitos:**
   - Apontamento deve estar em status "CONFIRMADO"
   - Ordem de produção deve estar em situação ≥ FIRME
   - Todos os itens do apontamento devem estar validados

2. **Validações:**
   - Verificar disponibilidade de estoque para materiais consumidos
   - Validar capacidade de armazenamento para produtos fabricados
   - Confirmar integridade dos dados de lote e validade

3. **Movimentações Geradas:**
   - **Entrada**: Produtos fabricados no estoque de acabados
   - **Saída**: Matérias-primas consumidas do estoque
   - **Transferência**: Produtos semi-acabados entre estoques
   - **Ajuste**: Correções por refugo ou retrabalho

4. **Controles:**
   - Log completo das movimentações para auditoria
   - Possibilidade de estorno das liberações
   - Integração com módulo de custos para valoração

#### 3.2.3. API de Apontamento de Baixa de Produto Fabricado

**Endpoint Base:** `/api/v1/manufatura/apontamentos-baixa-produto`

**Interface:** `I20ApontamentoBaixaProdFabricado`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/apontamentos-baixa-produto
POST /api/v1/manufatura/apontamentos-baixa-produto
PUT /api/v1/manufatura/apontamentos-baixa-produto/{id}
DELETE /api/v1/manufatura/apontamentos-baixa-produto/{id}
GET /api/v1/manufatura/apontamentos-baixa-produto/{id}/tolerancia
POST /api/v1/manufatura/apontamentos-baixa-produto/incluir
```

**Exemplo de Request (POST Incluir):**
```json
{
  "ordemProducao": {
    "id": 12345
  },
  "data": "2024-10-21T14:30:00Z",
  "horaApontamento": "14:30:00",
  "quantidade": 100.0,
  "quantidadeRefugo": 2.0,
  "numeroLote": "LOTE001",
  "validadeLote": "2024-12-31T23:59:59Z",
  "operador": {
    "id": 456,
    "nome": "João Silva"
  }
}
```

**Métodos Específicos:**
- `RetornaToleranciaValida(): string`
- `Incluir(aIDF_OrdemProducao: Integer; aData: TDateTime; aHoraApontamento: TDateTime; aQuantidade: Double; aQtdeRefugo: Double; aNumeroLote: string; aValidadeLote: TDateTime): Integer`
- `Validar(): Boolean`

#### 3.2.4. API de Apontamento de Baixa de Matéria-Prima

**Endpoint Base:** `/api/v1/manufatura/apontamentos-baixa-material`

**Interface:** `I20ApontamentoBaixaMateriaPrima`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/apontamentos-baixa-material
POST /api/v1/manufatura/apontamentos-baixa-material
PUT /api/v1/manufatura/apontamentos-baixa-material/{id}
DELETE /api/v1/manufatura/apontamentos-baixa-material/{id}
GET /api/v1/manufatura/apontamentos-baixa-material/{id}/itens
POST /api/v1/manufatura/apontamentos-baixa-material/{id}/gerar-lista
```

#### 3.2.5. API de Apontamento de Horas Trabalhadas

**Endpoint Base:** `/api/v1/manufatura/apontamentos-horas`

**Interface:** `I20ApontamentoHorasTrabalhadas`

**Operações Disponíveis:**

```http
GET /api/v1/manufatura/apontamentos-horas
POST /api/v1/manufatura/apontamentos-horas
PUT /api/v1/manufatura/apontamentos-horas/{id}
DELETE /api/v1/manufatura/apontamentos-horas/{id}
POST /api/v1/manufatura/apontamentos-horas/gerar-por-baixa
POST /api/v1/manufatura/apontamentos-horas/{id}/estornar
```

**Exemplo de Request (POST):**
```json
{
  "ordemProducao": {
    "id": 12345
  },
  "operacao": {
    "id": 678,
    "codigo": "OP001"
  },
  "recurso": {
    "id": 789,
    "codigo": "REC001"
  },
  "funcionario": {
    "id": 456,
    "nome": "João Silva",
    "matricula": "1234"
  },
  "dataInicio": "2024-10-21T08:00:00Z",
  "dataFim": "2024-10-21T12:00:00Z",
  "horasTrabalhadas": 4.0,
  "horasParada": 0.5,
  "motivo": "Produção normal"
}
```

**Métodos Específicos:**
- `GeraHorasPelaBaixa(aIDDocumento: Integer; aQtdeBaixa: Double; aApontamentoPai: Integer): string`
- `ExcluirHorasApontadas(aApontamentoPai: Integer): string`
- `Validar(): Boolean`
- `Estornar(aApontamentoPai: Integer): string`

## 4. Códigos de Status HTTP

### 4.1. Códigos de Sucesso
- **200 OK**: Operação realizada com sucesso
- **201 Created**: Recurso criado com sucesso
- **204 No Content**: Operação realizada sem retorno de dados

### 4.2. Códigos de Erro do Cliente
- **400 Bad Request**: Dados inválidos na requisição
- **401 Unauthorized**: Não autorizado
- **403 Forbidden**: Acesso negado
- **404 Not Found**: Recurso não encontrado
- **409 Conflict**: Conflito de dados (ex: registro duplicado)
- **422 Unprocessable Entity**: Dados válidos mas com erro de negócio

### 4.3. Códigos de Erro do Servidor
- **500 Internal Server Error**: Erro interno do servidor
- **502 Bad Gateway**: Erro de comunicação com sistemas externos
- **503 Service Unavailable**: Serviço temporariamente indisponível

## 5. Autenticação e Autorização

### 5.1. Autenticação
- Utilização de tokens JWT (JSON Web Tokens)
- Header: `Authorization: Bearer <token>`
- Tempo de expiração configurável (padrão: 8 horas)

### 5.2. Autorização
- Controle baseado em roles e permissões
- Validação por módulo e operação
- Integração com sistema de usuários do M3

## 6. Versionamento

### 6.1. Estratégia de Versionamento
- Versionamento por URL: `/api/v1/`, `/api/v2/`
- Manutenção de compatibilidade entre versões menores
- Comunicação prévia para breaking changes

## 7. Tratamento de Erros

### 7.1. Formato Padrão de Erro
```json
{
  "erro": {
    "codigo": "MANUFATURA_001",
    "mensagem": "Ordem de produção não encontrada",
    "detalhes": "A ordem de produção com ID 12345 não existe no sistema",
    "timestamp": "2024-10-21T10:30:00Z",
    "path": "/api/v1/manufatura/ordens-producao/12345"
  }
}
```

### 7.2. Códigos de Erro Específicos

#### Engenharia de Produtos
- **ENG_001**: Roteiro de produção não encontrado
- **ENG_002**: Lista de materiais inválida ou inexistente
- **ENG_003**: Operação não definida no roteiro
- **ENG_004**: Material não encontrado na BOM
- **ENG_005**: Roteiro padrão já existe para este produto
- **ENG_006**: Não é possível excluir roteiro em uso
- **ENG_007**: Versão da BOM desatualizada
- **ENG_008**: Produto não configurado para manufatura
- **ENG_009**: Variável de processo fora do limite especificado
- **ENG_010**: Conflito de versão na estrutura do produto

#### Elementos de Manufatura
- **ELEM_001**: Recurso não encontrado
- **ELEM_002**: Calendário inválido
- **ELEM_003**: Roteiro não encontrado
- **ELEM_004**: Lista de materiais inválida
- **ELEM_005**: Recurso não disponível

#### Ordem de Produção
- **OP_001**: Ordem de produção não encontrada
- **OP_002**: Status inválido para operação
- **OP_003**: Quantidade insuficiente
- **OP_004**: Apontamento já estornado
- **OP_005**: Erro na validação de tolerância
- **OP_006**: Transição de situação inválida
- **OP_007**: Situação atual não permite apontamentos
- **OP_008**: OP deve estar em situação FIRME ou superior para apontar produção
- **OP_009**: Não é possível alterar situação - existem apontamentos pendentes
- **OP_010**: Materiais insuficientes para reservar

#### Apontamentos e Liberação
- **APT_001**: Apontamento não encontrado
- **APT_002**: Apontamento já liberado
- **APT_003**: Apontamento não está em status válido para liberação
- **APT_004**: Erro na validação de estoque para liberação
- **APT_005**: Falha na geração de movimentações de estoque
- **APT_006**: Lote de liberação contém apontamentos inválidos
- **APT_007**: Processamento assíncrono falhou
- **APT_008**: Usuário sem permissão para liberar apontamentos

#### Estoque
- **EST_001**: Estoque insuficiente para movimentação
- **EST_002**: Produto não encontrado no estoque
- **EST_003**: Lote inválido ou vencido
- **EST_004**: Falha na valoração do estoque

## 8. Testes

### 8.1. Testes Unitários

#### APIs de Engenharia de Produtos

##### Roteiro de Produção
```javascript
describe('API Roteiro de Produção', () => {
  test('Deve criar um novo roteiro de produção', async () => {
    const novoRoteiro = {
      codigo: 'ROT_TEST_001',
      descricao: 'Roteiro de Teste',
      produto: { id: 456 },
      versao: '1.0',
      padrao: true,
      operacoes: [
        {
          sequencia: 10,
          operacao: { id: 123 },
          tempoSetup: 30.0,
          tempoExecucao: 15.0
        }
      ]
    };

    const response = await api.post('/api/v1/manufatura/engenharia/roteiros', novoRoteiro);
    
    expect(response.status).toBe(201);
    expect(response.data.codigo).toBe('ROT_TEST_001');
    expect(response.data.operacoes.length).toBe(1);
  });

  test('Deve clonar roteiro existente', async () => {
    const roteiroId = 123;
    
    const response = await api.post(`/api/v1/manufatura/engenharia/roteiros/${roteiroId}/clonar`);
    
    expect(response.status).toBe(201);
    expect(response.data.clonado).toBe(true);
    expect(response.data.idNovoRoteiro).toBeDefined();
  });

  test('Deve retornar erro ao tentar marcar roteiro padrão duplicado', async () => {
    const roteiroId = 456;
    
    const response = await api.put(`/api/v1/manufatura/engenharia/roteiros/${roteiroId}/marcar-padrao`);
    
    expect(response.status).toBe(409);
    expect(response.data.erro.codigo).toBe('ENG_005');
  });
});
```

##### Lista de Materiais (BOM)
```javascript
describe('API Lista de Materiais', () => {
  test('Deve criar uma nova lista de materiais', async () => {
    const novaBOM = {
      codigo: 'BOM_TEST_001',
      descricao: 'BOM de Teste',
      produto: { id: 456 },
      versao: '1.0',
      padrao: true,
      itens: [
        {
          item: 1,
          produto: { id: 789 },
          quantidade: 2.5,
          unidade: 'KG',
          perda: 5.0
        }
      ]
    };

    const response = await api.post('/api/v1/manufatura/engenharia/listas-materiais', novaBOM);
    
    expect(response.status).toBe(201);
    expect(response.data.codigo).toBe('BOM_TEST_001');
    expect(response.data.itens.length).toBe(1);
  });

  test('Deve realizar explosão da BOM', async () => {
    const bomId = 123;
    const explosao = {
      quantidade: 100.0,
      niveisExplosao: 3
    };
    
    const response = await api.post(`/api/v1/manufatura/engenharia/listas-materiais/${bomId}/explosao`, explosao);
    
    expect(response.status).toBe(200);
    expect(response.data.itensExplosao).toBeInstanceOf(Array);
    expect(response.data.quantidadeBase).toBe(100.0);
  });
});
```

##### Linhas de Produção
```javascript
describe('API Linhas de Produção', () => {
  test('Deve criar uma nova linha de produção', async () => {
    const novaLinha = {
      codigo: 'LINHA_TEST_001',
      descricao: 'Linha de Teste',
      tipo: 'SEQUENCIAL',
      capacidadeMaxima: 1000.0,
      centrosCusto: [
        { id: 123, sequencia: 1 }
      ]
    };

    const response = await api.post('/api/v1/manufatura/operacional/linhas-producao', novaLinha);
    
    expect(response.status).toBe(201);
    expect(response.data.codigo).toBe('LINHA_TEST_001');
    expect(response.data.centrosCusto.length).toBe(1);
  });

  test('Deve consultar capacidade disponível da linha', async () => {
    const linhaId = 123;
    const consulta = {
      dataInicio: '2024-10-25T08:00:00Z',
      dataFim: '2024-10-25T18:00:00Z'
    };
    
    const response = await api.get(`/api/v1/manufatura/operacional/linhas-producao/${linhaId}/capacidade-disponivel`, { params: consulta });
    
    expect(response.status).toBe(200);
    expect(response.data.capacidadeTotal).toBeDefined();
    expect(response.data.capacidadeDisponivel).toBeDefined();
  });
});
```

#### APIs Operacionais

##### Turnos de Produção
```javascript
describe('API Turnos de Produção', () => {
  test('Deve criar um novo turno', async () => {
    const novoTurno = {
      codigo: 'TURNO_TEST_001',
      descricao: 'Turno de Teste',
      ativo: true,
      horaInicio: '06:00:00',
      horaFim: '14:00:00'
    };

    const response = await api.post('/api/v1/manufatura/operacional/turnos', novoTurno);
    
    expect(response.status).toBe(201);
    expect(response.data.codigo).toBe('TURNO_TEST_001');
    expect(response.data.id).toBeDefined();
  });

  test('Deve retornar erro ao criar turno com código duplicado', async () => {
    const turnoExistente = {
      codigo: 'TURNO1', // Código já existente
      descricao: 'Turno Duplicado',
      ativo: true
    };

    const response = await api.post('/api/v1/manufatura/operacional/turnos', turnoExistente);
    
    expect(response.status).toBe(409);
    expect(response.data.erro.codigo).toBe('ELEM_001');
  });
});
```

#### Ordem de Produção
```javascript
describe('API Ordem de Produção', () => {
  test('Deve criar uma nova ordem de produção', async () => {
    const novaOrdem = {
      numero: 'OP_TEST_001',
      produto: { id: 456 },
      quantidade: 100.0,
      dataInicio: '2024-10-25T08:00:00Z',
      dataFim: '2024-10-30T18:00:00Z',
      status: 'PLANEJADA'
    };

    const response = await api.post('/api/v1/manufatura/ordens-producao', novaOrdem);
    
    expect(response.status).toBe(201);
    expect(response.data.numero).toBe('OP_TEST_001');
    expect(response.data.status).toBe('PLANEJADA');
  });

  test('Deve publicar ordem de produção', async () => {
    const ordemId = 12345;
    
    const response = await api.post(`/api/v1/manufatura/ordens-producao/${ordemId}/publicar`);
    
    expect(response.status).toBe(200);
    expect(response.data.status).toBe('FIRME');
  });

  test('Deve alterar situação da ordem de produção', async () => {
    const ordemId = 12345;
    const alteracaoSituacao = {
      situacao: 'FIRME',
      observacao: 'OP liberada para produção',
      usuarioResponsavel: { id: 123 }
    };
    
    const response = await api.put(`/api/v1/manufatura/ordens-producao/${ordemId}/situacao`, alteracaoSituacao);
    
    expect(response.status).toBe(200);
    expect(response.data.situacaoAtual).toBe('FIRME');
    expect(response.data.permiteApontamento).toBe(true);
  });

  test('Deve retornar erro ao tentar transição inválida de situação', async () => {
    const ordemId = 12345;
    const alteracaoInvalida = {
      situacao: 'CONCLUIDA', // Tentando pular etapas
      observacao: 'Tentativa de conclusão direta'
    };
    
    const response = await api.put(`/api/v1/manufatura/ordens-producao/${ordemId}/situacao`, alteracaoInvalida);
    
    expect(response.status).toBe(422);
    expect(response.data.erro.codigo).toBe('OP_006');
  });

  test('Deve consultar situação da ordem de produção', async () => {
    const ordemId = 12345;
    
    const response = await api.get(`/api/v1/manufatura/ordens-producao/${ordemId}/situacao`);
    
    expect(response.status).toBe(200);
    expect(response.data.situacaoAtual).toBeDefined();
    expect(response.data.permiteApontamento).toBeDefined();
    expect(response.data.proximasSituacoesPossiveis).toBeInstanceOf(Array);
  });
});
```

#### Apontamento de Produção
```javascript
describe('API Apontamento de Produção', () => {
  test('Deve criar apontamento de baixa de produto', async () => {
    const apontamento = {
      ordemProducao: { id: 12345 },
      data: '2024-10-21T14:30:00Z',
      quantidade: 50.0,
      quantidadeRefugo: 1.0,
      numeroLote: 'LOTE_TEST_001'
    };

    const response = await api.post('/api/v1/manufatura/apontamentos-baixa-produto/incluir', apontamento);
    
    expect(response.status).toBe(201);
    expect(response.data.quantidade).toBe(50.0);
  });

  test('Deve estornar apontamento', async () => {
    const apontamentoId = 789;
    
    const response = await api.post(`/api/v1/manufatura/apontamentos/${apontamentoId}/estornar`);
    
    expect(response.status).toBe(200);
    expect(response.data.estornado).toBe(true);
  });

  test('Deve liberar apontamento individual', async () => {
    const apontamentoId = 789;
    const liberacao = {
      dataLiberacao: '2024-10-21T15:30:00Z',
      observacao: 'Liberação para movimentação de estoque',
      usuarioResponsavel: { id: 123 },
      validarEstoque: true,
      gerarMovimentacao: true
    };
    
    const response = await api.post(`/api/v1/manufatura/apontamentos/${apontamentoId}/liberar`, liberacao);
    
    expect(response.status).toBe(200);
    expect(response.data.status).toBe('LIBERADO');
    expect(response.data.movimentacoesGeradas.length).toBeGreaterThan(0);
  });

  test('Deve liberar apontamentos em lote', async () => {
    const liberacaoLote = {
      apontamentos: [456, 457, 458],
      dataLiberacao: '2024-10-21T15:30:00Z',
      observacao: 'Liberação em lote',
      usuarioResponsavel: { id: 123 },
      validarEstoque: true,
      processarAsync: false
    };
    
    const response = await api.post('/api/v1/manufatura/apontamentos/liberar-lote', liberacaoLote);
    
    expect(response.status).toBe(200);
    expect(response.data.resumo.totalApontamentos).toBe(3);
    expect(response.data.resumo.liberados).toBeGreaterThan(0);
  });

  test('Deve retornar erro ao tentar liberar apontamento com estoque insuficiente', async () => {
    const apontamentoId = 790;
    const liberacao = {
      dataLiberacao: '2024-10-21T15:30:00Z',
      usuarioResponsavel: { id: 123 },
      validarEstoque: true
    };
    
    const response = await api.post(`/api/v1/manufatura/apontamentos/${apontamentoId}/liberar`, liberacao);
    
    expect(response.status).toBe(422);
    expect(response.data.erro.codigo).toBe('EST_001');
  });

  test('Deve retornar erro ao tentar apontar em OP com situação PLANEJADA', async () => {
    const apontamento = {
      ordemProducao: { id: 12346 }, // OP em situação PLANEJADA
      data: '2024-10-21T14:30:00Z',
      quantidade: 50.0
    };

    const response = await api.post('/api/v1/manufatura/apontamentos-baixa-produto/incluir', apontamento);
    
    expect(response.status).toBe(422);
    expect(response.data.erro.codigo).toBe('OP_007');
    expect(response.data.erro.mensagem).toContain('situação atual não permite apontamentos');
  });
});
```

### 8.2. Testes de Integração

#### Fluxo Completo de Produção
```javascript
describe('Fluxo Completo de Produção', () => {
  test('Deve executar fluxo completo: criar ordem -> apontar produção -> baixar material -> liberar apontamentos', async () => {
    // 1. Criar ordem de produção
    const novaOrdem = await criarOrdemProducao();
    expect(novaOrdem.status).toBe('PLANEJADA');

    // 2. Publicar ordem
    await publicarOrdem(novaOrdem.id);
    const ordemPublicada = await buscarOrdem(novaOrdem.id);
    expect(ordemPublicada.status).toBe('FIRME');

    // 3. Apontar baixa de produto
    const apontamentoProduto = await apontarBaixaProduto(novaOrdem.id, 100.0);
    expect(apontamentoProduto.quantidade).toBe(100.0);

    // 4. Apontar baixa de material
    const apontamentoMaterial = await apontarBaixaMaterial(novaOrdem.id);
    expect(apontamentoMaterial.itens.length).toBeGreaterThan(0);

    // 5. Apontar horas trabalhadas
    const apontamentoHoras = await apontarHorasTrabalhadas(novaOrdem.id, 8.0);
    expect(apontamentoHoras.horasTrabalhadas).toBe(8.0);

    // 6. Liberar apontamentos para gerar movimentações de estoque
    const liberacao = await liberarApontamentos([
      apontamentoProduto.id,
      apontamentoMaterial.id,
      apontamentoHoras.id
    ]);
    expect(liberacao.resumo.liberados).toBe(3);
    expect(liberacao.resumo.movimentacoesTotais).toBeGreaterThan(0);
    expect(liberacao.resumo.valorTotalLiberado).toBeGreaterThan(0);
  });
});
```

### 8.3. Testes de Performance

```javascript
describe('Testes de Performance', () => {
  test('Deve listar ordens de produção em menos de 2 segundos', async () => {
    const inicio = Date.now();
    
    const response = await api.get('/api/v1/manufatura/ordens-producao?limit=100');
    
    const tempoDecorrido = Date.now() - inicio;
    expect(tempoDecorrido).toBeLessThan(2000);
    expect(response.data.length).toBeLessThanOrEqual(100);
  });

  test('Deve suportar criação concorrente de apontamentos', async () => {
    const promises = [];
    
    for (let i = 0; i < 10; i++) {
      promises.push(criarApontamento({
        ordemProducao: { id: 12345 },
        quantidade: 10.0,
        lote: `LOTE_${i}`
      }));
    }
    
    const resultados = await Promise.all(promises);
    expect(resultados.every(r => r.status === 201)).toBe(true);
  });
});
```

## 9. Documentação e Exemplos

### 9.1. Swagger/OpenAPI
- Documentação completa disponível em `/api/docs`
- Schemas detalhados para todos os endpoints
- Exemplos de request/response para cada operação

### 9.2. Postman Collection
- Collection com todos os endpoints configurados
- Variáveis de ambiente para diferentes ambientes (dev, test, prod)
- Scripts de pré-requisição para autenticação automática

## 10. Monitoramento e Logs

### 10.1. Métricas
- Tempo de resposta por endpoint
- Taxa de erro por operação
- Utilização de recursos (CPU, memória)
- Número de requisições por minuto

### 10.2. Logs Estruturados
```json
{
  "timestamp": "2024-10-21T10:30:00Z",
  "level": "INFO",
  "service": "manufatura-api",
  "endpoint": "/api/v1/manufatura/ordens-producao",
  "method": "POST",
  "userId": 123,
  "requestId": "req-uuid-12345",
  "duration": 250,
  "status": 201,
  "message": "Ordem de produção criada com sucesso"
}
```

## 11. Considerações de Segurança

### 11.1. Validação de Dados
- Sanitização de todos os inputs
- Validação de tipos e formatos
- Prevenção contra SQL Injection e XSS

### 11.2. Rate Limiting
- Limite de requisições por usuário/IP
- Throttling para operações custosas
- Blacklist automática para comportamento suspeito

### 11.3. Auditoria
- Log de todas as operações críticas
- Rastreabilidade de alterações
- Retenção de logs por período regulamentado

## 12. Roadmap

### 12.1. Versão 1.0 (Atual)
- ✅ APIs básicas de CRUD para Elementos de Manufatura
- ✅ APIs específicas de Engenharia de Produtos (Roteiros, BOMs, Produtos)
- ✅ APIs de Engenharia para Recursos, Linhas de Produção e Ferramentas
- ✅ APIs operacionais (Calendários, Turnos)
- ✅ Apontamentos de produção com controle de situação
- ✅ API de Liberação de Apontamentos com geração de movimentações de estoque
- ✅ Gestão completa do ciclo de vida da Ordem de Produção
- ✅ Integração com sistema base M3 MRPII

### 12.2. Versão 1.1 (Próxima)
- 🔄 APIs de relatórios
- 🔄 Webhooks para eventos
- 🔄 Cache distribuído

### 12.3. Versão 2.0 (Futuro)
- 📋 GraphQL support
- 📋 Real-time notifications
- 📋 Mobile APIs optimization

---

**Última atualização:** 21 de outubro de 2024  
**Versão do documento:** 1.0  
**Autor:** Equipe de Desenvolvimento M3 MRPII
