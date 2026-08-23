<?php
require 'DBcon.php';
$qur = "SELECT * FROM `activitylist` ORDER BY `ActID` ASC ";
$res = mysqli_query($con, $qur);
?>
<!doctype html>
<html lang="en">

<head>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">

    <title>Activity Tracker</title>
</head>

<body>
    <h1>Daily Life Activity</h1>
    <?php if (mysqli_num_rows($res) > 0): ?>
        <table class="table table-bordered table-striped">
            <thead class="thead-dark">
                <tr>
                    <th>Sl No.</th>
                    <th>Activity</th>
                    <th>Description</th>
                    <th>Actions</th>
                    <th>

                        <form class="form-inline" action="search.php" method="GET">
                            <input name="src" class="form-control mr-sm-2" type="search" placeholder="Search" aria-label="Search">
                            <button class="btn btn-outline-success my-2 my-sm-0" type="submit">Search</button>
                        </form>
                        </nav>
                    </th>
                </tr>
            </thead>
            <tbody>

                <?php
                $i = 1;
                while ($row = mysqli_fetch_assoc($res)): ?>
                    <tr>
                        <td><?php echo $i++; ?></td>
                        <td><?php echo $row['ActTitle']; ?></td>
                        <td><?php echo $row['ActDesc']; ?></td>
                        <td>
                            <a href="update.php ?t1=<?php echo ($row['ActID']); ?>" class="btn btn-outline-primary">Edit</a>
                            <a href="delete.php ?id=<?php echo ($row['ActID']); ?>" class="btn btn-outline-danger">Delete</a>
                        </td>
                    </tr>

                <?php endwhile; ?>
            </tbody>
        </table>
    <?php endif; ?>
    <!-- Button trigger modal -->
    <button type="button" class="btn btn-primary" data-toggle="modal" data-target="#exampleModal">
        Add New Activity
    </button>

    <!-- Modal -->
    <div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalLabel">Modal title</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <form method="POST" action="index.php">
                        <div class="form-group">
                            <label for="exampleInputEmail1">Activity Title</label>
                            <input type="text" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" name="t1">
                        </div>
                        <div class="form-group">
                            <label for="exampleInputPassword1">Activity Descrp.</label>
                            <input type="text" class="form-control" id="exampleInputPassword1" name="d1">
                        </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                    <button type="submit" class="btn btn-primary">Add</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/jquery@3.5.1/dist/jquery.slim.min.js" integrity="sha384-DfXdz2htPH0lsSSs5nCTpuj/zy4C+OGpamoFVy38MVBnE+IbbVYUew+OrCXaRkfj" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-Fy6S3B9q64WdZWQUiU+q4/2Lc9npb8tCaSX9FK7E8HnRr0Jz8D6OP9dO5Vg3Q9ct" crossorigin="anonymous"></script>
</body>

</html>
<?php
require 'DBcon.php';
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $at = $_POST['t1'];
    $ad = $_POST['d1'];
    $new = "INSERT INTO `activitylist` (`ActTitle`,`ActDesc`) 
          VALUES ('$at','$ad')";
    if (mysqli_query($con, $new)) {
        echo "<script>alert('Activity Added Successfully'); 
        window.location.href='index.php';
        </script>";
    } else {
        echo "<script>alert('Error');</script>";
    }
}
?>