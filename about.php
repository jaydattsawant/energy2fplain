<?php include 'config.php'; $conn=db(); $p=$conn->prepare("SELECT content FROM pages WHERE page_name='about'"); $p->execute(); $p->bind_result($content); $p->fetch(); ?><!doctype html>
<html><head><meta charset="utf-8"><title>About</title><link rel="stylesheet" href="assets/style.css"></head>
<body><?php include 'header_small.php'; ?><main class="container"><?php echo $content; ?></main></body></html>
