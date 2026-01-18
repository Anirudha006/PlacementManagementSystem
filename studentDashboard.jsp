<%@ page import="model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<h2>Student Dashboard</h2>
<p>Welcome <%= user.getUsername() %></p>
