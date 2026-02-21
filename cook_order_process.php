<?php
include 'conection.php';

$id=$_GET['id'];
mysqli_query($con,"UPDATE  `order_tb` SET `status`='processing' WHERE `o_id`='$id'");


echo "<script> window.location.href='cook_view_order.php'; </script>";





?>