<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

    


<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Admin Dashboard | WorkConnect</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/dashboard.css">

</head>

<body>

<header>

    <div class="logo">WorkConnect Admin</div>

    <form action="${pageContext.request.contextPath}/admin/logout"
          method="post">

        <input type="hidden" name="adminToken"
               value="${sessionScope.adminToken}">

        <button class="logout" type="submit">
            Logout
        </button>

    </form>

</header>

<div class="sidebar">

    <h3>Admin Panel</h3>

    <a href="${pageContext.request.contextPath}/admin/dashboard">
        Dashboard
    </a>

    

<a href="${pageContext.request.contextPath}/admin/workers">
    Manage Workers
</a>
    <a href="${pageContext.request.contextPath}/admin/workers">
    Worker Approvals
</a>

<a href="${pageContext.request.contextPath}/admin/users">

    👥 Manage Users

</a>

<a href="${pageContext.request.contextPath}/admin/bookings">

    📋 Manage Bookings

</a>

<a href="${pageContext.request.contextPath}/admin/payments">

    💳 Manage Payments

</a>
</div>

<main>

    <section class="welcome">

        <h1>Welcome, Administrator!</h1>

        <p>Manage the WorkConnect platform.</p>

    </section>

    <div class="cards">

        <div class="card">

            <h3>Total Users</h3>

            <h1>${totalUsers}</h1>

        </div>

        <div class="card">

            <h3>Total Workers</h3>

            <h1>${totalWorkers}</h1>

        </div>

        <div class="card">

            <h3>Pending Approvals</h3>

            <h1>${pendingWorkers}</h1>

        </div>

        <div class="card">

            <h3>Approved Workers</h3>

            <h1>${approvedWorkers}</h1>

        </div>

    </div>

    <section class="profile-section">

        <h2>Worker Management</h2>

        <p>
            Review professional profiles and approve
            workers before displaying them to customers.
        </p>

        <p>Worker approval functionality is coming next.</p>

    </section>

</main>

</body>
</html>
    