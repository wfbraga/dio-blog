<div align="center">
	<h1>dio-blog</h1>
	<p>Projeto do Bootcamp <strong>Ruby on Rails</strong> da <a href="https://www.dio.me" target="_blank">DIO (Digital Innovation One)</a></p>
	<p>Inspirado na famosa demonstração de David Heinemeier Hansson (DHH) sobre como criar um blog em ~15 minutos com Rails.</p>
</div>

## Sobre o projeto

Este repositório implementa um pequeno blog em Ruby on Rails, servindo como exercício prático para reforçar os conceitos fundamentais do framework: MVC, rotas, Active Record, helpers, layouts, assets e geração de scaffolds. A ideia é replicar de forma educativa o fluxo mostrado por DHH, mas sem copiar conteúdo textual nem trechos proprietários — apenas a abordagem (criar um modelo `Post`, CRUD e exibir posts publicados).

## Objetivos didáticos

- Entender convenções e produtividade do Rails.
- Manipular migrations e o ciclo de banco de dados.
- Trabalhar com rotas e namespaces (ex.: área administrativa sob `/admin`).
- Usar `published_at` para controlar visibilidade de posts.
- Introdução leve a Hotwire (Turbo + Stimulus) já incluído via gems padrão.

## Stack principal

| Componente | Versão / Observação |
|------------|----------------------|
| Ruby       | Recomenda-se >= 3.2 (ver ambiente local) |
| Rails      | `~> 8.1.0` |
| Banco      | PostgreSQL |
| Server     | Puma |
| Assets     | Importmap + Propshaft |
| Hotwire    | Turbo / Stimulus |
| Testes     | Minitest (padrão Rails) |

## Pré-requisitos

- Ruby instalado (rbenv ou asdf recomendados).
- PostgreSQL em execução e com usuário local acessível.
- Bundler (`gem install bundler`) se ainda não instalado.
- (Opcional) Docker + Kamal para explorar deploy conteinerizado.

## Setup rápido

```bash
git clone https://github.com/wfbraga/dio-blog.git
cd dio-blog
bundle install
bin/rails db:setup   # cria, migra e popula seeds
bin/rails server     # inicia servidor em http://localhost:3000
```

Abra o navegador em `http://localhost:3000` para ver a página inicial do blog.

### Ambiente de desenvolvimento

Rodar testes:
```bash
bin/rails test
```

Console Rails (útil para inspeção de registros):
```bash
bin/rails console
```

### Estrutura resumida

```
app/
	models/       # Post, ApplicationRecord
	controllers/  # BlogController (público), PostsController (admin CRUD)
	views/        # Templates ERB para blog e posts
	javascript/   # Stimulus + Turbo (importmap)
config/         # Inicializadores, database.yml, rotas
db/             # Migrations e schema.rb
test/           # Testes Minitest de controllers e models
```

## Publicação de Posts

Cada registro `Post` pode ter um campo `published_at`. O escopo `published` filtra posts com data anterior ou igual ao momento atual (podendo ser ajustado para critérios como "antes de amanhã"). Exemplo no console:

```ruby
Post.published.order(published_at: :desc)
```

Área administrativa acessível em:

```
/admin/posts
```

## Inspiração (DHH)

O projeto é inspirado no screencast / demonstração clássica de criação rápida de um blog em Rails por David Heinemeier Hansson. Não há reprodução literal de texto ou trechos protegidos; o propósito é educacional dentro do Bootcamp DIO.

## Próximos passos sugeridos

- Adicionar autenticação para restringir criação/edição (Devise ou Auth básico).
- Paginar listagem de posts (Pagy ou Kaminari).
- Adicionar testes de sistema com Capybara para fluxo completo.
- Ajustar escopo de publicação para timezone (`Time.zone.tomorrow`).
- Integração de Active Storage para imagens destacadas.

## Contribuição

Pull requests são bem-vindos. Para mudanças maiores, abra antes uma issue descrevendo a proposta. Mantenha mensagens de commit objetivas em português.

## Licença

Se não especificado de outra forma, considere uso livre para fins educacionais. Adicione uma licença explícita (MIT, Apache 2.0, etc.) se for evoluir o projeto.

---
Feito durante o Bootcamp Ruby on Rails da DIO.
