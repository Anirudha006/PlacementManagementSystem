<!DOCTYPE html>
<html>
<head>
    <title>Placement Login</title>
    <link rel="stylesheet" href="css/luxury-theme.css">
</head>
<body class="split-bg">

<div class="glass-card login-card">
    <h2>Placement Login</h2>

<form action="LoginServlet" method="post">
    <input type="text" name="username" placeholder="Username" required>
    <input type="password" name="password" placeholder="Password" required>
    <button type="submit">Login</button>
</form>


    <% if (request.getParameter("error") != null) { %>
        <p style="color:red;">Invalid username or password</p>
    <% } %>
</div>

</body>
</html>
