<?php if ($busca === '' && $categoriaId === 0): ?>
<section class="banner">
    <div>
        <h2>Seu próximo instrumento está aqui</h2>
        <p>Violões, guitarras, baixos, teclados e tudo de acessório. Loja de bairro, atendimento de quem toca.</p>
        <a href="#produtos" class="botao">Ver produtos</a>
    </div>
</section>
<?php endif; ?>

<div class="com-lateral">

    <aside class="lateral">
        <h3>Categorias</h3>
        <ul>
            <li><a href="<?= url() ?>" class="<?= $categoriaId === 0 ? 'sel' : '' ?>">Todas</a></li>
            <?php foreach ($categorias as $cat): ?>
                <li>
                    <a href="<?= url() ?>&categoria=<?= $cat['id'] ?>" class="<?= $categoriaId == $cat['id'] ? 'sel' : '' ?>">
                        <?= e($cat['nome']) ?> <small>(<?= $cat['total_produtos'] ?>)</small>
                    </a>
                </li>
            <?php endforeach; ?>
        </ul>
    </aside>

    <div>
        <?php if ($destaques): ?>
            <h2 class="titulo-secao">Destaques da semana</h2>
            <div class="grade-produtos">
                <?php foreach ($destaques as $p): ?>
                    <?php require __DIR__ . '/_card.php'; ?>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>

        <h2 class="titulo-secao" id="produtos">
            <?php if ($busca !== ''): ?>
                Resultado para "<?= e($busca) ?>"
            <?php elseif ($categoriaId): ?>
                <?php foreach ($categorias as $cat) if ($cat['id'] == $categoriaId) echo e($cat['nome']); ?>
            <?php else: ?>
                Todos os produtos
            <?php endif; ?>
            <small>(<?= count($produtos) ?>)</small>
        </h2>

        <?php if (!$produtos): ?>
            <p class="vazio">Nenhum produto encontrado. <a href="<?= url() ?>">Ver todos</a></p>
        <?php endif; ?>

        <div class="grade-produtos">
            <?php foreach ($produtos as $p): ?>
                <?php require __DIR__ . '/_card.php'; ?>
            <?php endforeach; ?>
        </div>
    </div>
</div>
