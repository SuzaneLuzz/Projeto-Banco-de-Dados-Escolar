# 🏫 Projeto Banco de Dados Escolar

## 📌 Sobre o projeto

Este projeto consiste no desenvolvimento de um banco de dados relacional para uma instituição de ensino, com o objetivo de organizar e gerenciar informações de alunos, professores, disciplinas, turmas e notas.

O projeto foi desenvolvido utilizando **SQL e SQLite**, aplicando conceitos fundamentais de banco de dados, como criação de tabelas, inserção de registros, chaves primárias, chaves estrangeiras e relacionamentos entre tabelas.

## 🎯 Objetivos

- Criar e estruturar um banco de dados escolar.
- Armazenar informações de alunos e professores.
- Cadastrar disciplinas e turmas.
- Relacionar alunos às suas respectivas turmas.
- Relacionar disciplinas às turmas.
- Registrar e consultar notas dos alunos.
- Praticar comandos SQL e consultas em um banco de dados relacional.

## 🗂️ Estrutura do banco de dados

O banco de dados é composto por **7 tabelas**:

| Tabela | Descrição |
|---|---|
| `Alunos` | Armazena os dados pessoais dos alunos. |
| `Professores` | Armazena os dados dos professores. |
| `Disciplinas` | Registra as disciplinas e seus professores responsáveis. |
| `Turmas` | Armazena as informações das turmas e seus orientadores. |
| `Turma_Disciplinas` | Relaciona as disciplinas às turmas. |
| `Turma_Alunos` | Relaciona os alunos às suas respectivas turmas. |
| `Notas` | Registra as avaliações e notas dos alunos. |

## 🔗 Relacionamentos

O projeto utiliza chaves primárias (`PRIMARY KEY`) e chaves estrangeiras (`FOREIGN KEY`) para estabelecer os relacionamentos entre as tabelas.

Também foram utilizadas chaves primárias compostas nas tabelas `Turma_Disciplinas` e `Turma_Alunos`, permitindo relacionamentos de muitos para muitos (*Many-to-Many*).

## 🛠️ Tecnologias utilizadas

- SQL
- SQLite

## 💻 Conceitos SQL aplicados

Durante o desenvolvimento, foram praticados os seguintes conceitos:

- `CREATE TABLE` — criação de tabelas.
- `INSERT INTO` — inserção de dados.
- `SELECT` — consulta de informações.
- `WHERE` — filtragem de registros.
- `ORDER BY` — ordenação de resultados.
- `PRIMARY KEY` — definição de chaves primárias.
- `FOREIGN KEY` — criação de relacionamentos.
- `DISTINCT` — consulta de valores distintos.

## 📊 Dados do projeto

Foram utilizados dados fictícios para simular o funcionamento de uma instituição de ensino, incluindo alunos, professores, disciplinas, turmas e avaliações.

## 📚 Aprendizados

Com este projeto, pude praticar a criação e organização de um banco de dados relacional, compreender melhor os relacionamentos entre tabelas e desenvolver consultas SQL para recuperar informações de diferentes estruturas.

O projeto também contribuiu para fortalecer meus conhecimentos em SQL e SQLite, servindo como parte do meu portfólio de estudos na área de tecnologia e banco de dados.

---

**Projeto desenvolvido para fins de estudo e prática de SQL.**
