<?php
include "header.php";
require("cp/connect.php");

if(!isset($_GET['id']))
	header("Location:index.php");
?>
	<div class='container'>
		<h1>More Details</h1>
		<div class='row'>
		
			<?php
			
				$sql= "select * from posts where ID=:id";
				$q= $con->prepare($sql);
				$q->execute(array(":id"=>$_GET["id"]));
				if($q->rowcount())
				{
					$rows=$q->fetch();
					
						$title=$rows['Title'];
						$details=$rows['Details'];
						$img=$rows['Image'];
						$date=$rows['AddDate'];
						$id=$rows['ID'];
						echo "
						
								<h2 style='margin-right:40px;margin-top:100px;color:blue;'>  $title </h2>
								   <hr>
								<div  style='box-shadow:lightgray 11px 8px 10px;height:270px;'>
								  
									<div style='margin-right:100px;margin-top:30px;border-radius:20%'>
									   <img src='images/$img' style='margin-left:30px;width:349px;' >
									</div>
									<div>
										<h3 style='position: absolute;margin-left: 400px; margin-top: -184px; color: blue;'> $details</h3> 
									</div>
									<button class='btn btn-primary' style='position: absolute;margin-left: 580px;'>anyThing</button>
									  
								</div>
						
								
								
								
										
						
						
						
						";
						
					
				}
				
			?>
			
			
			
		</div>
	</div>
<?php
include "footer.php";
?>

