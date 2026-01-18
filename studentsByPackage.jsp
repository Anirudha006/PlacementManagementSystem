<%@ page import="java.util.*" %>
<%@ page import="dao.PlacementDAO" %>
<%@ page import="model.Placement" %>

<%
    String minPkg = request.getParameter("minPackage");
    List<Placement> list = null;

    if (minPkg != null && !minPkg.isEmpty()) {
        double pkg = Double.parseDouble(minPkg);
        PlacementDAO dao = new PlacementDAO();
        list = dao.getByMinPackage(pkg);
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Students by Package</title>
    <link rel="stylesheet" href="css/luxury-theme.css">
</head>

<body class="split-bg">
<div class="page-wrapper">
<div class="glass-card page-card">

<h2>Students by Package</h2>

<form>
    Minimum Package (LPA):
    <input type="number" step="0.1" name="minPackage" required>
    <br><br>
    <button type="submit"  value="Search" class="btn">Search</button>
</form>

<br>

<% if (list != null) { %>
    <% if (list.size() > 0) { %>
        <table class="lux-table">
            <tr>
                <th>Name</th>
                <th>Branch</th>
                <th>Company</th>
                <th>Year</th>
                <th>Package</th>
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
    <% } else { %>
        <p>No students found above this package.</p>
    <% } %>
<% } %>

<br>
<a href="adminDashboard.jsp" class="btn">Back to Dashboard</a>

</div>
</div>
</body>
</html>
