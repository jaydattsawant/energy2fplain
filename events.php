<?php
include 'config.php';
$conn=db();
$res = $conn->query('SELECT * FROM events ORDER BY event_date DESC');
$events = [];
while($r=$res->fetch_assoc()) $events[] = $r;
?>
<!doctype html><html><head><meta charset="utf-8"><title>Events</title><link rel="stylesheet" href="assets/style.css"></head>
<body>
<?php include 'header_small.php'; ?>
<main class="container">
  <h1>Events</h1>
  <?php foreach($events as $e): ?>
    <div class="event">
      <h3><?php echo htmlspecialchars($e['title']); ?> — <?php echo $e['event_date']; ?></h3>
      <p><?php echo nl2br(htmlspecialchars($e['description'])); ?></p>
      <?php if($e['image']): ?><img src="<?php echo htmlspecialchars($e['image']); ?>" class="eventimg"><?php endif; ?>
    </div>
  <?php endforeach; ?>
</main>
</body></html>
