<?php include 'config.php'; ?>
<header class="topbar">
    <img src="assets/logo.png" class="logo">
    <nav>
      <a href="index.php">Home</a>
      <a href="events.php">Events</a>
      <a href="quiz.php">Quiz</a>
      <a href="about.php">About</a>
      <a href="join.php">Join</a>
      <?php if(!empty($_SESSION['user'])): ?>
        <a href="logout.php">Logout (<?php echo htmlspecialchars($_SESSION['user']['userid']); ?>)</a>
      <?php else: ?>
        <a href="login.php">Login</a>
      <?php endif; ?>
    </nav>
  </header>