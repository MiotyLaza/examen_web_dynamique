<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>État d'un ordinateur</title>

    <style>

    body{
        font-family:Arial, Helvetica, sans-serif;
        background:#f4f4f4;
    }

    .container{
        width:500px;
        margin:40px auto;
        background:white;
        padding:25px;
        border-radius:8px;
        box-shadow:0 0 10px rgba(0,0,0,.15);
    }

    h2{
        text-align:center;
    }

    label{
        display:block;
        margin-top:15px;
        font-weight:bold;
    }

    select,
    textarea{
        width:100%;
        padding:10px;
        margin-top:5px;
    }

    textarea{
        resize:vertical;
        height:90px;
    }

    button{
        margin-top:20px;
        width:100%;
        padding:12px;
        background:#0d6efd;
        color:white;
        border:none;
        cursor:pointer;
        border-radius:5px;
    }

    button:hover{
        background:#0b5ed7;
    }

    .success{
        background:#d1e7dd;
        color:#0f5132;
        padding:10px;
        border-radius:5px;
        margin-bottom:15px;
    }

    </style>
    <script>
        fetch('http://localhost:8080/ordinateur/ordi/liste')
            .then(response => response.json())
            .then(ordinateurs => {
                const select = document.querySelector('select[name="id_ordinateur"]');
                ordinateurs.forEach(ordinateur => {
                    const option = document.createElement('option');
                    option.value = ordinateur.id;
                    option.textContent = ordinateur.modele.libelle;
                    select.appendChild(option);
                });
            })
            .catch(error => console.error('Erreur lors du chargement des ordinateurs:', error));
    </script>

</head>
<body>

    <div class="container">

    <h2>Changer l'état d'un ordinateur</h2>

    <?php
    if(isset($message)){
        echo "<div class='success'>$message</div>";
    }
    ?>

    <form>

    <label>Ordinateur</label>
    <select name="id_ordinateur" required>
        <option value="">-- Choisir --</option>
    </select>


    <label>État</label>
    <select name="etat" required>
        <option value="">-- Choisir --</option>
        <option value="1">Fonctionnel</option>
        <option value="2">En panne</option>
    </select>

    <label>Date</label>
    <input type="date" name="date">

    <label>Observations</label>
    <textarea name="observations"></textarea>

    <button type="submit">
        Enregistrer
    </button>

    </form>

    </div>

    <script>
        const form = document.querySelector('form');

        form.addEventListener('submit', function(event) {
            event.preventDefault();

            const formData = new FormData(form);
            const params = new URLSearchParams(formData);

            fetch(`http://localhost:8080/ordinateur/ordi/etat?${params.toString()}`)
                .then(response => {
                    if (!response.ok) {
                        throw new Error(`Erreur HTTP : ${response.status}`);
                    }

                    return response.json();
                })
                .then(resultat => {
                    console.log(resultat.message);

                    if (resultat.success) {
                        alert(resultat.message);
                        form.reset();
                    }
                })
                .catch(error => {
                    console.error("Erreur :", error);
                });
        });
    </script>

</body>
</html>