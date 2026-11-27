<div class="caixa-form">
    <h2>Entrar</h2>
    <p class="sub">Clientes e funcionários usam o mesmo login.</p>

    <?php if ($erro): ?>
        <div class="alerta alerta-erro"><?= e($erro) ?></div>
    <?php endif; ?>

    <form method="post" action="<?= url('auth/login') ?>" class="js-validar" novalidate>
        <label>E-mail
            <input type="email" name="email" value="<?= e($email) ?>" data-obrigatorio data-tipo="email">
        </label>
        <label>Senha
            <input type="password" name="senha" data-obrigatorio>
        </label>
        <button type="submit" class="botao">Entrar</button>
    </form>

    <p>Ainda não tem conta? <a href="<?= url('auth/cadastro') ?>">Cadastre-se</a></p>
</div>
