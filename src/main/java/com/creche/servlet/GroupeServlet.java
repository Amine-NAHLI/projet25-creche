package com.creche.servlet;

import com.creche.dao.EnfantDAO;
import com.creche.dao.GroupeDAO;
import com.creche.dao.PresenceDAO;
import com.creche.model.Groupe;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet({"/groupes", "/groupe"})
public class GroupeServlet extends HttpServlet {

    private final GroupeDAO groupeDAO = new GroupeDAO();
    private final EnfantDAO enfantDAO = new EnfantDAO();
    private final PresenceDAO presenceDAO = new PresenceDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();

        if ("/groupes".equals(path)) {
            List<Groupe> groupes = groupeDAO.findAll();
            req.setAttribute("groupes", groupes);
            req.getRequestDispatcher("/WEB-INF/jsp/groupes.jsp").forward(req, resp);
            return;
        }

        // F4 : GET /groupe?id=
        String idParam = req.getParameter("id");
        Long id = null;
        if (idParam != null && !idParam.isBlank()) {
            try {
                id = Long.parseLong(idParam);
            } catch (NumberFormatException ignored) {
                id = null;
            }
        }

        Groupe groupe = groupeDAO.findById(id);
        if (groupe == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Groupe introuvable");
            return;
        }

        req.setAttribute("groupe", groupe);
        req.setAttribute("enfants", enfantDAO.findAll());
        req.setAttribute("presences", presenceDAO.findByGroupeAndDate(groupe.getId(), LocalDate.now()));
        req.getRequestDispatcher("/WEB-INF/jsp/groupe.jsp").forward(req, resp);
    }
}
