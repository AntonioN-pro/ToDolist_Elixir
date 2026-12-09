# Todo List — Elixir e Phoenix LiveView

 **Vídeo de apresentação:** [Assistir ao vídeo](https://drive.google.com/file/d/1Uay9XXi3UXOfdi-495iHoRLh7_--evKn/view?usp=sharing)

Aplicação web de gerenciamento de tarefas desenvolvida como trabalho acadêmico da disciplina de Programação Funcional, utilizando Elixir, Phoenix LiveView, Ecto e SQLite.

## Integrantes

- **ANTONIO NETO DE MOURA MELO**
- **GABRIEL MESQUITA TORRES**

## Tutorial de referência

O desenvolvimento foi baseado no tutorial:

[Como Criar um App Todo List com Elixir e LiveView do Zero](https://lambdageo-edu.github.io/lambdageo-tutorials/elixir/)

## Sobre o projeto

O projeto consiste em uma aplicação web de gerenciamento de tarefas (Todo List), desenvolvida utilizando o ecossistema Elixir e Phoenix.

A aplicação permite que os usuários organizem suas atividades por meio de operações de cadastro, visualização, conclusão e exclusão de tarefas.

O sistema utiliza Phoenix LiveView para proporcionar uma interface reativa, na qual as interações são processadas no servidor e refletidas no navegador sem a necessidade de recarregar a página.

Para garantir a persistência das informações, foi utilizado o Ecto integrado ao banco de dados SQLite.

A interface também conta com estilização utilizando Tailwind CSS e DaisyUI.

## Tecnologias utilizadas

- **Elixir 1.17.2:** linguagem funcional utilizada no desenvolvimento da aplicação.
- **Erlang/OTP 26.2.2:** plataforma de execução do Elixir, baseada na máquina virtual BEAM.
- **Phoenix Framework:** framework utilizado para estruturar a aplicação web.
- **Phoenix LiveView:** tecnologia responsável pela construção de interfaces reativas.
- **Ecto:** biblioteca utilizada para manipulação e persistência dos dados.
- **SQLite:** banco de dados utilizado para armazenar as tarefas.
- **Tailwind CSS:** framework CSS utilizado na estilização.
- **DaisyUI:** biblioteca de componentes visuais integrada ao Tailwind CSS.
- **Git e GitHub:** ferramentas utilizadas para controle de versão e colaboração.

## Funcionalidades

- Cadastro de novas tarefas.
- Listagem das tarefas cadastradas.
- Marcação de tarefas como concluídas.
- Reabertura de tarefas concluídas.
- Exclusão de tarefas.
- Validação dos dados dos formulários.
- Persistência das informações no SQLite.
- Atualização reativa da interface utilizando Phoenix LiveView.

## Estrutura do projeto

A estrutura principal da aplicação está organizada da seguinte maneira:

```text
elixir_todo_list/
├── config/
│   ├── config.exs
│   ├── dev.exs
│   └── test.exs
├── lib/
│   ├── elixir_todo_list/
│   │   ├── application.ex
│   │   ├── repo.ex
│   │   └── task.ex
│   └── elixir_todo_list_web/
│       ├── components/
│       │   └── layouts/
│       ├── live/
│       │   └── todo_live.ex
│       ├── router.ex
│       └── endpoint.ex
├── priv/
│   └── repo/
│       └── migrations/
├── test/
│   ├── elixir_todo_list/
│   └── elixir_todo_list_web/
├── mix.exs
├── mix.lock
└── README.md
```

### Principais módulos

- **Task:** define o schema das tarefas e suas validações por meio de Changesets.
- **Repo:** responsável pela comunicação com o banco de dados SQLite.
- **TodoLive:** gerencia o estado da aplicação, os eventos e a renderização da interface.
- **Router:** define as rotas de acesso à aplicação.
- **Migrations:** responsáveis pela criação e atualização da estrutura do banco de dados.

## Pré-requisitos

Para executar o projeto localmente, é necessário possuir:

- Erlang/OTP 26.2.2 ou superior.
- Elixir 1.17.2 ou superior.
- Node.js e npm.
- Git.

## Instalação e execução

### 1. Clonar o repositório

```bash
git clone https://github.com/AntonioN-pro/ToDolist_Elixir.git
```

Entrar na pasta do projeto:

```bash
cd ToDolist_Elixir
```

### 2. Instalar as dependências

Executar o comando:

```bash
mix deps.get
```

Esse comando realiza o download das dependências necessárias para executar a aplicação.

### 3. Configurar o banco de dados

Para criar e executar as migrations do SQLite, utilize:

```bash
mix ecto.setup
```

Caso seja necessário executar as operações separadamente:

```bash
mix ecto.create
mix ecto.migrate
```

### 4. Iniciar o servidor

Execute:

```bash
mix phx.server
```

Após a inicialização, a aplicação estará disponível no endereço:

http://localhost:4000

### Observação para usuários do Windows

Caso esteja utilizando PowerShell e encontre bloqueios relacionados à política de execução de scripts, utilize `mix.bat` no lugar de `mix`.

Exemplos:

```powershell
mix.bat deps.get
mix.bat ecto.setup
mix.bat precommit
mix.bat phx.server
```

## Testes

O projeto possui testes automatizados para verificar o funcionamento das funcionalidades implementadas.

Para executar a suíte de testes e as verificações de qualidade do projeto, utilize:

```bash
mix precommit
```

No Windows PowerShell:

```powershell
mix.bat precommit
```

## Persistência de dados

As informações das tarefas são armazenadas no banco de dados SQLite por meio do Ecto.

A aplicação utiliza operações de consulta, inserção, atualização e exclusão de registros, garantindo que as tarefas cadastradas permaneçam disponíveis mesmo após o encerramento e a reinicialização do servidor.

## Controle de versão

O desenvolvimento foi organizado de maneira incremental utilizando Git e GitHub, com commits que representam as principais etapas de implementação, desde a configuração inicial do Phoenix até a implementação do CRUD completo e da interface.

## Considerações finais

O desenvolvimento deste projeto proporcionou a aplicação prática dos conceitos de programação funcional utilizando Elixir, além de possibilitar o aprendizado sobre Phoenix LiveView, gerenciamento de estado no servidor, integração com banco de dados por meio do Ecto e construção de interfaces reativas.

A atividade também permitiu exercitar o desenvolvimento colaborativo, o controle de versão e a organização incremental de um projeto de software.