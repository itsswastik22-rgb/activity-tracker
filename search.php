<?php
require "DBcon.php";
if (isset($_GET['src'])) {
    $search = $_GET['src'];
    $qur4 = "SELECT * FROM `activitylist` WHERE `ActTitle` LIKE '%$search%' OR `ActDesc` LIKE '%$search%';";
    $result = mysqli_query($con, $qur4);
} else {
    echo '
    <script>
    window.location.href="index.php";
    </script>
    ';
    exit();
}
function highlightWords($text, $word)
{
    return preg_replace('#' . preg_quote($word) . '#i', '<mark class="text-black bg-warning">\\0</mark>', $text);
}
?>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Search Results</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css">
</head>
<body>
  <div class="container mt-4">
    <h3>Search Results for "<?php echo $search; ?>"</h3>
<br>
    <table class="table">
      <thead class="thead-dark">
        <tr>
          <th>Sl.No</th>
          <th>Activity</th>
          <th>Description</th>
        </tr>
      </thead>
      <tbody>
        <?php
        $s = 1;
        if (mysqli_num_rows($result) > 0) {
          while ($row = mysqli_fetch_assoc($result)) {
            $highTitle = highlightWords($row['ActTitle'], $search);
            $highDesc = highlightWords($row['ActDesc'], $search);
             echo '<tr>
              <td>' . $s++ . '</td>
              <td>' . $highTitle . '</td>
              <td>' . $highDesc . '</td>
            </tr>';
          }
        } else {
          echo '<tr><td colspan="4">No results found.</td></tr>';
        }
        ?>
      </tbody>
    </table>
    <a href="index.php" class="btn btn-secondary ">Return</a>
  </div>
<script src="https://code.jquery.com/jquery-3.2.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js"></script>
</body>
</html>