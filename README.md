# Simple Ledger

Simple Ledger é um sistema simples de escrituração contábil baseado em double-entry bookkeeping, desenvolvido com Ruby on Rails.

O projeto foi criado com objetivo educacional e de aprofundamento em arquitetura backend, modelagem de domínio e boas práticas de desenvolvimento com Ruby on Rails.

Além da implementação das regras contábeis, o projeto busca demonstrar conceitos importantes como:
- separação de responsabilidades
- Service Objects
- append-only ledger
- saldo derivado
- prevenção de duplicidade
- modelagem explícita de domínio
- testes automatizados
- arquitetura simples e sustentável

O foco principal do projeto é aprender e aplicar fundamentos sólidos de engenharia de software, priorizando simplicidade, clareza e consistência, evitando abstrações desnecessárias e overengineering.

---

# Funcionalidades

- Double-entry bookkeeping
- Criação de transações balanceadas
- Saldos derivados dinamicamente
- Ledger append-only
- Prevenção de transações duplicadas
- Assinatura determinística com SHA256
- Service Objects
- Validações de domínio
- Cobertura de testes com RSpec

---

# Stack utilizada

- Ruby
- Ruby on Rails
- SQLite
- RSpec
- Shoulda Matchers

---

# Executando o projeto

## Clonar repositório

```bash
git clone https://github.com/marcelo080582/simple_ledger.git
cd simple_ledger
```

---

## Instalar dependências

```bash
bundle install
```

---

## Criar banco de dados

```bash
bin/rails db:create db:migrate
```

---

## Executar aplicação

```bash
bin/rails server
```

Aplicação disponível em:

```text
http://localhost:3000
```

---

# Executando os testes

```bash
bundle exec rspec
```

---

# Conceitos principais

## Double-entry bookkeeping

Toda transação precisa:
- possuir pelo menos 2 entries
- estar balanceada
- utilizar contas diferentes

Exemplo:

| Conta | Tipo | Valor |
|---|---|---|
| Cash | Debit | 1000 |
| Revenue | Credit | 1000 |

---

## Append-only ledger

O sistema utiliza o conceito de append-only ledger.

Isso significa que:
- transações não devem ser alteradas
- entries não devem ser removidas
- o histórico financeiro é preservado

Esse modelo reduz inconsistências e mantém integridade histórica dos registros financeiros.

---

## Saldos derivados

Os saldos NÃO são persistidos no banco.

O saldo é calculado dinamicamente a partir das entries registradas.

Exemplo:

```ruby
def balance_cents
  normal_balance_cents - opposite_balance_cents
end
```

Essa abordagem evita:
- sincronização incorreta de saldo
- inconsistência de dados
- problemas de concorrência

---

# Direção das contas

Importante:

- debit NÃO significa saída de dinheiro
- credit NÃO significa entrada de dinheiro

A direção representa o comportamento contábil natural da conta.

---

## Contas debit

Aumentam com entries debit.

Exemplos:
- Cash
- Assets
- Expenses

---

## Contas credit

Aumentam com entries credit.

Exemplos:
- Revenue
- Liabilities
- Equity

---

# Prevenção de transações duplicadas

O sistema possui proteção contra criação acidental de transações duplicadas.

Uma assinatura determinística SHA256 é gerada utilizando:
- nome da transação
- contas utilizadas
- direções
- valores

Exemplo:

```ruby
Digest::SHA256.hexdigest(signature_payload.to_json)
```

O sistema impede transações idênticas dentro de uma janela de tempo configurável.

Isso ajuda a prevenir:
- double-click
- retries rápidos
- múltiplos submits acidentais

---

# Arquitetura

O projeto prioriza:
- simplicidade
- clareza
- código explícito
- baixo acoplamento
- responsabilidades bem definidas

---

# Decisões arquiteturais

## Utilizado

- Rails conventions
- ActiveRecord
- Service Objects
- Controllers enxutos
- Regras de domínio explícitas
- Database constraints
- Saldo derivado
- Ledger append-only

---

## Evitado intencionalmente

O projeto evita complexidade desnecessária como:

- Repository Pattern
- CQRS
- Event Sourcing
- Microservices
- Frontend complexo
- Excesso de abstrações
- Overengineering

---

# Estrutura do projeto

```text
app/
  controllers/
  models/
  services/
    ledger_transactions/
  views/

spec/
  models/
  requests/
  services/
```

---

# Service Objects

A lógica de negócio fica isolada em services.

Principal service:

```ruby
LedgerTransactions::CreateService
```

Responsabilidades:
- validar entries
- validar balanceamento
- impedir duplicidade
- gerar assinatura
- criar transaction
- criar entries

---

# Signature Generator

A prevenção de duplicidade utiliza uma assinatura determinística.

Classe responsável:

```ruby
LedgerTransactions::SignatureGenerator
```

Responsabilidades:
- normalizar dados
- ordenar entries
- gerar hash SHA256 consistente

---

# Estratégia de testes

O projeto utiliza:
- RSpec
- Shoulda Matchers

Os testes focam principalmente em:
- comportamento de domínio
- regras contábeis
- prevenção de duplicidade
- cálculo de saldo
- integridade do ledger

---

# Regras de domínio

## Transações devem ser balanceadas

Total de debits deve ser igual ao total de credits.

---

## Uma transação deve utilizar contas diferentes

Não é permitido debitar e creditar apenas a mesma conta.

---

## O ledger é imutável

Registros financeiros não devem ser alterados após criação.

---

## O saldo é derivado

O saldo é calculado a partir das entries registradas.

---

# Estilo de código

O projeto prioriza:
- simplicidade
- legibilidade
- consistência
- métodos compactos
- abstrações mínimas
- código explícito

---

# Melhorias futuras

Possíveis evoluções:
- idempotency keys reais
- API REST
- autenticação
- Query Objects
- suporte a PostgreSQL
- multi-currency
- auditoria avançada

---

# Autor

Desenvolvido por Marcelo Martins.
