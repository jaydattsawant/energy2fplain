<?php
include 'config.php';
$conn = db();
$page = $conn->prepare("SELECT content FROM pages WHERE page_name='home' LIMIT 1");
$page->execute();
$page->bind_result($home_content);
$page->fetch();
$page->close();
?>
<!doctype html>
<html>
<head>
  <meta charset="utf-8">
  <title>The Energy Club</title>
  <link rel="stylesheet" href="assets/style.css">
</head>
<body>
  <header class="topbar">
    <img src="assets/logo.png" class="logo">
    <nav>
      <a href="index.php">Home</a>
      <a href="events.php">Events</a>
      <a href="quiz.php">Quiz</a>
      <a href="about.php">About</a>
      <a href="join.php">Join</a>
      <a href="login.php">Login</a>
    </nav>
  </header>
  <main class="container">
    <?php echo $home_content ?? '<h2>Welcome</h2>'; ?>
  </main>
  <footer class="footer">The Energy Club - Prototype</footer>
</body>
</html>
