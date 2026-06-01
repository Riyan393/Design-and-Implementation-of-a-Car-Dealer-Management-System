<?php include "db.php"; ?>
<!DOCTYPE html>
<html>
<head>
    <title>Customers</title>
    <link rel="stylesheet" href="css/styles.css">
</head>

<body>
<header>Customers Table</header>
<div class="navbar">
    <a href="index.php">Home</a>
    <a href="use_cases.php">Use Cases</a>
    <a href="view_cars.php">Cars</a>
    <a href="view_customers.php">Customers</a>
    <a href="view_staff.php">Staff</a>
    <a href="view_sales.php">Sales</a>
    <a href="view_services.php">Services</a>
    <a href="queries.php">Queries</a>
</div>

<div class="container">
<h2>All Customers</h2>
<div class="table-container">
<table>
    <tr>
        <th>ID</th><th>First</th><th>Last</th><th>Address</th><th>City</th><th>Postcode</th><th>Phone</th><th>Email</th>
    </tr>

    <?php
    $result = $mysqli->query("SELECT * FROM CUSTOMERS");
    while ($row = $result->fetch_assoc()):
    ?>
    <tr>
        <td><?= $row['CustomerID'] ?></td>
        <td><?= $row['FirstName'] ?></td>
        <td><?= $row['LastName'] ?></td>
        <td><?= $row['Address'] ?></td>
        <td><?= $row['City'] ?></td>
        <td><?= $row['Postcode'] ?></td>
        <td><?= $row['Phone'] ?></td>
        <td><?= $row['Email'] ?></td>
    </tr>
    <?php endwhile; ?>
</table>
</div>
</div>
</body>
</html>
