<!-- card de produto, usado na home (recebe $p) -->
<div class="card-produto">
    <a href="<?= url('home/produto') ?>&id=<?= $p['id'] ?>">
        <img src="<?= imagemProduto($p['imagem']) ?>" alt="<?= e($p['nome']) ?>">
    </a>
    <span class="card-categoria"><?= e($p['categoria']) ?></span>
    <a href="<?= url('home/produto') ?>&id=<?= $p['id'] ?>" class="card-nome"><?= e($p['nome']) ?></a>
    <span class="card-marca"><?= e($p['marca']) ?></span>
    <div class="card-preco"><?= dinheiro($p['preco']) ?></div>
    <?php if ($p['estoque'] > 0): ?>
        <small class="parcela">ou 10x de <?= dinheiro($p['preco'] / 10) ?></small>
    <?php else: ?>
        <small class="esgotado">Esgotado</small>
    <?php endif; ?>
</div>
