<%@ page import="java.util.List" %>
<%@ page import="dao.PlacementDAO" %>
<%@ page import="model.Placement" %>

<%
    String y = request.getParameter("year");
    int count = -1;
    List<Placement> list = null;

    if (y != null && !y.isEmpty()) {
        int year = Integer.parseInt(y);
        PlacementDAO dao = new PlacementDAO();
        count = dao.countByYear(year);
        list = dao.getByYear(year);
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Placements by Year</title>

    <!-- Fonts -->
<link rel="stylesheet" href="css/luxury-theme.css?v=FINAL">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
</head>

<body class="split-bg">

<div class="page-wrapper">
    <div class="glass-card page-card">

        <h2 class="page-title">Placements by Year</h2>

        <!-- YEAR FORM -->
        <form class="lux-form">
            <label>Select Year</label>
            <select name="year" required>
                <option value="">-- Select Year --</option>
                <option>2015</option>
                <option>2016</option>
                <option>2017</option>
                <option>2018</option>
                <option>2019</option>
                <option>2020</option>
                <option>2021</option>
                <option>2022</option>
                <option>2023</option>
                <option>2024</option>
                <option>2025</option>
            </select>

            <button type="submit" class="primary-btn">Check Placements</button>
        </form>

        <% if (count != -1) { %>
            <div class="result-count">
                Number of students placed in <b><%= y %></b> :
                <span class="count-highlight"><%= count %></span>
            </div>

            <% if (list != null && list.size() > 0) { %>
                <table class="lux-table">
                    <tr>
                        <th>Name</th>
                        <th>Branch</th>
                        <th>Company</th>
                        <th>Package (LPA)</th>
                    </tr>

                    <% for (Placement p : list) { %>
                    <tr>
                        <td><%= p.studentName %></td>
                        <td><%= p.branch %></td>
                        <td><%= p.company %></td>
                        <td><%= p.packageLpa %></td>
                    </tr>
                    <% } %>
                </table>
            <% } else { %>
                <p class="no-data">No students placed in this year.</p>
            <% } %>
        <% } %>

        <a href="adminDashboard.jsp" class="back-link">← Back to Dashboard</a>

    </div>
</div>

</body>
</html>
