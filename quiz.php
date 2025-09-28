<?php
include 'config.php';
$conn=db();
$res=$conn->query('SELECT * FROM quiz ORDER BY id DESC');
$qs=[];
while($r=$res->fetch_assoc()) $qs[]=$r;
?>
<!doctype html><html><head><meta charset="utf-8"><title>Quiz</title><link rel="stylesheet" href="assets/style.css"></head>
<body>
<?php include 'header_small.php'; ?>
<main class="container">
  <h1>Quiz (MCQ)</h1>
  <?php foreach($qs as $q): ?>
    <div class="quizq" data-correct="<?php echo $q['correct']; ?>">
      <p class="question"><?php echo htmlspecialchars($q['question']); ?></p>
      <ol type="A">
        <li><?php echo htmlspecialchars($q['optionA']); ?></li>
        <li><?php echo htmlspecialchars($q['optionB']); ?></li>
        <li><?php echo htmlspecialchars($q['optionC']); ?></li>
        <li><?php echo htmlspecialchars($q['optionD']); ?></li>
      </ol>
      <?php if($q['link']): ?><p>More: <a href="<?php echo htmlspecialchars($q['link']); ?>" target="_blank">Link</a></p><?php endif; ?>
    </div>
  <?php endforeach; ?>
  <p><em>Council members can add/edit/delete quizzes from their dashboard.</em></p>
</main>
</body></html>
