package com.creche.servlet;

import com.creche.dao.UtilisateurDAO;
import com.creche.model.Utilisateur;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet({"/connexion", "/deconnexion"})
public class AuthServlet extends HttpServlet {

    private final UtilisateurDAO utilisateurDAO = new UtilisateurDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if ("/deconnexion".equals(req.getServletPath())) {
            HttpSession session = req.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            resp.sendRedirect(req.getContextPath() + "/connexion");
            return;
        }
        req.getRequestDispatcher("/WEB-INF/jsp/connexion.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String motDePasse = req.getParameter("motDePasse");

        Utilisateur user = utilisateurDAO.authentifier(email, motDePasse);
        if (user == null) {
            req.setAttribute("erreur", "Email ou mot de passe incorrect.");
            req.getRequestDispatcher("/WEB-INF/jsp/connexion.jsp").forward(req, resp);
            return;
        }

        HttpSession session = req.getSession(true);
        session.setAttribute("utilisateur", user);
        session.setAttribute("role", user.getRole());

        if ("PARENT".equals(user.getRole())) {
            session.setAttribute("parentId", user.getId());
            resp.sendRedirect(req.getContextPath() + "/mon-enfant");
        } else {
            session.removeAttribute("parentId");
            resp.sendRedirect(req.getContextPath() + "/groupes");
        }
    }
}
