<?php

namespace app\controllers;

use app\models\DataModel;
use app\models\Verification;
use Exception;
use Flight;

class DataController
{
    private $model;

    public function __construct()
    {
       
    }

    // Affiche la liste des chauffeurs et des véhicules
    public function getChauVe()
    {   
        $chauffeurs = Flight::dataModel()->getChauffeur();
        $vehicules = Flight::dataModel()->getVehicules();

        Flight::render('home', ['chauffeurs' => $chauffeurs, 'vehicules' => $vehicules]);
    }

   
    // Insère les données d'un trajet
    public function insertTrajet()
    {
        $vehicule = $_POST['vehicule'] ?? '';
        $chauffeur = $_POST['chauffeur'] ?? '';
        $dateDeb = $_POST['dateDeb'] ?? '';
        $dateFin = $_POST['dateFin'] ?? '';
        $distance = $_POST['distance'] ?? '';
        $carburant = $_POST['carburant'] ?? '';
        $recette = $_POST['recette'] ?? '';

        $verif = Flight::verification()->verifyCV($vehicule,$chauffeur,$dateDeb);

        if (
            empty($vehicule) || empty($chauffeur) || empty($dateDeb) ||
            empty($dateFin) || empty($distance) || empty($carburant) || empty($recette)
        ) {
            Flight::render('insertTrajet', ['error' => "Tous les champs sont requis !"]);
            return;
        }

        if($verif != null){
            $success = Flight::dataModel()->insertTrajet($vehicule, $chauffeur, $dateDeb, $dateFin, $distance, $carburant, $recette);

            if ($success) {
                Flight::redirect('/');
            }
        }

         else {
            Flight::render('insertTrajet', ['error' => "Échec de l'insertion des données."]);
        }
    }


    // redirection dans la page insertTrajet
    public function insert()
    {
        Flight::render('insertTrajet');
    }

    // redirection dans insertion de chauffeur-voiture
    public function insertChVe()
    {
        Flight::render('insertCV');
    }

    ///

    public function insert_ve()
    {
        Flight::render('insert_vehicule');
    }

    public function insert_ch()
    {
        Flight::render('insert_chauffeur');
    }

    // rend liste chauffeur voiture 
    public function chauf_v()
    {
        $date = $_POST['daty'] ?? '';
        $result = Flight::dataModel()->getCV($date);
        $rentable = Flight::dataModel()->getTPR($date);
        //    var_dump($result);
    
        foreach ($result as $res){
        
                $valiny[] = Flight::dataModel()->getKRC($res['idV'],$res['idC'],$date);
                // var_dump($valiny);
            
        }
        Flight::render('voiture_chauffeur_pj',['result'=>$result,'valiny'=>$valiny,'rentable'=>$rentable]);
    }

    // rend une insertion dans histoCV
    public function insertcv ()
    {
        $vehicule = $_POST['vehicule'] ?? '';
        $chauffeur = $_POST['chauffeur'] ?? '';
        $date = $_POST['dateCV'] ?? '';

        $verif = Flight::verification()->verifyCV($vehicule,$chauffeur,$date);
        // var_dump($verif);

        if (
            empty($vehicule) || empty($chauffeur) || empty($date)
        ) {
            Flight::render('insertCV', ['error' => "Tous les champs sont requis !"]);
            return;
        }

        if ($verif != null) {
            Flight::render('insertCV', ['error'=> 'Voiture-chauffeur deja existente']);
        }
        else{

            $success = Flight::dataModel()->insertCV($vehicule, $chauffeur, $date);
            if ($success) {
                Flight::redirect('/');
            } else {
                Flight::render('insertCV', ['error' => "Échec de l'insertion des données."]);
            }
        }
        
        
    }

    /// REND LE TOTAL MONTANT BENEFICE

    public function total_m_ve()
    {
        $vehicule = Flight::dataModel()->getallV();
        foreach ($vehicule as $ve){
        
            $valiny[] = Flight::dataModel()->getMBV($ve['idV']);
            // var_dump($valiny);
        
        }
        Flight::render('total_montant_benef_ve',['vehicule'=>$vehicule,'valiny'=>$valiny]);
    }

    /// REND L'INSERTION D'UN NOUVEAU VEHICULE

    public function insert_vehicule()
    {
        $plaque = $_POST['plaque'] ??'';
        $versMin = $_POST['vers'] ??'';

        $result = Flight::dataModel()->insert_vehicule($plaque, $versMin);
        Flight::redirect('/');
        
    }

    public function insert_chauffeur()
    {
        $nom = $_POST['nom'] ??'';
        $annee = $_POST['annee'] ??'';
        $eamil = $_POST['email'] ??'';

        $result = Flight::dataModel()->insert_chauffeur($nom, $annee , $eamil);
       
        Flight::redirect('/');
    }
    
    ///

}
