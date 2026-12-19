<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>



<%
    if (session.getAttribute("loginToken") == null) {
        session.setAttribute("loginToken",
            java.util.UUID.randomUUID().toString());
    }
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Worker Login | WorkConnect</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/auth.css">

</head>

<body>

<div class="auth-container">

    <div class="logo">WorkConnect</div>

    <div class="profile-icon">👷</div>

    <h2>Worker Login</h2>

    <p>Welcome back! Login to your worker account.</p>

    <div class="error">${error}</div>

    <form action="${pageContext.request.contextPath}/worker/login"
          method="post">

        <input type="hidden" name="loginToken"
               value="${sessionScope.loginToken}">

        <label>Email Address</label>

        <input type="email"
               name="email"
               placeholder="Enter your email"
               maxlength="150"
               required>

        <label>Password</label>

        <input type="password"
               name="password"
               placeholder="Enter your password"
               maxlength="128"
               required>

        <button type="submit">

            Login as Worker

        </button>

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
    