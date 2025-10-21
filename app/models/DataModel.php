<?php

namespace app\models;

use PDO;
use PDOException;
use Exception;

class DataModel
{
    private $db;

    public function __construct($base_db)
    {
        $this->db = $base_db;
    }

    public function getChauffeur()
    {
        try {
            $query = "SELECT * FROM chauffeur";
            $stmt = $this->db->prepare($query);
            $stmt->execute();
            return $stmt->fetchAll(PDO::FETCH_ASSOC);
        } catch (PDOException $e) {
            return ["error" => $e->getMessage()];
        }
    }

    public function getVehicules()
    {
        try {
            $query = "SELECT * FROM vehicule";
            $stmt = $this->db->prepare($query);
            $stmt->execute();
            return $stmt->fetchAll(PDO::FETCH_ASSOC);
        } catch (PDOException $e) {
            return ["error" => $e->getMessage()];
        }
    }

    public function insertTrajet($idV, $idC, $dateDeb, $dateFin, $distance, $carb, $recette)
    {
        try {
            $query = "INSERT INTO trajet (idV, idC, dateDeb, dateFin, distance, carb, recette) 
                      VALUES (:idV, :idC, :dateDeb, :dateFin, :distance, :carb, :recette)";
            $stmt = $this->db->prepare($query);

            return $stmt->execute([
                ':idV' => $idV,
                ':idC' => $idC,
                ':dateDeb' => $dateDeb,
                ':dateFin' => $dateFin,
                ':distance' => $distance,
                ':carb' => $carb,
                ':recette' => $recette
            ]);
        } catch (PDOException $e) {
            return ["error" => $e->getMessage()];
        }
    }

    public function insertCV($idV, $idC, $daty)
    {
        try {
            $query = "INSERT INTO histoCV (idV, idC, daty) VALUES (:idV, :idC, :daty)";
            $stmt = $this->db->prepare($query);

            return $stmt->execute([
                ':idV' => $idV,
                ':idC' => $idC,
                ':daty' => $daty
            ]);
        } catch (PDOException $e) {
            return ["error" => $e->getMessage()];
        }
    }

    /// GET LISTE VEHICULE-CHAUFFEUR (une date donnees)
    public function getCV($date)
    {
        try {

            $query = "SELECT h.idV,h.idC,v.plaque, ch.nom, DATE(h.daty) AS date FROM histoCV h JOIN vehicule v ON h.idV = v.idV JOIN chauffeur ch ON h.idC = ch.idC WHERE DATE(h.daty) = DATE(:dat)";

            $stmt = $this->db->prepare($query);
            $stmt->execute([
                ':dat' => $date
            ]);

            
            return $stmt->fetchAll(PDO::FETCH_ASSOC);
        } catch (PDOException $e) {
            return ["error" => $e->getMessage()];
        }
    }

    /// GET ALL VEHICULE
    public function getallV()
    {
        try {

            $query = "SELECT * from vehicule";

            $stmt = $this->db->prepare($query);
            $stmt->execute();

            
            return $stmt->fetchAll(PDO::FETCH_ASSOC);
        } catch (PDOException $e) {
            return ["error" => $e->getMessage()];
        }
    }



    /// GET KILOMETRE EFFECTUE , MONTANT RECETTE , MONTANT CARBURANT

    public function getKRC($idV, $idC, $daty)
    {
        try {
                $query = "select sum(distance) as km , sum(recette) as recette , sum(carb) as carb from trajet where idV=:idV and idC=:idC and DATE(dateDeb)=DATE(:dat)";
                $stmt = $this->db->prepare($query);
                $stmt->execute([
                    ':idV'=> $idV,
                    ':idC'=> $idC,
                    ':dat'=> $daty

                ]);

                return $stmt->fetch(PDO::FETCH_ASSOC);

        } 
        catch(Exception $e)
        {
            return ['error'=> $e->getMessage()];
        }
    }

    // GET TOTAL MONTANT BENEFICE PAR VEHICULE

    public function getMBV($idV)
    {
        try {
                $query = "select sum(recette) as recette , sum(carb) as carb,(sum(recette)-sum(carb)) as benef from trajet where idV=:idV";
                $stmt = $this->db->prepare($query);
                $stmt->execute([
                    ':idV'=> $idV

                ]);

                return $stmt->fetch(PDO::FETCH_ASSOC);

        } 
        catch(Exception $e)
        {
            return ['error'=> $e->getMessage()];
        }
    }

    /// GET TRAJETS LES PLUS RENTABLES 

    public function getTPR($date)
    {
        try {
                $query = " SELECT idT, (recette - carb) AS benef FROM trajet WHERE DATE(dateDeb) = DATE(:dat) ORDER BY benef DESC LIMIT 10 ;";
                $stmt = $this->db->prepare($query);
                $stmt->execute([
                    ':dat'=> $date

                ]);

                return $stmt->fetchAll(PDO::FETCH_ASSOC);

        } 
        catch(Exception $e)
        {
            return ['error'=> $e->getMessage()];
        }
    }

    ///   INSERTION VEHICULE 

    public function insert_vehicule($plaque , $versMin)
    {
        try {
            $query = 'INSERT into vehicule(plaque,versMin) values (:plaque,:versMin)';
            $stmt = $this->db->prepare($query);
            $stmt->execute([
                ':plaque'=> $plaque,
                ':versMin'=> $versMin
            ]);
        }
        catch(Exception $e){
            return ['error'=> $e->getMessage()];
        }
    }

    public function insert_chauffeur($nom , $annee , $eamil)
    {
        try {
            $query = 'INSERT into chauffeur(nom,anNai,email) values (:nom,:annee,:email)';
            $stmt = $this->db->prepare($query);
            $stmt->execute([
                ':nom'=> $nom,
                ':annee'=> $annee,
                'email'=> $eamil
            ]);
        }
        catch(Exception $e){
            return ['error'=> $e->getMessage()];
        }
    }



    


}
