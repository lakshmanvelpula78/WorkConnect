<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>


<%
    if (session.getAttribute("userToken") == null) {

        session.setAttribute("userToken",
            java.util.UUID.randomUUID().toString());
    }
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>User Login | WorkConnect</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/auth.css">

</head>

<body>

<div class="auth-container">

    <div class="logo">WorkConnect</div>

    <h2>User Login</h2>

    <p>Find trusted workers near you</p>

    <% if ("1".equals(request.getParameter("registered"))) { %>

        <div class="success">
            Registration successful! Please login.
        </div>

    <% } %>

    <div class="error">${error}</div>

    <form action="${pageContext.request.contextPath}/user/login"
          method="post">

        <input type="hidden" name="userToken"
               value="${sessionScope.userToken}">

        <label>Email Address</label>

        <input type="email" name="email"
               maxlength="150"
               placeholder="Enter email" required>

        <label>Password</label>

        <input type="password" name="password"
               maxlength="128"
               placeholder="Enter password" required>

        <button type="submit">Login</button>

    </form>

    <div class="bottom-text">

        Don't have an account?

        <a href="register.jsp">Register</a>

    </div>

    <a href="../index.jsp" class="home-link">
        Back to Home
    </a>

</div>

</body>
</html>