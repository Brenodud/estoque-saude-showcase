# Estoque Saúde — estudo de caso sanitizado

> Versão pública de portfólio de um sistema real de controle de estoque para uma rede municipal de saúde.  
> Este repositório **não contém** o código de produção, dados reais, credenciais, nomes de unidades, documentos internos nem o histórico do sistema original.

## Contexto e motivação

Antes, a rede usava o **Hórus**, que não registrava o CPF do paciente que retirava a medicação. Sem esse vínculo, não havia controle confiável de quantos pacientes eram realmente atendidos ao final do mês.

Este sistema nasceu para fechar essa lacuna: registrar a dispensação vinculada ao paciente e, ao mesmo tempo, controlar saldo, movimentações e reposição entre central e unidades.

Pouco tempo depois, o uso do **e-SUS AF** se tornou obrigatório. Como a equipe já estava treinada neste sistema, em vez de trocar o fluxo de trabalho de uma vez, foi criada uma integração para que os registros feitos aqui alimentassem o e-SUS AF.

Na época, ainda não havia acesso liberado a uma API oficial para essa integração. A solução foi mapear as requisições HTTPS da aplicação web — um trabalho de *sniffer*/engenharia reversa do fluxo de rede — e construir um adaptador a partir desse mapa. O uso dessa abordagem foi submetido à autorização dos responsáveis, em vez de ser tratado como atalho informal.

## O problema

Controlar medicamentos e insumos distribuídos entre uma central e várias unidades exige responder, com confiabilidade:

- o que existe em cada unidade;
- o que está vencendo;
- o que precisa ser reposto;
- quem movimentou cada item;
- como conciliar contagem física, entradas, saídas e transferências;
- como importar e tratar dados de sistemas externos sem duplicar registros.

## O que o sistema real faz

- Inventário físico e contagem por unidade.
- Entradas, saídas e transferências com trilha de movimentação.
- Alertas de estoque baixo e vencimento.
- Sugestão de reposição a partir de consumo, saldo e limites configuráveis.
- Importação e reconciliação de dados externos em CSV/API.
- Perfis de acesso por função e por unidade.
- Relatórios operacionais e indicadores para gestão.
- Backup, restauração e rotinas de auditoria.
- Testes automatizados de autenticação, permissões, integridade, importação, backup e regras de estoque.

## Stack

- **Frontend:** React, TypeScript, Vite, Tailwind CSS, TanStack Query, Recharts.
- **Backend:** Node.js, Express, TypeScript, Zod.
- **Dados:** SQLite com Drizzle ORM; migrações e validações tipadas.
- **Segurança:** sessões, controle de acesso por perfil/unidade, rate limit, headers de segurança e logs sanitizados.
- **Qualidade:** testes automatizados por domínio, checagens de integridade e auditoria de dependências/segredos.

## Arquitetura em alto nível

```mermaid
flowchart LR
    U[Usuários das unidades] --> W[Interface web]
    A[Administração] --> W
    W --> API[API com autenticação e permissões]
    API --> R[Regras de estoque]
    R --> DB[(Banco de dados)]
    R --> AL[Alertas e reposição]
    EXT[Dados externos CSV/API] --> IMP[Importação e reconciliação]
    IMP --> DB
    DB --> REP[Relatórios e indicadores]
    DB --> BKP[Backup e restauração]
```

## Decisões de engenharia

1. **Movimentação como fonte de verdade** — saldo não é apenas um número editável; ele deriva de entradas, saídas e ajustes rastreáveis.
2. **Importação idempotente** — reimportar o mesmo arquivo não deve duplicar estoque.
3. **Permissão no servidor** — esconder botão na interface não é controle de acesso.
4. **Validação nas bordas** — payloads externos e formulários passam por schemas antes de tocar o banco.
5. **Backup testável** — rotina de backup sem teste de restauração é só esperança.
6. **Dados sensíveis fora do portfólio** — a versão pública usa somente exemplos sintéticos.

## Exemplo sintético

Veja [`examples/estoque-sintetico.csv`](examples/estoque-sintetico.csv) e consultas de análise em [`examples/consultas.sql`](examples/consultas.sql). Todos os produtos, unidades e quantidades são fictícios.

## O que foi removido nesta versão

- código-fonte de produção;
- nomes reais de município, unidades e usuários;
- URLs, chaves, senhas e configurações de deploy;
- documentos internos de homologação, produção e backup;
- detalhes de integração e de superfície de ataque;
- histórico de commits do repositório privado.

## Autor

**Breno Vasconcelos** — estudante de Sistemas de Informação e desenvolvedor júnior.  
GitHub: https://github.com/Brenodud
