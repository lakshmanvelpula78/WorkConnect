
<%@ page contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.workconnect.model.Payment"%>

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

<%
    Payment payment =
        (Payment) request.getAttribute("payment");
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Payment | WorkConnect</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/payment.css">

</head>

<body>

<header>

    <h2>WorkConnect</h2>

    <a href="${pageContext.request.contextPath}/user/bookings">
        My Bookings
    </a>

</header>

<div class="payment-container">

    <h1>Payment Details</h1>

    <div class="demo-message">

        Demo Mode — No real money will be transferred.

    </div>

    <div class="details">

        <p>
            <strong>Booking ID:</strong>
            #<%= payment.bookingId() %>
        </p>

        <p>
            <strong>Worker:</strong>
            <%= escapeHtml(payment.workerName()) %>
        </p>

        <p>
            <strong>Service:</strong>
            <%= escapeHtml(payment.category()) %>
        </p>

    </div>

    <div class="total">

        <p>Total Amount</p>

        <h1>₹<%= payment.amount().toPlainString() %></h1>

    </div>

    <form action="${pageContext.request.contextPath}/user/payment"
          method="post">

        <input type="hidden"
               name="bookingId"
               value="<%= payment.bookingId() %>">

        <input type="hidden"
               name="paymentToken"
               value="${sessionScope.paymentToken}">

        <h3>Select Payment Method</h3>

        <label class="method">

            <input type="radio"
                   name="paymentMethod"
                   value="UPI" checked>

            UPI

        </label>

        <label class="method">

            <input type="radio"
                   name="paymentMethod"
                   value="CARD">

            Debit / Credit Card

        </label>

        <label class="method">

            <input type="radio"
                   name="paymentMethod"
                   value="NET_BANKING">

            Net Banking

        </label>

        <button type="submit">

            Simulate Payment
            ₹<%= payment.amount().toPlainString() %>

        </button>

    </form>

    <a class="back-link"
       href="${pageContext.request.contextPath}/user/bookings">

        Back to My Bookings

    </a>

</div>

</body>
</html>
