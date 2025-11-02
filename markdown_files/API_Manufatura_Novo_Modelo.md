# Documento de Requisitos e Escopo - APIs do Módulo Manufatura (Novo Modelo)

## 1. Visão Geral

Este documento define os requisitos e especificações para as APIs do módulo de manufatura do sistema M3 MRPII utilizando o novo modelo de API unificada. O módulo está estruturado em duas principais áreas: **Elementos de Manufatura** e **Ordem de Produção**, proporcionando um ambiente completo para gestão da produção industrial.

### 1.1. Arquitetura do Sistema

O sistema utiliza uma arquitetura em camadas baseada em interfaces Pascal/Delphi:
- **Interface (I20)**: Definição dos contratos de negócio
- **Aplicação (A)**: Camada de apresentação e interface com usuário
- **Negócio (H)**: Camada de regras de negócio
- **Dados (L)**: Camada de acesso a dados

### 1.2. Novo Modelo de API

Todas as APIs do sistema agora utilizam um endpoint unificado com o seguinte padrão:

**URL Base:** `http://192.168.0.183:9298/ExecutarMetodo`

**Estrutura Padrão do Request:**
```json
{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "[NOME_DA_CLASSE]",
    "metodo": "[NOME_DO_METODO]",
    "parametros": [
        {
            // Parâmetros específicos do método
        }
    ]
}
```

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

**Classe:** `ParamFilialManufatura`

**Métodos Disponíveis:**

###### Listar Parâmetros por Filial
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "ParamFilialManufatura",
    "metodo": "ListarTodos",
    "parametros": [
        {
        }
    ]
}'
```

###### Buscar Parâmetros por ID
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "ParamFilialManufatura",
    "metodo": "BuscarPorId",
    "parametros": [
        {
            "id": 123
        }
    ]
}'
```

###### Incluir Parâmetros por Filial
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "ParamFilialManufatura",
    "metodo": "IncluirPorAPI",
    "parametros": [
        {
            "idf_filial": 271,
            "parametro_manufatura": "PAR001",
            "valor_parametro": "Valor do parâmetro",
            "ativo": true
        }
    ]
}'
```

###### Alterar Parâmetros por Filial
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "ParamFilialManufatura",
    "metodo": "AlterarPorAPI",
    "parametros": [
        {
            "id": 123,
            "idf_filial": 271,
            "parametro_manufatura": "PAR001",
            "valor_parametro": "Novo valor do parâmetro",
            "ativo": true
        }
    ]
}'
```

###### Excluir Parâmetros por Filial
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "ParamFilialManufatura",
    "metodo": "ExcluirPorAPI",
    "parametros": [
        {
            "id": 123
        }
    ]
}'
```

##### 3.1.1.2. API de Calendário de Produção

**Classe:** `CadastroCalendario`

**Métodos Disponíveis:**

###### Listar Calendários
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "CadastroCalendario",
    "metodo": "ListarTodos",
    "parametros": [
        {
        }
    ]
}'
```

###### Incluir Calendário
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "CadastroCalendario",
    "metodo": "IncluirPorAPI",
    "parametros": [
        {
            "codigo": "CAL2024",
            "descricao": "Calendário de Produção 2024",
            "ano": 2024,
            "ativo": true,
            "idf_filial": 271
        }
    ]
}'
```

##### 3.1.1.3. API de Turnos de Produção

**Classe:** `CadastroTurno`

**Métodos Disponíveis:**

###### Listar Turnos
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "CadastroTurno",
    "metodo": "ListarTodos",
    "parametros": [
        {
        }
    ]
}'
```

