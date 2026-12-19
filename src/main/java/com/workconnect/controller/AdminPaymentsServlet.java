
package com.workconnect.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.math.BigDecimal;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.workconnect.dao.AdminDAO;
import com.workconnect.model.AdminPayment;

@WebServlet("/admin/payments")
public class AdminPaymentsServlet extends HttpServlet {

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

            List<AdminPayment> payments =
                dao.getAllPayments();

            BigDecimal totalAmount = BigDecimal.ZERO;

            int successfulPayments = 0;

            for (AdminPayment payment : payments) {

                if ("SUCCESS".equals(payment.paymentStatus())) {

                    totalAmount =
                        totalAmount.add(payment.amount());

                    successfulPayments++;
                }
            }

            request.setAttribute("payments", payments);

            request.setAttribute("totalAmount", totalAmount);

            request.setAttribute(
                "successfulPayments", successfulPayments);

            request.setAttribute(
                "totalTransactions", payments.size());

            request.getRequestDispatcher(
                "/WEB-INF/admin/payments.jsp")
                .forward(request, response);

        } catch (SQLException e) {

            throw new ServletException(e);
        }
    }
}
