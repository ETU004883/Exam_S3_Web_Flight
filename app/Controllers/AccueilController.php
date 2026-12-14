<?php
namespace App\Controllers;

use Flight;

class AccueilController
{
    public function index(): void
    {
        $base = Flight::db()->query('SELECT DATABASE()')->fetchColumn();
        Flight::render('accueil', ['base' => $base]);
    }
}