###### Incluir Turno
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "CadastroTurno",
    "metodo": "IncluirPorAPI",
    "parametros": [
        {
            "codigo": "TURNO1",
            "descricao": "Primeiro Turno",
            "horario_inicio": "08:00",
            "horario_fim": "17:00",
            "intervalo_inicio": "12:00",
            "intervalo_fim": "13:00",
            "ativo": true
        }
    ]
}'
```

#### 3.1.2. APIs de Engenharia de Produtos

##### 3.1.2.1. API de Recursos de Produção

**Classe:** `RecursoProducao`

**Campos Disponíveis (baseado no CSV):**
- ID: Identificador único
- Codigo: Código do recurso (String 10 posições)
- Descricao: Descrição do recurso (String 180 posições)
- DtInicioDisp: Data início da disponibilidade
- DtFinalDisp: Data final da disponibilidade
- UnidadeTempo: Unidade de tempo (Lista Combo 1 posição)
- TipoRecurso: Tipo do recurso (Lista Combo 1 posição)
- Aponta: Indica se aponta (Lógico)
- CargaMaquina: Indica se é carga máquina (Lógico)
- ApontaQualidade: Indica se aponta qualidade (Lógico)
- IDF_Filial: ID da filial (Referência opcional)
- IDF_VariavelProcesso: ID da variável de processo (Referência opcional)
- IDF_CentroCusto: ID do centro de custo (Referência obrigatória)
- TipoRelogio: Tipo de relógio (Lista Combo 1 posição)
- ApontTempo: Indica se aponta tempo (Lógico)

**Métodos Disponíveis:**

###### Listar Recursos de Produção
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "RecursoProducao",
    "metodo": "ListarTodos",
    "parametros": [
        {
        }
    ]
}'
```

###### Buscar Recurso por ID
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "RecursoProducao",
    "metodo": "BuscarPorId",
    "parametros": [
        {
            "id": 789
        }
    ]
}'
```

###### Incluir Recurso de Produção
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "RecursoProducao",
    "metodo": "IncluirPorAPI",
    "parametros": [
        {
            "codigo": "REC001",
            "descricao": "Máquina de Corte CNC HAAS VF-2SS",
            "dtInicioDisp": "2024-01-01",
            "dtFinalDisp": "2024-12-31",
            "unidadeTempo": "H",
            "tipoRecurso": "M",
            "aponta": true,
            "cargaMaquina": true,
            "apontaQualidade": true,
            "idf_CentroCusto": 123,
            "idf_Filial": 271,
            "idf_VariavelProcesso": null,
            "tipoRelogio": "A",
            "apontTempo": true
        }
    ]
}'
```

###### Alterar Recurso de Produção
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "RecursoProducao",
    "metodo": "AlterarPorAPI",
    "parametros": [
        {
            "id": 789,
            "codigo": "REC001",
            "descricao": "Máquina de Corte CNC HAAS VF-2SS Atualizada",
            "dtInicioDisp": "2024-01-01",
            "dtFinalDisp": "2024-12-31",
            "unidadeTempo": "H",
            "tipoRecurso": "M",
            "aponta": true,
            "cargaMaquina": true,
            "apontaQualidade": true,
            "idf_CentroCusto": 123,
            "idf_Filial": 271,
            "idf_VariavelProcesso": null,
            "tipoRelogio": "A",
            "apontTempo": true
        }
    ]
}'
```

###### Excluir Recurso de Produção
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "RecursoProducao",
    "metodo": "ExcluirPorAPI",
    "parametros": [
        {
            "id": 789
        }
    ]
}'
```

###### Retornar Lista de Recursos
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "RecursoProducao",
    "metodo": "RetornaRecursos",
    "parametros": [
        {
        }
    ]
}'
```

###### Consultar Disponibilidade do Recurso
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "RecursoProducao",
    "metodo": "ConsultarDisponibilidade",
    "parametros": [
        {
            "id": 789,
            "data_inicio": "2024-10-21",
            "data_fim": "2024-10-25"
        }
    ]
}'
```

