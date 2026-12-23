# Sistema de Controle de Locação de Veículos

## Sobre o projeto

Este projeto foi desenvolvido como atividade prática final da
disciplina de Modelagem de Dados e Instruções SQL, do curso
Técnico em Informática para Internet.

O objetivo é desenvolver um banco de dados simples e funcional
para uma locadora de veículos, permitindo o controle de clientes,
modelos, veículos, locações e devoluções.

Optei pelo SQLite devido à sua simplicidade, facilidade de
configuração e por não necessitar de um servidor dedicado.

## Tecnologias utilizadas

- SQLite
- SQL
- DB Browser for SQLite
- Microsoft PowerPoint (apresentação do projeto)

## Funcionalidades

- Cadastro de 30 modelos de veículos.
- Cadastro individual de veículos.
- Cadastro de clientes.
- Registro de locações e devoluções.
- Consulta de veículos disponíveis e alugados.
- Controle do valor das diárias.
- Histórico de locações.
- Restrição de locações simultâneas para o mesmo veículo.

## Estrutura do banco de dados

O banco de dados é composto por quatro tabelas:

| Tabela | Descrição |
|---|---|
| clientes | Armazena os dados dos clientes. |
| modelos | Armazena marcas, modelos e valores das diárias. |
| veiculos | Armazena as características individuais dos veículos. |
| locacoes | Registra as locações e devoluções dos veículos. |

Também foi criada uma View chamada `frota`, responsável por
facilitar a consulta da disponibilidade dos veículos, e um
índice único parcial que impede duas locações abertas para
o mesmo veículo.

## Diagrama Entidade-Relacionamento (DER)

![Diagrama do banco de dados](diagrama-locadora.png)

## Como executar o projeto

1. Baixe ou clone este repositório.
2. Instale o DB Browser for SQLite.
3. Abra o programa.
4. Clique em Open Database.
5. Selecione o arquivo `locadora.db`.
6. Acesse a aba Execute SQL para realizar as consultas.

Download do DB Browser for SQLite:
https://sqlitebrowser.org/

## Exemplos de consultas

### Consultar os modelos cadastrados

```sql
SELECT * FROM modelos;
```

### Consultar a disponibilidade dos veículos

```sql
SELECT * FROM frota;
```

### Registrar uma locação

```sql
INSERT INTO locacoes (
    id_cliente,
    id_veiculo,
    data_locacao,
    data_prevista,
    valor_diaria
)
VALUES (
    1,
    31,
    '2026-12-23',
    '2026-12-25',
    12000
);
```

### Registrar uma devolução

```sql
UPDATE locacoes
SET data_devolucao = '2026-12-25'
WHERE id_veiculo = 31
AND data_devolucao IS NULL;
```

Os exemplos utilizam dados fictícios. Para registrar uma nova
locação, o veículo precisa estar disponível.

Os valores das diárias são armazenados em centavos para evitar
problemas de arredondamento em operações financeiras.

## Arquivos do projeto

| Arquivo | Descrição |
|---|---|
| locadora.db | Banco de dados SQLite. |
| locadora.sql | Script de criação e preenchimento do banco. |
| consultas.sql | Exemplos de consultas e operações SQL. |
| diagrama-locadora.png | Diagrama Entidade-Relacionamento. |
| README.md | Documentação do projeto. |

## Conclusão

O desenvolvimento deste projeto permitiu aplicar na prática
os conceitos de modelagem de dados, relacionamentos, chaves
primárias, chaves estrangeiras, restrições de integridade
e manipulação de dados utilizando SQL.

A proposta foi desenvolver uma solução simples, organizada
e funcional, atendendo às necessidades apresentadas na atividade.

## Autor

Steylon Tiago Silva

Projeto desenvolvido para fins acadêmicos.
