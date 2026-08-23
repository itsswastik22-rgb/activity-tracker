<?php
require "DBcon.php";
if (isset($_GET['id'])) {
    $ID = $_GET['id'];
    $del = "DELETE FROM `activitylist` WHERE `ActID` = '$ID'";
    $exc=mysqli_query($con,$del);
    if ($exc) {
        echo "<script>alert('Activity deleted successfully.'); 
        window.location.href='index.php';</script>";
        exit;
    } else {
        echo "<script>alert('Failed to delete activity.'); 
        window.location.href='index.php';</script>";
        exit;
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Delete Activity</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-5">
    <h2>Confirm Delete</h2>
    <form method="POST" action="delete.php">
        <div class="form-group">
            <label for="activityTitle">Activity Title</label>
            <input type="text" name="t1" class="form-control" id="activityTitle"
                   value="<?php echo $AT; ?>" readonly>
        </div>
        <div class="form-group">
            <label for="activityDesc">Activity Description</label>
            <input type="text" class="form-control" id="activityDesc"
                   value="<?php echo $desc; ?>" readonly>
        </div>
        <button type="submit" class="btn btn-danger">Delete Activity</button>
        <a href="index.php" class="btn btn-dark">Close</a>
    </form>
</div>
</body>
</html>
