<?php include "db.php"; ?>
<!DOCTYPE html>
<html>
<head>
    <title>Task 5 Queries</title>
    <link rel="stylesheet" href="css/styles.css">
</head>

<body>

<header>Task 5 – SQL Queries</header>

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
    <h2>Run Predefined Queries</h2>

    <div class="card"><h3>1. Cars available for sale</h3> <a class="btn" href="queries.php?run=1">Run</a></div>
    <div class="card"><h3>2. Cars that have been sold</h3> <a class="btn" href="queries.php?run=2">Run</a></div>
    <div class="card"><h3>3. Total sales revenue generated</h3> <a class="btn" href="queries.php?run=3">Run</a></div>
    <div class="card"><h3>4. Sales made by Muhammad Qasim (StaffID = 1)</h3> <a class="btn" href="queries.php?run=4">Run</a></div>
    <div class="card"><h3>5. Cars with past service records</h3> <a class="btn" href="queries.php?run=5">Run</a></div>
    <div class="card"><h3>6. Cars serviced after being sold</h3> <a class="btn" href="queries.php?run=6">Run</a></div>
    <div class="card"><h3>7. Customer purchase histories</h3> <a class="btn" href="queries.php?run=7">Run</a></div>
    <div class="card"><h3>8. Count of cars sold by each staff member</h3> <a class="btn" href="queries.php?run=8">Run</a></div>
    <div class="card"><h3>9. Cars due for service before a calculated date</h3> <a class="btn" href="queries.php?run=9">Run</a></div>
    <div class="card"><h3>10. Most frequently serviced cars</h3> <a class="btn" href="queries.php?run=10">Run</a></div>
</div>

<?php
if (!isset($_GET['run'])) exit;

$run = intval($_GET['run']);

// Query Descriptions
$descriptions = [
    1 => "List all cars available for sale.",
    2 => "List all cars that have been sold.",
    3 => "Calculate the total revenue generated from sales.",
    4 => "List all sales made by staff member Muhammad Qasim (StaffID = 1).",
    5 => "List all cars with past service records.",
    6 => "List cars that received service after the sale date.",
    7 => "Show full customer purchase histories.",
    8 => "Count how many cars each staff member has sold.",
    9 => "Find cars that are due for service based on last service date.",
    10 => "Identify the most frequently serviced cars."
];

// SQL Statements (exactly as given)
$queries = [
    1 => "SELECT CarID, Make, Model, Year, Colour, Price FROM CARS WHERE Status = 'Available';",

    2 => "SELECT s.SaleID, c.Make, c.Model, s.SaleDate, s.SalePrice
          FROM SALES s
          JOIN CARS c ON s.CarID = c.CarID
          ORDER BY s.SaleDate DESC;",

    3 => "SELECT SUM(SalePrice) AS Total_Revenue FROM SALES;",

    4 => "SELECT s.SaleID, cu.FirstName AS Customer, ca.Make, ca.Model, s.SalePrice, s.SaleDate
          FROM SALES s
          JOIN CUSTOMERS cu ON s.CustomerID = cu.CustomerID
          JOIN CARS ca ON s.CarID = ca.CarID
          WHERE s.StaffID = 1;",

    5 => "SELECT sv.ServiceID, ca.Make, ca.Model, sv.ServiceDate, sv.ServiceType, sv.ServiceCost
          FROM SERVICES sv
          JOIN CARS ca ON sv.CarID = ca.CarID
          WHERE sv.ServiceDate < CURDATE()
          ORDER BY sv.ServiceDate DESC;",

    6 => "SELECT ca.CarID, ca.Make, ca.Model, s.ServiceDate, s.ServiceType
          FROM SERVICES s
          JOIN CARS ca ON s.CarID = ca.CarID
          JOIN SALES sl ON sl.CarID = ca.CarID
          WHERE s.ServiceDate > sl.SaleDate;",

    7 => "SELECT cu.CustomerID, cu.FirstName, cu.LastName, ca.Make, ca.Model, sl.SaleDate, sl.SalePrice
          FROM CUSTOMERS cu
          JOIN SALES sl ON cu.CustomerID = sl.CustomerID
          JOIN CARS ca ON ca.CarID = sl.CarID
          ORDER BY cu.CustomerID, sl.SaleDate;",

    8 => "SELECT st.StaffID, st.FirstName, st.LastName, COUNT(s.SaleID) AS TotalCarsSold
          FROM STAFF st
          LEFT JOIN SALES s ON st.StaffID = s.StaffID
          GROUP BY st.StaffID, st.FirstName, st.LastName
          ORDER BY TotalCarsSold DESC;",

    9 => "SELECT c.CarID, c.Make, c.Model, MAX(s.ServiceDate) AS LastServiceDate
          FROM CARS c
          JOIN SERVICES s ON c.CarID = s.CarID
          GROUP BY c.CarID, c.Make, c.Model
          HAVING MAX(s.ServiceDate) < DATE_SUB(CURDATE(), INTERVAL -30 DAY);",

    10 => "SELECT ca.Make, ca.Model, COUNT(s.ServiceID) AS ServiceCount
           FROM SERVICES s
           JOIN CARS ca ON ca.CarID = s.CarID
           GROUP BY ca.Make, ca.Model
           ORDER BY ServiceCount DESC;"
];

$sql = $queries[$run];
$desc = $descriptions[$run];

$res = $mysqli->query($sql);
?>

<div class="container">
    <h2>Query Result</h2>

    <div class="card">
        <h3>English Description:</h3>
        <p><?= $desc ?></p>
    </div>

    <div class="card">
        <h3>SQL Statement:</h3>
        <pre><?= $sql ?></pre>
    </div>

    <div class="table-container">
        <table>
            <?php
            if ($res->num_rows > 0) {
                $printedHeader = false;
                while ($row = $res->fetch_assoc()) {
                    if (!$printedHeader) {
                        echo "<tr>";
                        foreach ($row as $key => $val)
                            echo "<th>$key</th>";
                        echo "</tr>";
                        $printedHeader = true;
                    }

                    echo "<tr>";
                    foreach ($row as $val)
                        echo "<td>$val</td>";
                    echo "</tr>";
                }
            } else {
                echo "<tr><td>No data found</td></tr>";
            }
            ?>
        </table>
    </div>

</div>

</body>
</html>
