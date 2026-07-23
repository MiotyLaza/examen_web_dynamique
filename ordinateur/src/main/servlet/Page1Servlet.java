package main.servlet;

import main.model.Database;
import java.io.IOException;
import java.sql.*;
import java.text.SimpleDateFormat;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class Page1Servlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if (req.getSession(false) == null || req.getSession(false).getAttribute("utilisateur") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp?erreur=2");
            return;
        }

        String dateParam = req.getParameter("date");
        if (dateParam == null || dateParam.isBlank()) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Parametre date requis au format dd/MM/yyyy");
            return;
        }

        try {
            java.util.Date d = new SimpleDateFormat("dd/MM/yyyy").parse(dateParam);
            Timestamp dateCible = new Timestamp(d.getTime());

            Connection conn = Database.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "SELECT oe.id_ordinateur, e.libelle AS etat_libelle, oe.id_panne, p.libelle AS panne_libelle " +
                "FROM ordinateur_etat oe " +
                "JOIN etat e ON e.id_etat = oe.id_etat " +
                "LEFT JOIN panne p ON p.id_panne = oe.id_panne " +
                "WHERE DATE(oe.date_changement) = ? " +
                "ORDER BY oe.id_ordinateur, oe.date_changement DESC"
            );
            ps.setDate(1, new java.sql.Date(d.getTime()));

            ResultSet rs = ps.executeQuery();
            int nbFonctionnel = 0;
            int nbNonFonctionnel = 0;
            Map<String, Integer> pannes = new LinkedHashMap<>();
            pannes.put("alimentation", 0);
            pannes.put("disque dur", 0);
            pannes.put("carte mere", 0);

            while (rs.next()) {
                String etat = rs.getString("etat_libelle");
                String panne = rs.getString("panne_libelle");

                if (etat != null && etat.equalsIgnoreCase("Fonctionnel")) {
                    nbFonctionnel++;
                } else {
                    nbNonFonctionnel++;
                    if (panne != null && pannes.containsKey(panne)) {
                        pannes.put(panne, pannes.get(panne) + 1);
                    }
                }
            }

            req.setAttribute("date", dateParam);
            req.setAttribute("nbFonctionnel", nbFonctionnel);
            req.setAttribute("nbNonFonctionnel", nbNonFonctionnel);
            req.setAttribute("pannes", pannes);

            rs.close();
            ps.close();
            conn.close();

            req.getRequestDispatcher("/page1.jsp").forward(req, resp);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
