<?php

// Séparateur de répertoire pour la compatibilité entre systèmes
$ds = DIRECTORY_SEPARATOR;

// Inclure le fichier bootstrap qui prépare l'application
require(__DIR__ . $ds . '..' . $ds . 'app' . $ds . 'config' . $ds . 'bootstrap.php');

// Inclure les routes
require(__DIR__ . $ds . '..' . $ds . 'app' . $ds . 'config' . $ds . 'routes.php');

// Démarrer l'application Flight
Flight::start();
