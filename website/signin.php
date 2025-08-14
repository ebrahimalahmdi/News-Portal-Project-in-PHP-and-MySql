<?php
	session_start();
	
	$custom='<link rel="stylesheet" href="css/custom.css">';
	include('header.php');
	require("cp/connect.php");
	
	
	
	
	if($_SERVER["REQUEST_METHOD"]=="POST")
	{
		
		$sql ="select * from users where UserName=:name and Password=:pass and Active=1";
		$q= $con-> prepare($sql);
		$q->execute(array("name"=>$_POST['username'],"pass"=>$_POST['userpassword']));
		
		if($q->rowcount())
		{
			
			$row = $q->fetch();
			
			if($row["Role"]=="admin")
			{
				setcookie("user",$_POST['username'],time()+60*60*24);
				
				$_SESSION['user']=$_POST['username'];
				$_SESSION['role']="admin";
				
				header("location:cp/dashboard.php");
				
				
				
			}
			else{
				
				setcookie("user",$_POST['username'],time()+60*60*24);
				
				$_SESSION['user']=$_POST['username'];
				$_SESSION['role']="user";
				
				header("location:index.php");
				
			}
			
			
			
		}
		else
			echo "<script>alert('Wrong Username Or Password')</script>";
		
	}
	
?>

 <div id="fullscreen_bg" class="fullscreen_bg" style="background-image:url('images/desktop.jpg');">
 <form class="form-signin" method="post" style="margin: inherit;margin-top: 80px;">
<div class="container" >
    <div class="row">
        <div class="col-md-4 col-md-offset-4">
        <div class="panel panel-default" style="margin-bottom:200px;">
        <div class="panel panel-primary">
        
				<h3 class="text-center">Log In</h3>
        
        <div class="panel-body">   
        
		<div class="form-group">
			<div class="input-group">
				<span class="input-group-addon"><span class="glyphicon glyphicon-user"></span>
				</span>
				<input type="text" class="form-control" name="username" placeholder="username" />
			</div>
		</div>
		
		<div class="form-group">
			<div class="input-group">
				<span class="input-group-addon"><span class="glyphicon glyphicon-lock"></span></span>
				<input type="password" name='userpassword' class="form-control" placeholder="Password" />
			</div>
		</div>
		
			<input class="btn btn-lg btn-primary btn-block" type="submit" value='login' name='login'>
      </div>
       </div>
        </div>
    </div>
</div>
</form>
<?php
include('footer.php');
?>