<?php
use App\Controllers\AccueilController;

Flight::route('GET /', [AccueilController::class, 'index']);
