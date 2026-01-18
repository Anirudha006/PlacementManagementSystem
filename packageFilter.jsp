<%@ page import="java.util.List" %>
<%@ page import="dao.PlacementDAO" %>
<%@ page import="model.Placement" %>

<%
    String pkg = request.getParameter("minPackage");
    List<Placement> list = null;

    if (pkg != null && !pkg.isEmpty()) {
        double minPackage = Double.parseDouble(pkg);
        PlacementDAO dao = new PlacementDAO();
        list = dao.getByMinPackage(minPackage);
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Package Filter</title>
<link rel="stylesheet" href="css/luxury-theme.css?v=FINAL">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap" rel="stylesheet">



</head>
<body class="split-bg">

<div class="glass-card">
    <h3>Students with Package ≥ Given LPA</h3>

    <form>
        Enter Minimum Package (LPA):<br>
        <input type="text" name="minPackage" required>
        <br><br>
        <input type="submit" value="Search">
    </form>

    <br>

    <% if (pkg != null) { %>

        <% if (list == null || list.size() == 0) { %>
            <p style="color:red; text-align:center;">
                Sorry, no student with package ≥ <b><%= pkg %></b> LPA exists
            </p>
        <% } else { %>

            <table>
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

    <% } %>

    <br>
    <a href="adminDashboard.jsp">Back to Dashboard</a>
</div>

</body>
</html>
