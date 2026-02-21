<?php 

include 'conection.php';

$id=$_GET['id'];

mysqli_query($con,"DELETE FROM `order_item_tb` where o_id='$id'");

echo "<script> window.location.href='cook_view_order.php';</script>";


?>