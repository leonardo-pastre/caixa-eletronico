\# Sistema de Caixa Eletrônico



\# Objetivos do Projeto



O sistema simula um caixa eletrônico capaz de:



\- Gerenciar inventário de cédulas

\- Realizar saques

\- Trabalhar com múltiplas estratégias de composição

\- Registrar logs de operações

\- Sugerir valores alternativos

\- Gerenciar contas de usuários

\- Executar testes automatizados



\---



\# Tecnologias Utilizadas



\- Delphi

\- DUnitX

\- Generics.Collections

\- Console Application



\---



\# Arquitetura



O projeto foi dividido em camadas para melhorar:



\- Organização

\- Escalabilidade

\- Manutenção

\- Testabilidade



\## Estrutura



```text

src/

│

├── application/

├── domain/

│   ├── entities/

│   ├── interfaces/

│   ├── services/

│   ├── strategies/

│   ├── factories/

│   └── exceptions/

│

├── infrastructure/

│   ├── notifications/

│   └── repositories/

│

└── shared/



tests/

