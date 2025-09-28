<?php
include 'config.php';
$msg='';
if($_SERVER['REQUEST_METHOD']==='POST'){
    $name=$_POST['name']; $email=$_POST['email']; $userid=$_POST['userid']; $password=$_POST['password'];
    $conn=db();
    $stmt=$conn->prepare('INSERT INTO users (name,email,userid,password,role) VALUES (?,?,?,?,?)');
    $role='student'; 
    $stmt->bind_param('sssss',$name,$email,$userid,$password,$role);
    if($stmt->execute()) $msg='Request submitted. Council members will upgrade your role when approved.';
    else $msg='Error: '. $stmt->error;
}
?>
<!doctype html><html><head><meta charset="utf-8"><title>Join</title><link rel="stylesheet" href="assets/style.css"></head>
<body><?php include 'header_small.php'; ?>
<main class="container">
  <h1>Join The Energy Club</h1>
  <?php if($msg) echo '<div class="info">'.htmlspecialchars($msg).'</div>'; ?>
  <form method="post">
    <label>Name</label><input name="name" required>
    <label>Email</label><input type="email" name="email" required>
    <label>UserID</label><input name="userid" required>
    <label>Password</label><input type="password" name="password" required>
    <button type="submit">Request Join</button>
  </form>
  <p>After applying you'll be a Student Member. Council can promote you to Club Member.</p>
</main></body></html>