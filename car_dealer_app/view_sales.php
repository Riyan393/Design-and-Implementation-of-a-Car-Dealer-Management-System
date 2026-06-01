<?php include "db.php"; ?>
<!DOCTYPE html>
<html>
<head>
    <title>Sales</title>
    <link rel="stylesheet" href="css/styles.css">
</head>

<body>
<header>Sales Table</header>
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
<h2>All Sales</h2>

<div class="table-container">
<table>
<tr>
    <th>ID</th><th>Car</th><th>Customer</th><th>Staff</th><th>Date</th><th>Price</th><th>Method</th>
</tr>

<?php
$sql = "
SELECT s.*, c.FirstName AS CFirst, c.LastName AS CLast,
       st.FirstName AS SFirst, st.LastName AS SLast
FROM SALES s
JOIN CUSTOMERS c ON s.CustomerID=c.CustomerID
JOIN STAFF st ON s.StaffID=st.StaffID
";
$res = $mysqli->query($sql);

while($r=$res->fetch_assoc()):
?>
<tr>
    <td><?= $r['SaleID'] ?></td>
    <td><?= $r['CarID'] ?></td>
    <td><?= $r['CFirst']." ".$r['CLast'] ?></td>
    <td><?= $r['SFirst']." ".$r['SLast'] ?></td>
    <td><?= $r['SaleDate'] ?></td>
    <td><?= $r['SalePrice'] ?></td>
    <td><?= $r['PaymentMethod'] ?></td>
</tr>
<?php endwhile; ?>
</table>
</div>

</div>

</body>
</html>
