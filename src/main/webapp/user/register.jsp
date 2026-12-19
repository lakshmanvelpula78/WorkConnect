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

    <title>User Registration | WorkConnect</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/auth.css">

</head>

<body>

<div class="auth-container">

    <div class="logo">WorkConnect</div>

    <h2>User Registration</h2>

    <p>Create an account to book skilled workers</p>

    <div class="error">${error}</div>

    <form action="${pageContext.request.contextPath}/user/register"
          method="post">

        <input type="hidden" name="userToken"
               value="${sessionScope.userToken}">

        <label>Full Name</label>

        <input type="text" name="name"
               maxlength="100"
               placeholder="Enter your name" required>

        <label>Email Address</label>

        <input type="email" name="email"
               maxlength="150"
               placeholder="Enter email" required>

        <label>Mobile Number</label>

        <input type="tel" name="phone"
               pattern="[0-9]{10}"
               maxlength="10"
               placeholder="Enter mobile number" required>

        <label>Location</label>

        <input type="text" name="location"
               maxlength="100"
               placeholder="Enter your location" required>

        <label>Password</label>

        <input type="password" name="password"
               minlength="15" maxlength="128"
               placeholder="Minimum 15 characters" required>

        <label>Confirm Password</label>

        <input type="password" name="confirmPassword"
               maxlength="128"
               placeholder="Confirm password" required>

        <button type="submit">Register</button>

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