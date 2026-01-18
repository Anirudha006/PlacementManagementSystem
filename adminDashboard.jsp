<%@ page import="model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="css/luxury-theme.css">
</head>
<body class="pink-bg">

<div class="page-center">
    <div class="glass-card dashboard-card">

        <h1 class="page-title">Admin Dashboard</h1>

        <p class="muted-text">Welcome: <strong><%= user.getUsername() %></strong></p>
        <p class="muted-text">Role: <strong><%= user.getRole() %></strong></p>

        <div class="dashboard-buttons">

            <a href="placementSearch.jsp" class="btn-primary">
                View Placements
            </a>

            <a href="studentsByPackage.jsp" class="btn-primary">
                View Students by Package
            </a>

            <a href="placementsByYear.jsp" class="btn-primary">
                View Placements by Year
            </a>

            <a href="<%= request.getContextPath() %>/LogoutServlet" class="btn-danger">
    Logout
</a>


        </div>

    </div>
</div>

</body>
</html>
