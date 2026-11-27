<?php

/*
 * Carrinho simples guardado na sessao.
 * $_SESSION['carrinho'] = [ produto_id => quantidade, ... ]
 */
class CarrinhoController extends Controller
{
    public function index(): void
    {
        $produtoModel = new Produto();
        $itens = [];
        $total = 0;

        foreach ($_SESSION['carrinho'] ?? [] as $id => $qtd) {
            $p = $produtoModel->buscarPorId((int) $id);
            if (!$p) {
                unset($_SESSION['carrinho'][$id]); // produto foi apagado
                continue;
            }
            $p['qtd'] = $qtd;
            $p['subtotal'] = $p['preco'] * $qtd;
            $total += $p['subtotal'];
            $itens[] = $p;
        }

        $this->view('carrinho/index', ['titulo' => 'Carrinho', 'itens' => $itens, 'total' => $total]);
    }

    public function adicionar(): void
    {
        $id  = (int) ($_POST['produto_id'] ?? 0);
        $qtd = max(1, (int) ($_POST['quantidade'] ?? 1));

        $produto = (new Produto())->buscarPorId($id);
        if (!$produto) {
            $this->redirecionar('home/index');
        }

        $noCarrinho = $_SESSION['carrinho'][$id] ?? 0;

        if ($noCarrinho + $qtd > $produto['estoque']) {
            mensagem('Não temos essa quantidade de "' . $produto['nome'] . '" em estoque.', 'erro');
        } else {
            $_SESSION['carrinho'][$id] = $noCarrinho + $qtd;
            mensagem('"' . $produto['nome'] . '" foi adicionado ao carrinho.');
        }
        $this->redirecionar('carrinho/index');
    }

    public function atualizar(): void
    {
        $produtoModel = new Produto();

        foreach ($_POST['qtd'] ?? [] as $id => $qtd) {
            $id = (int) $id;
            $qtd = (int) $qtd;
            if ($qtd <= 0) {
                unset($_SESSION['carrinho'][$id]);
                continue;
            }
            $p = $produtoModel->buscarPorId($id);
            if ($p) {
                $_SESSION['carrinho'][$id] = min($qtd, (int) $p['estoque']);
            }
        }
        mensagem('Carrinho atualizado.');
        $this->redirecionar('carrinho/index');
    }

    public function remover(): void
    {
        unset($_SESSION['carrinho'][$this->idDaUrl()]);
        $this->redirecionar('carrinho/index');
    }

    // transforma o carrinho em pedido (precisa estar logado como cliente)
    public function finalizar(): void
    {
        $this->exigirCliente();

        if (empty($_SESSION['carrinho'])) {
            $this->redirecionar('carrinho/index');
        }

        $itens = [];
        foreach ($_SESSION['carrinho'] as $id => $qtd) {
            $itens[] = ['produto_id' => $id, 'quantidade' => $qtd];
        }

        $pedido = new Pedido([
            'cliente_id' => $_SESSION['cliente_id'],
            'observacao' => $_POST['observacao'] ?? '',
            'itens'      => $itens,
        ]);

        try {
            $numero = $pedido->cadastrar();
            unset($_SESSION['carrinho']);
            mensagem('Pedido nº ' . $numero . ' realizado! Acompanhe o status em "Meus pedidos".');
            $this->redirecionar('conta/index');
        } catch (Exception $e) {
            mensagem($e->getMessage(), 'erro');
            $this->redirecionar('carrinho/index');
        }
    }
}