###### Consultar Manutenções do Recurso
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "RecursoProducao",
    "metodo": "ConsultarManutencoes",
    "parametros": [
        {
            "id": 789
        }
    ]
}'
```

##### 3.1.2.2. API de Família Produto Papel Manufatura

**Classe:** `FamProdPapelManufatura`

**Métodos Disponíveis:**

###### Incluir Família Produto Papel
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "FamProdPapelManufatura",
    "metodo": "IncluirPorAPI",
    "parametros": [
        {
            "codigo": "FAM001",
            "descricao": "Família de Produtos Papel",
            "ativo": true
        }
    ]
}'
```

###### Publicar Família
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "FamProdPapelManufatura",
    "metodo": "Publicar",
    "parametros": [
        {
            "id": 123
        }
    ]
}'
```

###### Replicar Família entre Filiais
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "FamProdPapelManufatura",
    "metodo": "ReplicarContaGrupoFiliais",
    "parametros": [
        {
            "aIDFFilialOrigem": 271,
            "aListaFiliais": "271,272,273",
            "aListaFilialDest": "274,275",
            "aListaGrupoDest": "GRUPO1,GRUPO2",
            "aReplicarUtilizandoSomenteDestino": false
        }
    ]
}'
```

##### 3.1.2.3. API de Produto Papel Manufatura

**Classe:** `ProdutoPapelManufatura`

**Métodos Disponíveis:**

###### Incluir Produto Papel
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "ProdutoPapelManufatura",
    "metodo": "IncluirPorAPI",
    "parametros": [
        {
            "codigo": "PROD001",
            "descricao": "Produto Papel Manufatura",
            "idf_familia": 123,
            "ativo": true
        }
    ]
}'
```

##### 3.1.2.4. API de Linhas de Produção

**Classe:** `LinhaProducao`

**Métodos Disponíveis:**

###### Incluir Linha de Produção
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "LinhaProducao",
    "metodo": "IncluirPorAPI",
    "parametros": [
        {
            "codigo": "LINHA01",
            "descricao": "Linha de Produção Principal",
            "capacidade_maxima": 1000,
            "unidade_capacidade": "UN",
            "ativo": true,
            "idf_filial": 271
        }
    ]
}'
```

##### 3.1.2.5. API de Ferramentas de Produção

**Classe:** `FerramentaProducao`

**Métodos Disponíveis:**

###### Incluir Ferramenta
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "FerramentaProducao",
    "metodo": "IncluirPorAPI",
    "parametros": [
        {
            "codigo": "FERR001",
            "descricao": "Broca HSS 10mm",
            "vida_util": 1000,
            "unidade_vida_util": "PECAS",
            "ativo": true
        }
    ]
}'
```

##### 3.1.2.6. API de Lista de Materiais (BOM)

**Classe:** `ListaMateriaisProduto`

**Métodos Disponíveis:**

###### Incluir Lista de Materiais
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "ListaMateriaisProduto",
    "metodo": "IncluirPorAPI",
    "parametros": [
        {
            "codigo": "BOM001",
            "descricao": "Lista de Materiais Produto 001",
            "idf_produto": 456,
            "versao": 1,
            "padrao": true,
            "ativo": true
        }
    ]
}'
```

###### Clonar Lista de Materiais
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "ListaMateriaisProduto",
    "metodo": "Clonar",
    "parametros": [
        {
            "aIDLista": 123
        }
    ]
}'
```

###### Verificar Lista Padrão
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "ListaMateriaisProduto",
    "metodo": "ExisteListaPadrao",
    "parametros": [
        {
            "aIDF_Produto": 456,
            "aIDLista": 123
        }
    ]
}'
```

##### 3.1.2.7. API de Roteiro de Produção

**Classe:** `RoteiroProducao`

**Métodos Disponíveis:**

###### Incluir Roteiro
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "RoteiroProducao",
    "metodo": "IncluirPorAPI",
    "parametros": [
        {
            "codigo": "ROT001",
            "descricao": "Roteiro de Produção Principal",
            "idf_produto": 456,
            "versao": 1,
            "padrao": true,
            "ativo": true
        }
    ]
}'
```

###### Clonar Roteiro
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "RoteiroProducao",
    "metodo": "Clonar",
    "parametros": [
        {
            "aIDRoteiro": 123
        }
    ]
}'
```

