<?php

include 'conection.php';

$id=$_GET['id'];
mysqli_query($con,"UPDATE `registration_tb` SET `status`='1' WHERE `r_id`='$id'");


echo "<script> window.location.href='admin_manage_staffcook.php'; </script>";




?>