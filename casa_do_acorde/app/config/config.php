<?php
// Dados do banco - no XAMPP o padrao e root sem senha
define('DB_HOST', 'localhost');
define('DB_NAME', 'casa_do_acorde');
define('DB_USER', 'root');
define('DB_PASS', '');

define('NOME_LOJA', 'Casa do Acorde');

// pega a pasta onde o projeto esta (ex: /casa_do_acorde), assim nao precisa mudar na mao
$pasta = str_replace('\\', '/', dirname($_SERVER['SCRIPT_NAME']));
define('BASE_URL', rtrim($pasta, '/'));

// pasta onde ficam as imagens enviadas no cadastro de produto
define('PASTA_UPLOADS', __DIR__ . '/../../public/uploads/');

date_default_timezone_set('America/Sao_Paulo');
