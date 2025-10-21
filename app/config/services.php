<?php

use app\models\CadeauModel;
use app\models\Verification;
use flight\Engine;
use flight\database\PdoWrapper;
use flight\debug\database\PdoQueryCapture;
use Tracy\Debugger;
use app\models\DataModel;

/**
 * @var Engine $app
 */

// Configuration de la connexion à la base de données (ici, MySQL)
$dsn = 'mysql:host=' . $config['database']['host'] . ';dbname=' . $config['database']['dbname'] . ';charset=utf8mb4';

// Utilisation de la classe PdoWrapper pour gérer la base de données
$pdoClass = Debugger::$showBar === true ? PdoQueryCapture::class : PdoWrapper::class;
$app->register('db', $pdoClass, [$dsn, $config['database']['user'] ?? null, $config['database']['password'] ?? null]);

// Enregistrement du modèle DataModel
Flight::map('dataModel', function () {
    return new DataModel(Flight::db());
});

Flight::map('cadeauModel', function () {
    return new CadeauModel(Flight::db());
});
