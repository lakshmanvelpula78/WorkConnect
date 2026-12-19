<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

    


<%
    if (session.getAttribute("adminToken") == null) {
        session.setAttribute("adminToken",
            java.util.UUID.randomUUID().toString());
    }
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Admin Login | WorkConnect</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/auth.css">

</head>

<body>

<div class="auth-container">

    <div class="logo">WorkConnect</div>

    <div class="profile-icon">🛡️</div>

    <h2>Admin Login</h2>

    <p>Authorized administrators only</p>

    <div class="error">${error}</div>

    <form action="${pageContext.request.contextPath}/admin/login"
          method="post">

        <input type="hidden" name="adminToken"
               value="${sessionScope.adminToken}">

        <label>Email Address</label>

        <input type="email" name="email"
               maxlength="150"
               placeholder="Enter admin email" required>

        <label>Password</label>

        <input type="password" name="password"
               maxlength="128"
               placeholder="Enter password" required>

        <button type="submit">
            Login as Admin
        </button>

    </form>

    <a href="../index.jsp" class="home-link">
        Back to Home
    </a>

</div>

</body>
</html>
    