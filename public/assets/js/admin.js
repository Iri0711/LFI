
// admin.js
function distribuerElementsProgressivement() {
    const container = document.getElementById('container');
    const numItems = 20;
    const delayInterval = 200;

    const containerWidth = container.offsetWidth;
    const containerHeight = container.offsetHeight;
    const centerX = containerWidth / 2;
    const centerY = 0;

    const maxXOffset = containerWidth / 3;

    for (let i = 0; i < numItems; i++) {
        const item = document.createElement('div');
        item.classList.add('item');
        const image = document.createElement("img");
        image.setAttribute("src", "assets/images/top1.png");
        item.appendChild(image);

    
        const randomSize = Math.random() * 60 + 20; 
        item.style.width = `${randomSize}px`;
        item.style.height = `${randomSize}px`;


        item.style.position = 'absolute';
        item.style.left = `${centerX}px`;
        item.style.top = `${centerY}px`;


        const verticalPosition = (i / numItems) * containerHeight;
        const horizontalOffset = (Math.random() - 0.5) * 2 * maxXOffset; 


        item.style.transition = `left 1s ease, top 1s ease, width 1s ease, height 1s ease`;


        setTimeout(() => {
            item.style.left = `${centerX + horizontalOffset}px`; 
            item.style.top = `${verticalPosition}px`;
        }, i * delayInterval);

        container.appendChild(item);
    }
}


document.addEventListener("DOMContentLoaded", function() {
    document.querySelector('.tab').addEventListener('click', function(event) {
        if (event.target && event.target.matches('input[type="button"]#valida')) {
            var id = event.target.getAttribute("id-uti");
            depot(id);
        }
    });
    


    document.getElementById("insertCad").addEventListener("submit", function(event) {
        event.preventDefault();
        console.log('Formulaire soumis');
        

        var formData = new FormData(this);
        fetch('/ajout', {
            method: 'POST',
            body: formData
        })
        .then(response => response.json())
        .then(data => {
            console.log(data);
            
            if (data.success) {
                alert(data.message);
                location.reload();
                
            } else {
                alert(data.message);
            }
        })
        .catch(error => {
            console.error('Erreur:', error);
            alert('url not found.');
        });
        
    });
});

function depot(id){

    var data ={
        id:id,
    };
    fetch('/data_depot', {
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
                location.reload();
        } else {
            alert(data.message);
        }
    })
    .catch(error => {
        console.error('Erreur:', error);
        alert('Une erreur s\'est produite.');
    });
};

    
        
    

