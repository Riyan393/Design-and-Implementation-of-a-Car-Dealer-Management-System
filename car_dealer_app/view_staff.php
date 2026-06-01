<?php include "db.php"; ?>
<!DOCTYPE html>
<html>
<head>
    <title>Staff</title>
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>

<header>Staff Table</header>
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
<h2>All Staff</h2>

<div class="table-container">
<table>
<tr>
    <th>ID</th><th>First</th><th>Last</th><th>Role</th><th>Phone</th><th>Email</th>
</tr>

<?php
$res = $mysqli->query("SELECT * FROM STAFF");
while($r = $res->fetch_assoc()):
?>
<tr>
    <td><?= $r['StaffID'] ?></td>
    <td><?= $r['FirstName'] ?></td>
    <td><?= $r['LastName'] ?></td>
    <td><?= $r['JobTitle'] ?></td>
    <td><?= $r['Phone'] ?></td>
    <td><?= $r['Email'] ?></td>
</tr>
<?php endwhile; ?>

</table>
</div>
</div>

</body>
</html>

