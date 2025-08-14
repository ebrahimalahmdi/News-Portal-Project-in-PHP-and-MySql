<?php
include "header.php";

require("cp/connect.php");
?>
	<div class='container'>
		<h1>Home Page</h1>
		<div class='row'>
		
		
			<?php
			
				$sql="select * from posts order by ID desc limit 5";
			    $q= $con->prepare($sql);
				$q->execute();
				if($q->rowcount())
				{
					$rows= $q->fetchall();
					foreach($rows as $row)
					{
						$id= $row["ID"];
						$title= $row["Title"];
						$details= $row["Details"];
						$img= $row["Image"];
						$date= $row["AddDate"];
						 
						 echo "
						 
						 
						 <div class='col-md-4 col-sm-6'>
								<h3>$title</h3>
								<img src='images/$img' class='img img-responsive img-thumbnail' style='height:180px;width:300px;'>
								<p style='font-size:18px'>$details</p>
								<span><i class='fa fa-clock-o'></i> $date</span>
								<br/>
								<a href='details.php?id=$id' class='btn btn-info'>Read More</a>
						</div>
						 
						 
						 
						 
						 
						 
						 
						 
						 
						 
						 
						 
						 ";
					}
				}
			
			?>
		
		
			
			
			
			
		</div>
	</div>
<?php
include "footer.php";
?>

