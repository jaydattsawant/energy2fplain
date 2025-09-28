<?php
include 'config.php';
$err='';
if($_SERVER['REQUEST_METHOD']==='POST'){
    $userid = $_POST['userid'] ?? '';
    $password = $_POST['password'] ?? '';
    $conn = db();
    $stmt = $conn->prepare('SELECT id,name,email,role,password FROM users WHERE userid=? LIMIT 1');
    $stmt->bind_param('s',$userid);
    $stmt->execute();
    $stmt->bind_result($id,$name,$email,$role,$pwd);
    if($stmt->fetch()){
        if($password === $pwd){
            $_SESSION['user'] = ['id'=>$id,'name'=>$name,'email'=>$email,'role'=>$role,'userid'=>$userid];
            if($role==='club') header('Location: dashboards/club.php');
            elseif($role==='council') header('Location: dashboards/council.php');
            elseif($role==='backup') header('Location: dashboards/backup.php');
            else header('Location: index.php');
            exit;
        } else $err='Invalid credentials';
    } else $err='Invalid credentials';
    $stmt->close();
}
?>
<!doctype html>
<html><head><meta charset="utf-8"><title>Login</title><link rel="stylesheet" href="assets/style.css"></head>
<body>
  <div class="authbox">
    <h2>Login</h2>
    <?php if($err) echo '<div class="error">'.htmlspecialchars($err).'</div>'; ?>
    <form method="post">
      <label>UserID</label><input name="userid" required>
      <label>Password</label><input type="password" name="password" required>
      <button type="submit">Login</button>
    </form>
    <p>Student members can view pages without login. To join, use Join page.</p>
  </div>
</body></html>
