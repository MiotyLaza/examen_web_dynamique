<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Map" %>
<%
    Integer nbFonctionnel = (Integer) request.getAttribute("nbFonctionnel");
    Integer nbNonFonctionnel = (Integer) request.getAttribute("nbNonFonctionnel");
    Map<String, Integer> pannes = (Map<String, Integer>) request.getAttribute("pannes");
    if (nbFonctionnel == null) nbFonctionnel = 0;
    if (nbNonFonctionnel == null) nbNonFonctionnel = 0;
    if (pannes == null) {
        pannes = new java.util.LinkedHashMap<String, Integer>();
        pannes.put("alimentation", 0);
        pannes.put("disque dur", 0);
        pannes.put("carte mere", 0);
    }
    int alim = pannes.get("alimentation") != null ? pannes.get("alimentation") : 0;
    int disque = pannes.get("disque dur") != null ? pannes.get("disque dur") : 0;
    int carte = pannes.get("carte mere") != null ? pannes.get("carte mere") : 0;
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Statistiques ordinateurs</title>
     <style>
        *{
            font-family:Arial, Helvetica, sans-serif;
        }

        body{
            background:#f4f6f9;
            height:100vh;
        }
        h1{
            color: rgb(55, 3, 103);
        }
        p{
            color: rgb(78, 0, 0);
        }
        h2{
            color: rgb(55, 3, 103);
        }
    </style>
</head>
<body>
    <h1>ETU4257</h1>
    <h1>Statistiques du <%= request.getAttribute("date") %></h1>

    <p>Nombre d'ordinateurs fonctionnels : <%= nbFonctionnel %></p>
    <p>Nombre d'ordinateurs non fonctionnels : <%= nbNonFonctionnel %></p>

    <h2>Liste des pannes</h2>
    <table border="1">
        <tr>
            <th>Type de panne</th>
            <th>Nombre d'ordinateurs</th>
        </tr>
        <tr>
            <td>alimentation</td>
            <td><%= alim %></td>
        </tr>
        <tr>
            <td>disque dur</td>
            <td><%= disque %></td>
        </tr>
        <tr>
            <td>carte mere</td>
            <td><%= carte %></td>
        </tr>
    </table>
</body>
</html>
