
package com.workconnect.controller;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.workconnect.dao.AdminDAO;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("adminId") == null ||
            !"ADMIN".equals(session.getAttribute("role"))) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/login.jsp");

            return;
        }

        response.setHeader("Cache-Control", "no-store");

        AdminDAO dao = new AdminDAO();

        try {

            request.setAttribute("totalUsers",
                    dao.countUsers());

            request.setAttribute("totalWorkers",
                    dao.countWorkers());

            request.setAttribute("pendingWorkers",
                    dao.countPendingWorkers());

            request.setAttribute("approvedWorkers",
                    dao.countApprovedWorkers());

            request.getRequestDispatcher(
                    "/WEB-INF/admin/dashboard.jsp")
                   .forward(request, response);

        } catch (SQLException e) {

            throw new ServletException(
                    "Unable to load dashboard", e);
        }
    }
}
