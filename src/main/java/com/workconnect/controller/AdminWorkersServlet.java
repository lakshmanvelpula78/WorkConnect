
package com.workconnect.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.workconnect.dao.AdminDAO;
import com.workconnect.model.WorkerReview;

@WebServlet("/admin/workers")
public class AdminWorkersServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // Display all workers

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("adminId") == null ||
            !"ADMIN".equals(session.getAttribute("role"))) {

            response.sendRedirect(request.getContextPath()
                    + "/admin/login.jsp");

            return;
        }

        response.setHeader("Cache-Control", "no-store");

        AdminDAO dao = new AdminDAO();

        try {

            List<WorkerReview> workers =
                    dao.getAllWorkers();

            request.setAttribute("workers", workers);

            request.getRequestDispatcher(
                    "/WEB-INF/admin/workers.jsp")
                    .forward(request, response);

        } catch (SQLException e) {

            throw new ServletException(
                    "Unable to retrieve workers", e);
        }
    }

    // Approve or reject worker

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("adminId") == null ||
            !"ADMIN".equals(session.getAttribute("role"))) {

            response.sendRedirect(request.getContextPath()
                    + "/admin/login.jsp");

            return;
        }

        String token = request.getParameter("adminToken");

        if (token == null ||
            !token.equals(session.getAttribute("adminToken"))) {

            response.sendError(403);
            return;
        }

        String action = request.getParameter("action");

        String status;

        if ("approve".equals(action)) {

            status = "APPROVED";

        } else if ("reject".equals(action)) {

            status = "REJECTED";

        } else {

            response.sendError(400);
            return;
        }

        try {

            int workerId = Integer.parseInt(
                    request.getParameter("workerId"));

            if (workerId <= 0) {

                response.sendError(400);
                return;
            }

            AdminDAO dao = new AdminDAO();

            boolean updated =
                dao.updateWorkerStatus(workerId, status);

            if (!updated) {

                response.sendError(404);
                return;
            }

            response.sendRedirect(request.getContextPath()
                    + "/admin/workers?updated=1");

        } catch (NumberFormatException e) {

            response.sendError(400);

        } catch (SQLException e) {

            throw new ServletException(
                    "Unable to update worker status", e);
        }
    }
}
