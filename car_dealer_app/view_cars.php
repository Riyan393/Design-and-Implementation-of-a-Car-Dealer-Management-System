<?php include "db.php"; ?>
<!DOCTYPE html>
<html>
<head>
    <title>Cars</title>
    <link rel="stylesheet" href="css/styles.css">
</head>

<body>
<header>Cars Table</header>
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
<h2>All Cars</h2>
<div class="table-container">
<table id="dataTable">
    <tr>
        <th onclick="sortTable(0)">CarID</th>
        <th>Make</th>
        <th>Model</th>
        <th>Year</th>
        <th>Colour</th>
        <th>Mileage</th>
        <th>Fuel</th>
        <th>Transmission</th>
        <th>Price</th>
        <th>Status</th>
    </tr>

    <?php
    $result = $mysqli->query("SELECT * FROM CARS");
    while ($row = $result->fetch_assoc()):
    ?>
    <tr>
        <td><?= $row['CarID'] ?></td>
        <td><?= $row['Make'] ?></td>
        <td><?= $row['Model'] ?></td>
        <td><?= $row['Year'] ?></td>
        <td><?= $row['Colour'] ?></td>
        <td><?= $row['Mileage'] ?></td>
        <td><?= $row['FuelType'] ?></td>
        <td><?= $row['Transmission'] ?></td>
        <td><?= $row['Price'] ?></td>
        <td><?= $row['Status'] ?></td>
    </tr>
    <?php endwhile; ?>
</table>
</div>
</div>

</body>
</html>
