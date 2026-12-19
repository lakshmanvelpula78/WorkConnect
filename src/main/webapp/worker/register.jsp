<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>



<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Worker Registration | WorkConnect</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/auth.css">

</head>

<body>

<div class="auth-container">

    <div class="logo">WorkConnect</div>

    <div class="profile-icon">👷</div>

    <h2>Worker Registration</h2>

    <p>Join WorkConnect and find new job opportunities</p>

    <div class="error">${error}</div>

    <% if ("1".equals(request.getParameter("registered"))) { %>

        <div class="success">
            Registration successful! You can now proceed to login.
        </div>

    <% } %>

    <form action="${pageContext.request.contextPath}/worker/register"
          method="post">

        <label>Email Address</label>

        <input type="email"
               name="email"
               placeholder="Enter your email"
               maxlength="150"
               required>

        <label>Password</label>

        <input type="password"
               name="password"
               placeholder="Enter password"
               minlength="8"
               maxlength="128"
               required>

        <label>Confirm Password</label>

        <input type="password"
               name="confirmPassword"
               placeholder="Confirm password"
               maxlength="128"
               required>

        <button type="submit">
            Register
        </button>

    </form>

    <div class="bottom-text">

        Already have an account?

        <a href="login.jsp">Login</a>

    </div>

    <a href="../index.jsp" class="home-link">
        Back to Home
    </a>

</div>

</body>
</html>
    