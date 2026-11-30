# Casa do Acorde - Loja de Instrumentos Musicais

Trabalho da disciplina de Programação Web: sistema web de uma loja temática feito em PHP 8 com MySQL, usando PDO, orientação a objetos e o padrão MVC.

## Integrantes

- Maria Fernanda Bicalho Veloso

## Tema da loja

Loja de instrumentos musicais e acessórios (violões, guitarras, contrabaixos, teclados, baterias, cordas, cabos etc).

## Descrição do sistema

O sistema tem duas partes:

**Loja (parte pública):** qualquer pessoa pode ver os produtos, buscar pelo nome ou marca, filtrar por categoria e abrir a página de detalhes de cada produto. Para comprar, o cliente coloca os produtos no carrinho e, na hora de finalizar, precisa estar logado (ou criar uma conta). Depois de comprar ele consegue acompanhar o status dos pedidos em "Meus pedidos".

**Painel administrativo:** só entra quem está cadastrado na tabela de usuários (administrador ou funcionário). No painel dá pra gerenciar produtos, categorias, fornecedores, clientes, pedidos e usuários, e tem um dashboard com o resumo das vendas e dos produtos com estoque baixo.

O login é o mesmo para os dois tipos de conta: o sistema procura primeiro nos usuários do painel e depois nos clientes, e manda cada um para a sua área.

## Tecnologias utilizadas

- PHP 8 (testado no 8.2 do XAMPP)
- MySQL / MariaDB
- PDO (prepared statements em todas as consultas)
- HTML, CSS e JavaScript puro (sem framework)
- Apache (XAMPP)
- Git e GitHub

## Estrutura de pastas (MVC)

```
casa_do_acorde/
├── index.php              -> ponto de entrada, faz o roteamento (index.php?r=controller/acao)
├── app/
│   ├── config/config.php  -> dados do banco e constantes
│   ├── core/              -> Conexao (PDO), Model e Controller base, funções auxiliares
│   ├── models/            -> Categoria, Fornecedor, Produto, Cliente, Usuario, Pedido
│   ├── controllers/       -> um controller para cada parte do sistema
│   └── views/             -> telas (separadas por pasta)
├── public/
│   ├── css/               -> loja.css e admin.css
│   ├── js/script.js       -> validações, máscaras, confirmações
│   ├── img/
│   └── uploads/           -> fotos enviadas no cadastro de produto
├── database/
│   └── casa_do_acorde.sql -> script do banco com dados de teste
└── docs/                  -> diagramas, planejamento e prints
```

As rotas seguem o formato `index.php?r=controller/acao`. Exemplo: `index.php?r=produtos/editar&id=3` chama o método `editar()` do `ProdutosController`.

## Diagrama de classes

![Diagrama de classes](docs/diagrama_classes.png)

Todos os models herdam da classe abstrata `Model`, que pega a conexão PDO da classe `Conexao`. Os controllers herdam de `Controller`, que tem os métodos para carregar as views, redirecionar e checar se o usuário está logado.

## Modelo do banco de dados

![Modelo do banco](docs/modelo_banco.png)

Tabelas: `usuarios`, `clientes`, `categorias`, `fornecedores`, `produtos`, `pedidos` e `itens_pedido`.

- `produtos.categoria_id` -> `categorias.id`
- `produtos.fornecedor_id` -> `fornecedores.id` (se o fornecedor for excluído o campo fica NULL)
- `pedidos.cliente_id` -> `clientes.id`
- `itens_pedido.pedido_id` -> `pedidos.id` (apaga em cascata)
- `itens_pedido.produto_id` -> `produtos.id`

O script completo está em [database/casa_do_acorde.sql](database/casa_do_acorde.sql).

## Como instalar e executar

