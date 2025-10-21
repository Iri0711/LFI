// formSubmit.js

document.addEventListener("DOMContentLoaded", function() {
    document.getElementById("depotForm").addEventListener("submit", function(event) {
        event.preventDefault();

        var formData = new FormData(this);

        fetch('/data_validAdmin', {  
            method: 'POST',
            body: formData
        })
        .then(response => response.json())
        .then(data=>{
            // var dep = document.getElementById("solde"); 
            // dep.innerHTML="";       
            // dep.innerHTML = data.depot;
            alert(data.message);
        })
       
    });

    document.getElementById("nombreForm").addEventListener("submit", function(event) {
        event.preventDefault();
        console.log('Formulaire soumis');
        var loader = document.getElementById('loader');
            loader.style.display = 'block';
        
        var formData = new FormData(this);
        setTimeout(function(){
            loader.style.display="none";
            },2000);
        fetch('/get_cadeau', {
            method: 'POST',
            body: formData
        })
        .then(response => response.json())
        .then(data => {
            console.log(data);
            
            if (data.success) {
                var liste = document.getElementById("list");
                liste.innerHTML="";
                distribuerElementsProgressivement(data.result,liste);
                
                var bt=document.getElementById("bouton");
                bt.style.display="block";
                var total=0;
                for(var i in data.result){
                    total=data.result[i].prix;
                }
                bt.onclick = function() {
                    valider(bt.getAttribute("id-uti"), total);
                };
                var titre=document.querySelector("h1");
                titre.innerHTML=""
                titre.innerHTML="Liste des cadeaux selon votre demande";
                
                
            } else {
                alert(data.message);
            }
        })
        .catch(error => {
            console.error('Erreur:', error);
            alert('Une erreur s\'est produite.');
        });
        
    });
        
    
});


// Exemple de code dans script.js pour traiter et afficher les données

function distribuerElementsProgressivement(exampleData,liste) {
    const delayInterval = 300;


    // Utilisation des données JSON injectées depuis PHP
    var result = exampleData; // 'exampleData' contient les données JSON de PHP

    for (var i in result) {
        if (result[i].nom == "Total") {
            var neg = document.getElementById("neg");
            neg.innerHTML="";
            neg.innerHTML = result[i].prix;
            break;
        }

        var genre = result[i].idCT;
        var div = document.createElement("div");
        div.className = "cad";

    
        if (genre == 1) {
            div.setAttribute("style", "background-color:deepskyblue");
        }
        if (genre == 2) {
            div.setAttribute("style", "background-color:pink");
        }
        if (genre == 3) {
            div.setAttribute("style", "background-color:antiquewhite");
        }


        var divimg = document.createElement("div");
        divimg.className = "img";
        var image = document.createElement("img");
        if (result[i].image_path && result[i].image_path !== null && result[i].image_path !== "") {
        
            image.setAttribute("src", result[i].image_path);
        } else {
        
            image.setAttribute("src", "assets/images/top1.png");
        }
        divimg.appendChild(image);
        div.appendChild(divimg);

        var divdesc = document.createElement("div");
        divdesc.className = "desc";
        var descgenre = document.createElement("p");

        // Affectation du genre
        if (genre == 1) {
            descgenre.innerHTML = "garçon";
        }
        if (genre == 2) {
            descgenre.innerHTML = "fille";
        }
        if (genre == 3) {
            descgenre.innerHTML = "tout genre";
        }

        divdesc.appendChild(descgenre);

        var IdC=result[i].idC;
        var descnom = document.createElement("p");
        descnom.innerHTML = result[i].nom;
        divdesc.appendChild(descnom);


        div.appendChild(divdesc);
        
        var divbt = document.createElement("div");
        divbt.className = "bouton";
        var bt = document.createElement("input");
        bt.setAttribute("type", "button");
        bt.setAttribute("bt-valeur",IdC);
        bt.setAttribute("value", "Modifier");

        bt.onclick = (function(idC) {
            return function() {
                changeCadeau(idC, result);
            };
        })(IdC);

        divbt.appendChild(bt);
        div.appendChild(divbt);
        liste.appendChild(div);

        div.style.animationDelay = `${i * delayInterval}ms`; 
    }

}


function changeCadeau(valeur,result){

    var loader = document.getElementById('loader');
        loader.style.display = 'block';

        setTimeout(function(){
            loader.style.display="none";
            },2000);
    var data ={
        valeur:valeur,
        tab:result
    };
    fetch('/get_change', {
        method: 'POST',
        headers:{
            'Content-Type':'application/json'
        },
        body: JSON.stringify(data)
    })
    .then(response => response.json())
    .then(data => {
        console.log(data);
        
        if (data.success) {
            var liste = document.getElementById("list");
            liste.innerHTML="";
            distribuerElementsProgressivement(data.result,liste);
            
            var bt=document.getElementById("bouton");
            bt.style.display="block";
            var total=0;
            for(var i in result){
                total=result[i].prix;
            }
            bt.onclick = function() {
                valider(bt.getAttribute("id-uti"), total);
            };
            var titre=document.querySelector("h1");
            titre.innerHTML=""
            titre.innerHTML="Liste des cadeaux selon votre demande";
            
            
        } else {
            alert(data.message);
        }
    })
    .catch(error => {
        console.error('Erreur:', error);
        alert('Une erreur s\'est produite.');
    });
};

function valider(id,total){

    var loader = document.getElementById('loader');
        loader.style.display = 'block';

        setTimeout(function(){
            loader.style.display="none";
            },2000);
    var data ={
        id:id,
        total:total
    };
    fetch('/validation', {
        method: 'POST',
        headers:{
            'Content-Type':'application/json'
        },
        body: JSON.stringify(data)
    })
    .then(response => response.json())
    .then(data => {
        console.log(data);
        
        if (data.success) {
            
                alert(data.message);
                location.reload( )
        } else {
            alert(data.message);
        }
    })
    .catch(error => {
        console.error('Erreur:', error);
        alert('Une erreur s\'est produite.');
    });
};



