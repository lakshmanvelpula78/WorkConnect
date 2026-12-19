
<%@ page contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.workconnect.model.AdminPayment"%>

<%!
    private String escapeHtml(String value) {

        if (value == null) return "";

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Manage Payments | WorkConnect</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin-management.css">

</head>

<body>

<header>

    <h2>WorkConnect Admin</h2>

    <a href="${pageContext.request.contextPath}/admin/dashboard">
        Back to Dashboard
    </a>

</header>

<div class="container">

    <h1>Manage Payments</h1>

    <p>Monitor all demo payment transactions.</p>

    <div class="summary-grid">

        <div class="summary-card">

            <h3>Total Transactions</h3>

            <h2>${totalTransactions}</h2>

        </div>

        <div class="summary-card">

            <h3>Successful Payments</h3>

            <h2>${successfulPayments}</h2>

        </div>

        <div class="summary-card">

            <h3>Total Demo Payment Volume</h3>

            <h2 class="green">₹${totalAmount}</h2>

        </div>

    </div>

    <div class="notice">

        All transactions are simulated.
        No real money has been transferred.

    </div>

    <div class="table-container">

        <table>

            <thead>

                <tr>
                    <th>Payment ID</th>
                    <th>Booking ID</th>
                    <th>Customer</th>
                    <th>Worker</th>
                    <th>Amount</th>
                    <th>Method</th>
                    <th>Transaction ID</th>
                    <th>Date</th>
                    <th>Status</th>
                </tr>

            </thead>

            <tbody>

            <%

                List<?> payments =
                    (List<?>) request.getAttribute("payments");

                if (payments != null && !payments.isEmpty()) {

                    for (Object obj : payments) {

                        AdminPayment payment =
                            (AdminPayment) obj;

            %>

                <tr>

                    <td>#<%= payment.id() %></td>

                    <td>#<%= payment.bookingId() %></td>

                    <td>
                        <%= escapeHtml(payment.customerName()) %>
                    </td>

                    <td>
                        <%= escapeHtml(payment.workerName()) %>
                    </td>

                    <td>
                        ₹<%= payment.amount().toPlainString() %>
                    </td>

                    <td>
                        <%= escapeHtml(payment.paymentMethod()) %>
                    </td>

                    <td>
                        <%= escapeHtml(payment.transactionId()) %>
                    </td>

                    <td>
                        <%= payment.paidAt() == null
                            ? "-" : payment.paidAt() %>
                    </td>

                    <td>

                        <span class="status <%= escapeHtml(payment.paymentStatus()) %>">

                            <%= escapeHtml(payment.paymentStatus()) %>

                        </span>

                    </td>

                </tr>

            <%

                    }

                } else {

            %>

                <tr>
                    <td colspan="9">No payments found.</td>
                </tr>

            <% } %>

            </tbody>

        </table>

    </div>

</div>

</body>
</html>
