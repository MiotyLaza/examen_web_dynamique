<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Connexion </title>

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:Arial, Helvetica, sans-serif;
        }

        body{
            background:#f4f6f9;
            display:flex;
            justify-content:center;
            align-items:center;
            height:100vh;
        }

        .login-box{
            width:380px;
            background:white;
            padding:35px;
            border-radius:10px;
            box-shadow:0 10px 25px rgba(0,0,0,.15);
        }

        .login-box h1{
            text-align:center;
            margin-bottom:10px;
            color:#333;
        }

        .login-box p{
            text-align:center;
            color:#777;
            margin-bottom:25px;
        }

        .form-group{
            margin-bottom:18px;
        }

        label{
            display:block;
            margin-bottom:6px;
            color:#444;
            font-weight:bold;
        }

        input{
            width:100%;
            padding:12px;
            border:1px solid #ccc;
            border-radius:6px;
            font-size:15px;
        }

        input:focus{
            outline:none;
            border-color:#4CAF50;
        }

        .btn-login{
            width:100%;
            padding:12px;
            border:none;
            background:#4CAF50;
            color:white;
            font-size:16px;
            border-radius:6px;
            cursor:pointer;
            transition:.3s;
        }

        .btn-login:hover{
            background:#43a047;
        }

        .error{
            color:red;
            text-align:center;
            margin-bottom:15px;
            font-weight:bold;
        }

        .footer{
            text-align:center;
            margin-top:20px;
            color:#666;
            font-size:14px;
        }
    </style>

</head>
<body>

<div class="login-box">

    <h1>Parc ordinateurs</h1>
    <p>Connexion à votre compte</p>

    <% String erreur = request.getParameter("erreur"); %>

    <% if(erreur != null && erreur.equals("1")){ %>
        <div class="error">
            Nom d utilisateur ou mot de passe incorrect.
        </div>
    <% } else if(erreur != null && erreur.equals("2")) { %>
        <div class="error">
            Veuillez vous connecter.
        </div>
    <% } %>

    <form action="<%= request.getContextPath() %>/login" method="post">

        <div class="form-group">
            <label>Email</label>
            <input
                type="email"
                name="email"
                placeholder="Votre email"
                required>
        </div>

        <div class="form-group">
            <label>Mot de passe</label>
            <input
                type="password"
                name="mot_de_passe"
                placeholder="Votre mot de passe"
                required>
        </div>

        <button class="btn-login" type="submit">
            Se connecter
        </button>

    </form>

    <div class="footer">
        © 2026 Ordinateur Management. Tous droits réservés.
    </div>

</div>

</body>
</html>