
package com.workconnect.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Locale;
import java.util.UUID;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.workconnect.dao.AdminDAO;

@WebServlet("/admin/login")
public class AdminLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession oldSession = request.getSession(false);

        String token = request.getParameter("adminToken");

        if (oldSession == null || token == null ||
            !token.equals(oldSession.getAttribute("adminToken"))) {

            response.sendError(403);
            return;
        }

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || email.isBlank() ||
            email.length() > 150 ||
            password == null || password.isEmpty() ||
            password.length() > 128) {

            response.sendError(400);
            return;
        }

        email = email.trim().toLowerCase(Locale.ROOT);

        AdminDAO dao = new AdminDAO();

        try {

            int adminId = dao.login(email, password);

            if (adminId != -1) {

                oldSession.invalidate();

                HttpSession session = request.getSession();

                session.setAttribute("adminId", adminId);

                session.setAttribute("role", "ADMIN");

                session.setAttribute("adminToken",
                        UUID.randomUUID().toString());

                session.setMaxInactiveInterval(30 * 60);

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/dashboard");

            } else {

                request.setAttribute("error",
                        "Invalid email or password.");

                request.getRequestDispatcher("/admin/login.jsp")
                       .forward(request, response);
            }

        } catch (SQLException e) {

            log("Admin login failed", e);

            response.sendError(500,
                    "Unable to login.");
        }
    }
}
