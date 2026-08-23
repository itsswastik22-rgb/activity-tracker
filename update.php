<?php
require "DBcon.php";

$AI = "";
$desc = "";
// // Check if title is provided via GET
if (isset($_GET['t1'])) {
  $AI=$_GET['t1'];
    $q = "SELECT * FROM `activitylist` WHERE `ActID` = '$AI'";
    $res = mysqli_query($con, $q);

    if ($res && mysqli_num_rows($res) > 0) {
        $row = mysqli_fetch_assoc($res);
        $desc = $row['ActDesc'];
    } else {
        echo "<script>alert('Activity not found.'); 
        window.location.href='index.php';</script>";
        exit;
    }
}

// Handle form submission
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    if (isset($_POST['t1'], $_POST['d1'])) {
        $Id = $_POST['t1'];
        $description = $_POST['d1'];

        $update = "UPDATE `activitylist` SET `ActDesc` = '$description' WHERE `ActID` = '$Id'";
        if (mysqli_query($con, $update)) {
            echo "<script>alert('Activity updated successfully.'); window.location.href='index.php';</script>";
            exit;
        } else {
            echo "<script>alert('Failed to update activity.'); window.location.href='index.php';</script>";
            exit;
        }
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Activity</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-5">
    <h2>Edit Activity</h2>
    <form method="POST" action="update.php">
        <div class="form-group">
            <label for="activityTitle">Activity ID</label>
            <input  name="t1" class="form-control" id="activityTitle"
            value="<?php echo $AI; ?>" readonly>
        </div>
        <div class="form-group">
            <label for="activityDesc">Activity Description</label>
            <input type="text" name="d1" class="form-control" id="activityDesc"
                   value="<?php echo $desc; ?>" required>
        </div>
        <button type="submit" class="btn btn-primary" >Edit Activity</button>
        <a href="index.php" class="btn btn-outline-dark">Close</a>
    </form>
</div>
</body>
</html>
