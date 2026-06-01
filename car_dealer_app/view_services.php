<?php include "db.php"; ?>
<!DOCTYPE html>
<html>
<head>
    <title>Services</title>
    <link rel="stylesheet" href="css/styles.css">
</head>

<body>
<header>Services Table</header>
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
<h2>All Services</h2>

<div class="table-container">
<table>
<tr>
    <th>ID</th><th>Car</th><th>Staff</th><th>Date</th><th>Type</th><th>Cost</th><th>Notes</th>
</tr>

<?php
$sql = "
SELECT s.*, st.FirstName AS FN, st.LastName AS LN
FROM SERVICES s
LEFT JOIN STAFF st ON s.StaffID=st.StaffID
";
$res = $mysqli->query($sql);

while($r=$res->fetch_assoc()):
?>
<tr>
    <td><?= $r['ServiceID'] ?></td>
    <td><?= $r['CarID'] ?></td>
    <td><?= $r['FN']." ".$r['LN'] ?></td>
    <td><?= $r['ServiceDate'] ?></td>
    <td><?= $r['ServiceType'] ?></td>
    <td><?= $r['ServiceCost'] ?></td>
    <td><?= $r['Notes'] ?></td>
</tr>
<?php endwhile; ?>
</table>
</div>

</div>

</body>
</html>