1. Instalar o [XAMPP](https://www.apachefriends.org/) (com PHP 8).
2. Copiar a pasta `casa_do_acorde` para dentro de `C:\xampp\htdocs\`.
3. Abrir o painel do XAMPP e iniciar o **Apache** e o **MySQL**.
4. Entrar em `http://localhost/phpmyadmin`, ir na aba **Importar** (ou SQL) e rodar o arquivo `database/casa_do_acorde.sql`. Ele já cria o banco `casa_do_acorde` com as tabelas e os dados de teste.
5. Acessar `http://localhost/casa_do_acorde`.

Se o MySQL tiver senha ou outro usuário, é só alterar em `app/config/config.php`.

## Usuários para teste

| Tipo | E-mail | Senha |
|------|--------|-------|
| Administrador (painel) | admin@casadoacorde.com | admin123 |
| Funcionário (painel, sem acesso a usuários) | carlos@casadoacorde.com | func123 |
| Cliente (loja) | juliana@email.com | 123456 |

Os outros clientes de teste (`pedro@email.com` e `anaclara@email.com`) também usam a senha `123456`. As senhas ficam salvas no banco com `password_hash()`.

## Funcionalidades implementadas

**Requisitos obrigatórios**

- Página inicial pública com os produtos vindos do banco
- Cadastro de cliente pela própria loja (nome, e-mail, telefone, cidade e senha)
- Login, logout e controle de sessão
- Painel administrativo protegido (quem não está logado é mandado para o login)
- CRUD completo de 6 classes: **Produto, Categoria, Fornecedor, Cliente, Pedido e Usuario**

**Funcionalidades extras**

1. Busca de produtos por nome ou marca
2. Filtro por categoria (na loja e no painel)
3. Página de detalhes do produto
4. Upload de imagem do produto (valida tipo e tamanho, com prévia antes de enviar)
5. Carrinho de compras na sessão
6. Controle de estoque: a compra baixa o estoque, o cancelamento ou exclusão do pedido devolve, e não deixa vender mais do que tem
7. Dashboard com total vendido, vendas por mês, produtos mais vendidos e estoque baixo
8. Validação dos formulários com JavaScript (campos obrigatórios, e-mail, telefone, CNPJ, confirmação de senha) e máscaras de telefone e CNPJ
9. Área "Meus pedidos" para o cliente acompanhar o status
10. Dois níveis de acesso no painel (admin e funcionário)

**Regras de negócio**

- Não é possível excluir categoria que ainda tem produtos.
- Não é possível excluir produto que já foi vendido (para não perder o histórico dos pedidos).
- Não é possível excluir cliente que tem pedidos.
- E-mail de cliente e de usuário não pode repetir; CNPJ do fornecedor também não.
- O preço do produto fica gravado no item do pedido, então se o preço mudar depois o pedido antigo não é alterado.
- Pedido cancelado não pode voltar para outro status.
- O usuário logado não pode excluir a si mesmo nem tirar o próprio nível de admin.
- Gravação do pedido é feita dentro de uma transação: se faltar estoque de algum item, nada é salvo.

## Prints das telas

**Página inicial**

![Home](https://raw.githubusercontent.com/eucxlhx/casa_do_acorde/main/docs/prints/01-home.png?v=2)

**Detalhes do produto**

![Detalhes](docs/prints/02-detalhe-produto.png)

**Filtro por categoria**

![Filtro](docs/prints/03-busca-filtro.png)

**Login e cadastro de cliente**

![Login](docs/prints/04-login.png)
![Cadastro](docs/prints/05-cadastro-cliente.png)

**Carrinho**

![Carrinho](docs/prints/06-carrinho.png)

**Dashboard do painel**

![Dashboard](docs/prints/07-dashboard.png)

**Produtos (listagem e edição)**

![Produtos](docs/prints/08-admin-produtos.png)
![Editar produto](docs/prints/09-admin-form-produto.png)

**Pedidos**

![Pedidos](docs/prints/10-admin-pedidos.png)
![Novo pedido](docs/prints/11-admin-novo-pedido.png)

**Categorias**

![Categorias](docs/prints/12-admin-categorias.png)

## Link do repositório

https://github.com/eucxlhx/casa_do_acorde
