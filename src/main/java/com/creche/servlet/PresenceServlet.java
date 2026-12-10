package com.creche.servlet;

import com.creche.dao.PresenceDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/presence")
public class PresenceServlet extends HttpServlet {

    private final PresenceDAO presenceDAO = new PresenceDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String groupeIdStr = req.getParameter("groupeId");
        String action = req.getParameter("action");

        if ("depart".equals(action)) {
            Long presenceId = Long.parseLong(req.getParameter("presenceId"));
            presenceDAO.pointerDepart(presenceId);
        } else {
            Long enfantId = Long.parseLong(req.getParameter("enfantId"));
            presenceDAO.pointerArrivee(enfantId);
        }

        resp.sendRedirect(req.getContextPath() + "/groupe?id=" + groupeIdStr);
    }
}