### 3.2. APIs de Ordem de Produção (M3OrdemProducaoManufatura)

#### 3.2.1. APIs de Documentos de Ordem de Produção

##### 3.2.1.1. API de Documento de Ordem de Produção

**Classe:** `DoctoOrdProducaoManufatura`

**Métodos Disponíveis:**

###### Incluir Ordem de Produção
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "DoctoOrdProducaoManufatura",
    "metodo": "IncluirPorAPI",
    "parametros": [
        {
            "numero_ordem": "OP2024001",
            "idf_produto": 456,
            "quantidade": 100,
            "data_inicio": "2024-10-21",
            "data_fim": "2024-10-25",
            "idf_filial": 271,
            "situacao": "A"
        }
    ]
}'
```

###### Publicar Ordem de Produção
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "DoctoOrdProducaoManufatura",
    "metodo": "Publicar",
    "parametros": [
        {
            "id": 789
        }
    ]
}'
```

#### 3.2.2. APIs de Apontamentos de Produção

##### 3.2.2.1. API de Apontamento de Ordem de Produção

**Classe:** `ApontamentoOrdemProducao`

**Métodos Disponíveis:**

###### Incluir Apontamento
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "ApontamentoOrdemProducao",
    "metodo": "IncluirPorAPI",
    "parametros": [
        {
            "idf_ordem_producao": 789,
            "data_apontamento": "2024-10-21",
            "quantidade_produzida": 50,
            "idf_operador": 123,
            "idf_recurso": 456
        }
    ]
}'
```

###### Liberar Apontamento
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "ApontamentoOrdemProducao",
    "metodo": "LiberarApontamento",
    "parametros": [
        {
            "aIDApontamento": 123
        }
    ]
}'
```

##### 3.2.2.2. API de Apontamento de Baixa de Matéria-Prima

**Classe:** `ApontamentoBaixaMateriaPrima`

**Métodos Disponíveis:**

###### Incluir Apontamento de Baixa
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "ApontamentoBaixaMateriaPrima",
    "metodo": "IncluirPorAPI",
    "parametros": [
        {
            "idf_ordem_producao": 789,
            "idf_produto": 123,
            "quantidade_baixada": 10,
            "data_baixa": "2024-10-21",
            "idf_operador": 456
        }
    ]
}'
```

##### 3.2.2.3. API de Apontamento de Baixa de Produto Fabricado

**Classe:** `ApontamentoBaixaProdFabricado`

**Métodos Disponíveis:**

###### Incluir Apontamento de Produto Fabricado
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "ApontamentoBaixaProdFabricado",
    "metodo": "IncluirPorAPI",
    "parametros": [
        {
            "idf_ordem_producao": 789,
            "idf_produto": 456,
            "quantidade_fabricada": 50,
            "data_fabricacao": "2024-10-21",
            "idf_operador": 123
        }
    ]
}'
```

##### 3.2.2.4. API de Apontamento de Horas Trabalhadas

**Classe:** `ApontamentoHorasTrabalhadas`

**Métodos Disponíveis:**

###### Incluir Apontamento de Horas
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "ApontamentoHorasTrabalhadas",
    "metodo": "IncluirPorAPI",
    "parametros": [
        {
            "idf_ordem_producao": 789,
            "idf_operador": 123,
            "idf_recurso": 456,
            "data_inicio": "2024-10-21T08:00:00",
            "data_fim": "2024-10-21T17:00:00",
            "horas_trabalhadas": 8
        }
    ]
}'
```

#### 3.2.3. APIs de Integração e Parâmetros

##### 3.2.3.1. API de Integração de Ordem de Produção

**Classe:** `IntegracaoOrdProdManuf`

**Métodos Disponíveis:**

###### Sincronizar Integração
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "IntegracaoOrdProdManuf",
    "metodo": "Sincronizar",
    "parametros": [
        {
            "tipo_sincronizacao": "TOTAL"
        }
    ]
}'
```

