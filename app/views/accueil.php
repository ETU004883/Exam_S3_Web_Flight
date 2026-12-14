<?php ob_start(); ?>
<h1>Livraison Moto</h1>
<p>Connexion MySQL OK : <?= htmlspecialchars($base) ?></p>
<?php $content = ob_get_clean(); include __DIR__ . '/layout.php'; ?>
