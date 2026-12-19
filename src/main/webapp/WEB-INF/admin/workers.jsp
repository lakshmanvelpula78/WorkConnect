
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.workconnect.model.WorkerListing"%>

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

    <title>Find Workers | WorkConnect</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/workers.css">

</head>

<body>

<header>

    <h2>WorkConnect</h2>

    <a href="${pageContext.request.contextPath}/user/dashboard">

        Back to Dashboard

    </a>

</header>

<section class="hero">

    <h1>Find Your Professional</h1>

    <p>Find available workers for your daily needs.</p>

</section>

<div class="container">

    <h2>Our Services</h2>

    <div class="categories">

        <div class="category">
            <span>⚡</span>
            Electrician
        </div>

        <div class="category">
            <span>🔧</span>
            Plumber
        </div>

        <div class="category">
            <span>🔨</span>
            Carpenter
        </div>

        <div class="category">
            <span>🎨</span>
            Painter
        </div>

        <div class="category">
            <span>👷</span>
            Construction
        </div>

        <div class="category">
            <span>🧹</span>
            Cleaning
        </div>

    </div>

    <h2 class="section-title">

        Available Workers

    </h2>

    <div class="worker-grid">

    <%
        List<?> workers =
            (List<?>) request.getAttribute("workers");

        if (workers != null && !workers.isEmpty()) {

            for (Object obj : workers) {

                WorkerListing worker =
                        (WorkerListing) obj;
    %>

        <div class="worker-card">

            <div class="worker-icon">

                👷

            </div>

            <h2><%= escapeHtml(worker.name()) %></h2>

            <p class="profession">

                <%= escapeHtml(worker.category()) %>

            </p>

            <p>

                📍 Location:
                <%= escapeHtml(worker.location()) %>

            </p>

            <p>

                Experience:
                <%= worker.experience() %> years

            </p>

            <p class="verified">

                ✓ Admin Approved

            </p>

            <p class="available">

                ● Available for Work

            </p>

            <div class="price">

                ₹<%= worker.hourlyRate().toPlainString() %>

                <span>/ hour</span>

            </div>

            <button class="book-btn"
                    type="button"
                    disabled>

                Book Now

            </button>

            <small class="coming-soon">

                Booking coming soon

            </small>

        </div>

    <%
            }

        } else {
    %>

        <div class="empty">

            <h3>No available workers found.</h3>

            <p>Please check again later.</p>

        </div>

    <% } %>

    </div>

</div>

<footer>

    WorkConnect | Connecting People with Professionals

</footer>

</body>

</html>