##### 3.2.3.2. API de Parâmetros de Tipo de Documento

**Classe:** `ParamTpDoctoMnf`

**Métodos Disponíveis:**

###### Incluir Parâmetro de Tipo de Documento
```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "ParamTpDoctoMnf",
    "metodo": "IncluirPorAPI",
    "parametros": [
        {
            "idf_tipo_documento": 184,
            "parametro": "PARAM001",
            "valor": "Valor do parâmetro",
            "ativo": true
        }
    ]
}'
```

## 4. Códigos de Status e Respostas

### 4.1. Estrutura de Resposta Padrão

Todas as APIs retornam uma estrutura padrão de resposta:

```json
{
    "sucesso": true,
    "mensagem": "Operação realizada com sucesso",
    "dados": {
        // Dados específicos da operação
    },
    "erros": []
}
```

### 4.2. Códigos de Erro

#### 4.2.1. Erros de Sistema
- **SYS_001**: Erro interno do servidor
- **SYS_002**: Parâmetro obrigatório não informado
- **SYS_003**: Tipo de dados inválido
- **SYS_004**: Método não encontrado
- **SYS_005**: Classe não encontrada

#### 4.2.2. Erros de Negócio
- **NEG_001**: Registro não encontrado
- **NEG_002**: Código já existe no sistema
- **NEG_003**: Referência obrigatória não informada
- **NEG_004**: Dados inconsistentes
- **NEG_005**: Operação não permitida para o status atual

#### 4.2.3. Erros Específicos de Recursos de Produção
- **REC_001**: Recurso não encontrado
- **REC_002**: Código de recurso já existe
- **REC_003**: Centro de custo inválido
- **REC_004**: Data de disponibilidade inválida
- **REC_005**: Recurso não disponível no período
- **REC_006**: Tipo de recurso inválido
- **REC_007**: Filial inválida

### 4.3. Exemplo de Resposta de Erro

```json
{
    "sucesso": false,
    "mensagem": "Erro na validação dos dados",
    "dados": null,
    "erros": [
        {
            "codigo": "REC_002",
            "mensagem": "Código de recurso já existe no sistema",
            "campo": "codigo"
        }
    ]
}
```

## 5. Regras de Negócio

### 5.1. Validações Gerais

1. **Empresa**: Campo obrigatório, deve ser válida no sistema
2. **Tipo de Execução**: Sempre "EXECUTARMETODO"
3. **Classe**: Deve corresponder a uma classe válida do sistema
4. **Método**: Deve existir na classe especificada
5. **Parâmetros**: Devem estar conforme a assinatura do método

### 5.2. Validações Específicas para Recursos de Produção

1. **Código Único**: O código do recurso deve ser único no sistema
2. **Centro de Custo**: Deve existir um centro de custo válido e ativo
3. **Datas de Disponibilidade**:
   - Data final deve ser >= data inicial
   - Não podem ser datas futuras além do ano vigente + 5 anos
4. **Tipo de Recurso**: Deve ser um dos valores válidos (M, F, O)
5. **Filial**: Se informada, deve ser uma filial ativa e válida

### 5.3. Regras de Funcionamento

1. **Apontamento de Tempo**: Se `apontTempo = false`, não permite apontamentos de horas
2. **Carga de Máquina**: Se `cargaMaquina = true`, recurso é considerado gargalo
3. **Qualidade**: Se `apontaQualidade = true`, habilita controle de qualidade nos apontamentos
4. **Tipo de Relógio**:
   - "A" (Automático): Integra com sistemas de coleta automática
   - "M" (Manual): Requer apontamento manual de operadores

## 6. Segurança e Autenticação

### 6.1. Autenticação

O sistema utiliza autenticação baseada em token JWT que deve ser enviado no header da requisição:

```bash
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --header 'Authorization: Bearer [TOKEN_JWT]' \
  --data '{...}'
```

### 6.2. Permissões

