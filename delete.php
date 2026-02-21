<?php 

include 'conection.php';

$id=$_GET['id'];

mysqli_query($con,"DELETE FROM `order_item_tb` where oi_id='$id'");

echo "<script> window.location.href='staff_order_item.php';</script>";


?>