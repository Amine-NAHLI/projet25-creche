package com.creche.servlet;

import com.creche.dao.EnfantDAO;
import com.creche.dao.InscriptionDAO;
import com.creche.dao.PresenceDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet({"/inscription", "/mon-enfant"})
public class InscriptionServlet extends HttpServlet {

    private final InscriptionDAO inscriptionDAO = new InscriptionDAO();
    private final EnfantDAO enfantDAO = new EnfantDAO();
    private final PresenceDAO presenceDAO = new PresenceDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        Long parentId = (session != null) ? (Long) session.getAttribute("parentId") : null;

        if (parentId == null) {
            resp.sendRedirect(req.getContextPath() + "/connexion");
            return;
        }

        req.setAttribute("enfants", enfantDAO.findByParentId(parentId));
        req.setAttribute("inscriptions", inscriptionDAO.findByParentId(parentId));
        req.setAttribute("presences", presenceDAO.findByParentId(parentId));
        req.getRequestDispatcher("/WEB-INF/jsp/mon-enfant.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String groupeIdStr = req.getParameter("groupeId");
        String enfantIdStr = req.getParameter("enfantId");

        Long groupeId = Long.parseLong(groupeIdStr);
        Long enfantId = Long.parseLong(enfantIdStr);

        boolean ok = inscriptionDAO.inscrire(enfantId, groupeId);
        HttpSession session = req.getSession();
        if (ok) {
            session.setAttribute("succesInscription", "Enfant inscrit avec succès dans le groupe.");
        } else {
            session.setAttribute("erreurInscription", "Inscription refusée : le groupe est plein (transaction annulée par rollback).");
        }

        resp.sendRedirect(req.getContextPath() + "/groupe?id=" + groupeId);
    }
}
