
<%@ page contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.workconnect.model.AdminBooking"%>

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

    <title>Manage Bookings | WorkConnect</title>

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

    <h1>Manage Bookings</h1>

    <p>Monitor all customer and worker bookings.</p>

    <div class="table-container">

        <table>

            <thead>

                <tr>
                    <th>Booking ID</th>
                    <th>Customer</th>
                    <th>Worker</th>
                    <th>Service</th>
                    <th>Date</th>
                    <th>Time</th>
                    <th>Hours</th>
                    <th>Amount</th>
                    <th>Status</th>
                </tr>

            </thead>

            <tbody>

            <%

                List<?> bookings =
                    (List<?>) request.getAttribute("bookings");

                if (bookings != null && !bookings.isEmpty()) {

                    for (Object obj : bookings) {

                        AdminBooking booking =
                            (AdminBooking) obj;

            %>

                <tr>

                    <td>#<%= booking.id() %></td>

                    <td>
                        <%= escapeHtml(booking.customerName()) %>
                    </td>

                    <td>
                        <%= escapeHtml(booking.workerName()) %>
                    </td>

                    <td>
                        <%= escapeHtml(booking.category()) %>
                    </td>

                    <td><%= booking.bookingDate() %></td>

                    <td><%= booking.bookingTime() %></td>

                    <td><%= booking.hours() %></td>

                    <td>
                        ₹<%= booking.totalAmount().toPlainString() %>
                    </td>

                    <td>

                        <span class="status <%= escapeHtml(booking.status()) %>">

                            <%= escapeHtml(booking.status()) %>

                        </span>

                    </td>

                </tr>

            <%

                    }

                } else {

            %>

                <tr>
                    <td colspan="9">No bookings found.</td>
                </tr>

            <% } %>

            </tbody>

        </table>

    </div>

</div>

</body>
</html>
