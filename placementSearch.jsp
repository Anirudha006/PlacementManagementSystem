<!DOCTYPE html>
<html>
<head>
    <title>Search Placements</title>

    <!-- fonts -->
<link rel="stylesheet" href="css/luxury-theme.css?v=FINAL">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
</head>

<body class="split-bg">

<div class="page-wrapper">
    <div class="glass-card page-card">

        <h2 class="page-title">Search Placements</h2>

        <form action="placementResult.jsp" method="get" class="form-stack">

            <label>Branch</label>
            <select name="branch">
                <option value="">All Branches</option>
                <option>CSE</option>
                <option>CSE-AI</option>
                <option>CSE-ML</option>
                <option>ECE</option>
                <option>Mechanical</option>
                <option>Civil</option>
            </select>

            <label>Company (optional)</label>
            <input type="text" name="company" placeholder="e.g. Google">

            <label>Year (optional)</label>
            <select name="year">
                <option value="">Any Year</option>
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

            <button type="submit" class="primary-btn">Search</button>

        </form>

        <a href="adminDashboard.jsp" class="back-link">Back to Dashboard</a>

    </div>
</div>

</body>
</html>
