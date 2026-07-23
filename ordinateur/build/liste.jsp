<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Vector"%>
<%@ page import="main.model.*"%>

<%
    Vector ordinateurs = (Vector) request.getAttribute("ordinateurs");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Liste des ordinateurs</title>

    <style>

        body{
            font-family: Arial;
            margin:40px;
        }

        table{
            width:100%;
            border-collapse:collapse;
        }

        th{
            background:#2c3e50;
            color:white;
            padding:10px;
        }

        td{
            padding:10px;
            border:1px solid #ccc;
        }

        tr:nth-child(even){
            background:#f5f5f5;
        }

        a{
            text-decoration:none;
        }

    </style>

</head>
<body>

    <h2>Liste des ordinateurs</h2>
    <p>Nombre d'ordinateurs : <%= ordinateurs.size() %></p>

    <table>

        <tr>
            <th>ID</th>
            <th>Marque</th>
            <th>Modèle</th>
            <th>Processeur</th>
            <th>RAM</th>
            <th>Stockage</th>
            <th>Actions</th>
        </tr>

    <%
    if(ordinateurs != null){

        for(int i = 0; i < ordinateurs.size(); i++){

            Ordinateur o = (Ordinateur) ordinateurs.get(i);
    %>

        <tr>
            <td><%= o.getId() %></td>
            <td><%= o.getModele().getMarque().getLibelle() %></td>
            <td><%= o.getModele().getLibelle() %></td>
            <td><%= o.getProcesseur() %></td>
            <td><%= o.getRam() %></td>
            <td><%= o.getStockage() %></td>
            <td>
                <a href="<%= request.getContextPath() %>/form-ordi?id_ordinateur=<%= o.getId() %>">
                    Modifier
                </a>
                |
                <a href="<%= request.getContextPath() %>/ordi?id=<%= o.getId() %>" onclick="return confirm('Êtes-vous sûr de vouloir supprimer cet ordinateur ?');">
                    Supprimer
                </a>
        </tr>

    <%
            }

        }
    %>

    </table>

    <br>

    <a href="<%= request.getContextPath() %>/form-ordi">
        Ajouter un ordinateur
    </a>

</body>
</html>