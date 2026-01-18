<%@ page import="java.util.List" %>
<%@ page import="dao.PlacementDAO" %>
<%@ page import="model.Placement" %>

<%
    String branch = request.getParameter("branch");
    String company = request.getParameter("company");
    String year = request.getParameter("year");

    PlacementDAO dao = new PlacementDAO();
    List<Placement> list = dao.getByFilters(branch, company, year);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Placement Results</title>

<link rel="stylesheet" href="css/luxury-theme.css?v=FINAL">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
</head>

<body class="split-bg">

<div class="page-wrapper">
    <div class="glass-card page-card wide-card">

        <h2 class="page-title">Placement Results</h2>

        <% if (list == null || list.size() == 0) { %>
            <p class="empty-text">No placement records found</p>
        <% } else { %>

        <table class="lux-table">
            <tr>
                <th>Name</th>
                <th>Branch</th>
                <th>Company</th>
                <th>Year</th>
                <th>Package (LPA)</th>
            </tr>

            <% for (Placement p : list) { %>
            <tr>
                <td><%= p.studentName %></td>
                <td><%= p.branch %></td>
                <td><%= p.company %></td>
                <td><%= p.year %></td>
                <td><%= p.packageLpa %></td>
            </tr>
            <% } %>
        </table>

        <% } %>

        <a href="placementSearch.jsp" class="back-link">Back</a>

    </div>
</div>

</body>
</html>