Cada operação requer permissões específicas:

| Operação | Permissão Requerida |
|----------|-------------------|
| Listar | `MANUF_ENG_RECURSO_READ` |
| Buscar | `MANUF_ENG_RECURSO_READ` |
| Incluir | `MANUF_ENG_RECURSO_CREATE` |
| Alterar | `MANUF_ENG_RECURSO_UPDATE` |
| Excluir | `MANUF_ENG_RECURSO_DELETE` |

### 6.3. Auditoria

Todas as operações de modificação (Incluir, Alterar, Excluir) são auditadas com:
- Data/hora da operação
- Usuário responsável
- Dados antes e depois da modificação
- IP de origem da requisição

## 7. Exemplos Práticos de Uso

### 7.1. Fluxo Completo - Cadastro de Recurso

```bash
# 1. Listar recursos existentes
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "RecursoProducao",
    "metodo": "ListarTodos",
    "parametros": [{}]
  }'

# 2. Incluir novo recurso
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "RecursoProducao",
    "metodo": "IncluirPorAPI",
    "parametros": [
      {
        "codigo": "REC002",
        "descricao": "Torno CNC Okuma LB-3000",
        "tipoRecurso": "M",
        "idf_CentroCusto": 123,
        "aponta": true,
        "apontTempo": true
      }
    ]
  }'

# 3. Buscar recurso criado
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "RecursoProducao",
    "metodo": "BuscarPorId",
    "parametros": [
      {
        "id": 790
      }
    ]
  }'
```

### 7.2. Fluxo de Ordem de Produção

```bash
# 1. Criar ordem de produção
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "DoctoOrdProducaoManufatura",
    "metodo": "IncluirPorAPI",
    "parametros": [
      {
        "numero_ordem": "OP2024002",
        "idf_produto": 456,
        "quantidade": 200,
        "data_inicio": "2024-10-22",
        "data_fim": "2024-10-30",
        "idf_filial": 271
      }
    ]
  }'

# 2. Publicar ordem de produção
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "DoctoOrdProducaoManufatura",
    "metodo": "Publicar",
    "parametros": [
      {
        "id": 791
      }
    ]
  }'

# 3. Criar apontamento de produção
curl --request POST \
  --url http://192.168.0.183:9298/ExecutarMetodo \
  --header 'Content-Type: application/json' \
  --data '{
    "empresa": "1",
    "tipoExecucao": "EXECUTARMETODO",
    "classe": "ApontamentoOrdemProducao",
    "metodo": "IncluirPorAPI",
    "parametros": [
      {
        "idf_ordem_producao": 791,
        "data_apontamento": "2024-10-22",
        "quantidade_produzida": 100,
        "idf_operador": 123,
        "idf_recurso": 790
      }
    ]
  }'
```

## 8. Manutenção e Suporte

### 8.1. Logs do Sistema

O sistema mantém logs detalhados de:
- Requisições recebidas
- Respostas enviadas
- Erros ocorridos
- Performance das operações

### 8.2. Monitoramento

Métricas importantes a serem monitoradas:
- Tempo de resposta das APIs
- Taxa de sucesso/erro
- Volume de requisições por endpoint
- Utilização de recursos do servidor

### 8.3. Backup e Recuperação

- Backup automático diário dos dados
- Retenção de 30 dias para logs
- Procedimentos de recuperação documentados

## 9. Versionamento

### 9.1. Controle de Versão

O sistema utiliza versionamento semântico (MAJOR.MINOR.PATCH):
- **MAJOR**: Mudanças incompatíveis
- **MINOR**: Novas funcionalidades compatíveis
- **PATCH**: Correções de bugs

### 9.2. Migração entre Versões

- Documentação de mudanças (changelog)
- Guias de migração quando necessário
- Suporte a versões anteriores por período definido

---

*Documento gerado em: 21 de outubro de 2025*
*Versão: 2.0.0*
*Responsável: Equipe de Desenvolvimento M3 MRPII*
