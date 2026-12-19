
package com.workconnect.controller;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.workconnect.dao.AdminDAO;

@WebServlet("/admin/bookings")
public class AdminBookingsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final AdminDAO dao = new AdminDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null
                || !"ADMIN".equals(session.getAttribute("role"))
                || session.getAttribute("adminId") == null) {

            response.sendRedirect(
                request.getContextPath() + "/admin/login.jsp");

            return;
        }

        response.setHeader("Cache-Control", "no-store");

        try {

            request.setAttribute(
                "bookings", dao.getAllBookings());

            request.getRequestDispatcher(
                "/WEB-INF/admin/bookings.jsp")
                .forward(request, response);

        } catch (SQLException e) {

            throw new ServletException(e);
        }
    }
}
