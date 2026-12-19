
<%@ page contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.workconnect.model.AdminUser"%>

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

    <title>Manage Users | WorkConnect</title>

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

    <h1>Manage Users</h1>

    <p>View all registered customers.</p>

    <div class="table-container">

        <table>

            <thead>

                <tr>
                    <th>User ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Location</th>
                </tr>

            </thead>

            <tbody>

            <%

                List<?> users =
                    (List<?>) request.getAttribute("users");

                if (users != null && !users.isEmpty()) {

                    for (Object obj : users) {

                        AdminUser user = (AdminUser) obj;

            %>

                <tr>

                    <td>#<%= user.id() %></td>

                    <td><%= escapeHtml(user.name()) %></td>

                    <td><%= escapeHtml(user.email()) %></td>

                    <td><%= escapeHtml(user.phone()) %></td>

                    <td><%= escapeHtml(user.location()) %></td>

                </tr>

            <%

                    }

                } else {

            %>

                <tr>
                    <td colspan="5">No users found.</td>
                </tr>

            <% } %>

            </tbody>

        </table>

    </div>

</div>

</body>
</html>
