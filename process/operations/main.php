<?php
/*  
    session_start();
    $loc = $_SESSION['loc'];
    include './functions/dbconn.php';
    include './functions/general.php';
    $sql = "DELETE FROM `tmp2` WHERE `time` < DATE_SUB(NOW(),INTERVAL '00:10' MINUTE_SECOND)";
    $result = mysqli_query($conn, $sql) or die("Invalid query: 1" . mysqli_error());
    if (isset($_GET['id'])) {
        $usn = strtoupper($_GET['id']);
        $date = date('Y-m-d');
        $time = date('H:i:s');
        error_reporting(E_ALL);
        //patron data fetching
        $sql = "SELECT CONCAT(title,' ',firstname,' ',surname) AS surname,borrowernumber,sex,categorycode,branchcode,sort1,sort2,mobile,email FROM borrowers WHERE cardnumber='$usn' AND dateexpiry > '$date'";
        $result = mysqli_query($koha, $sql) or die("Invalid query: 2" . mysqli_error());
        $data1 = mysqli_fetch_row($result);
        //image fetching
        $sql = "SELECT imagefile FROM patronimage WHERE borrowernumber = '$data1[1]'";
        $result = mysqli_query($koha, $sql);
        $data2 = mysqli_fetch_row($result);
        //Patron category code fetching
        $sql = "SELECT description FROM categories WHERE categorycode = '$data1[3]'";
        $result = mysqli_query($koha, $sql);
        $data3 = mysqli_fetch_row($result);
        //Branch information fetching
        $sql = "SELECT branchname FROM branches WHERE branchcode = '$data1[4]'";
        $result = mysqli_query($koha, $sql);
        $data4 = mysqli_fetch_row($result);
        if ($data1) {
            $sql = "SELECT *  FROM `inout` WHERE `cardnumber` = '$usn' AND `date` = '$date' AND `status` = 'IN'";
            $result = mysqli_query($conn, $sql) or die("Invalid query: 3" . mysqli_error());
            $exit = mysqli_fetch_row($result);
            if ($exit) {
                $chk = "SELECT `usn` FROM tmp2 WHERE `usn`='$usn'";
                $chk2 = mysqli_query($conn, $chk) or die("Invalid query: 4" . mysqli_error());
                $chk3 = mysqli_fetch_row($chk2);
                if (!$chk3) {
                    $sql = "SELECT *  FROM `inout` WHERE `cardnumber` = '$usn' AND `date` = '$date' AND `status` = 'IN'";
                    $result = mysqli_query($conn, $sql) or die("Invalid query: 5" . mysqli_error());
                    $chk4 = mysqli_fetch_array($result);
                    if($chk4['loc'] != $_SESSION['locname']){
                        $sql = "UPDATE `inout` SET `exit` = '$time', `status` = 'OUT' WHERE `sl` = $exit[0];";
                        $result = mysqli_query($conn, $sql) or die("Invalid query: 6" . mysqli_error());
                        $sl = getsl($conn, "sl", "inout");
                        $sql = "INSERT INTO `inout` (`sl`, `cardnumber`, `name`, `gender`, `date`, `entry`, `exit`, `status`,`loc`,`cc`,`branch`,`sort1`,`sort2`,`email`,`mob`) VALUES ('$sl', '$usn', '$data1[0]', '$data1[2]', '$date', '$time', '".$_SESSION['libtime']."', 'IN','$loc','$data3[0]','$data4[0]','$data1[5]','$data1[6]','$data1[8]','$data1[7]');";
                        $result = mysqli_query($conn, $sql) or die("Invalid query: 7" . mysqli_error());
                        $e_name = $data1[0];
                        $d_status = "IN";
                        $msg = "1";
                        $e_img = $data2[0];
                        $time1 = date('g:i A', strtotime($time));
                        $sql = "INSERT INTO `tmp2` (`usn`, `time`) VALUES ('$usn', CURRENT_TIMESTAMP);";
                        $result = mysqli_query($conn, $sql) or die("Invalid query: 8" . mysqli_error());
                    }else{
                        $sql = "UPDATE `inout` SET `exit` = '$time', `status` = 'OUT' WHERE `sl` = $exit[0];";
                        $result = mysqli_query($conn, $sql) or die("Invalid query: 9" . mysqli_error());
                        $sql = "SELECT SUBTIME(`exit`,`entry`)  FROM `inout` WHERE `cardnumber`='$usn' AND `sl` = $exit[0];";
                        $result = mysqli_query($conn, $sql) or die("Invalid query: 10" . mysqli_error());
                        $otime = mysqli_fetch_row($result);
                        $e_name = $data1[0];
                        $d_status = "OUT";
                        $msg = "4";
                        $e_img = $data2[0];
                        $time1 = date('g:i A', strtotime($time));
                        $sql = "INSERT INTO `tmp2` (`usn`, `time`) VALUES ('$usn', CURRENT_TIMESTAMP);";
                        $result = mysqli_query($conn, $sql) or die("Invalid query: 8" . mysqli_error());
                    }
                } else {
                    $msg = "2";
                    $e_name = NULL;
                    $d_status = NULL;
                    $e_img = NULL;
                    $date = NULL;
                    $time1 = "-";
                }
            } else {
              $chk = "SELECT `usn` FROM tmp2 WHERE `usn`='$usn'";
              $chk2 = mysqli_query($conn, $chk) or die("Invalid query: 4" . mysqli_error());
              $chk3 = mysqli_fetch_row($chk2);
              if($chk3){
                $msg = "5";
                $e_name = NULL;
                $d_status = NULL;
                $e_img = NULL;
                $date = NULL;
                $time1 = "-";
              } elseif ($data1) {
                    $sl = getsl($conn, "sl", "inout");
                    $sql = "INSERT INTO `inout` (`sl`, `cardnumber`, `name`, `gender`, `date`, `entry`, `exit`, `status`,`loc`,`cc`,`branch`,`sort1`,`sort2`,`email`,`mob`) VALUES ('$sl', '$usn', '$data1[0]', '$data1[2]', '$date', '$time', '".$_SESSION['libtime']."', 'IN','$loc','$data3[0]','$data4[0]','$data1[5]','$data1[6]','$data1[8]','$data1[7]');";
                    $result = mysqli_query($conn, $sql) or die("Invalid query: 11" . mysqli_error($conn));
                    $e_name = $data1[0];
                    $d_status = "IN";
                    $msg = "1";
                    $e_img = $data2[0];
                    $time1 = date('g:i A', strtotime($time));
                    $sql = "INSERT INTO `tmp2` (`usn`, `time`) VALUES ('$usn', CURRENT_TIMESTAMP);";
                    $result = mysqli_query($conn, $sql) or die("Invalid query: 12" . mysqli_error());
                }
            }
        } else {
            $msg = "3";
            $e_name = NULL;
            $d_status = NULL;
            $e_img = NULL;
            $date = NULL;
            $time1 = "-";
        }
    } else {
        $e_name = NULL;
        $d_status = NULL;
        $e_img = NULL;
        $msg = NULL;
        $date = NULL;
        $time1 = "-";
    }*/





session_start();
$loc = $_SESSION['loc'];
include './functions/dbconn.php';
include './functions/general.php';

// Clean up old temporary records
$sql = "DELETE FROM `tmp2` WHERE `time` < DATE_SUB(NOW(), INTERVAL '00:10' MINUTE_SECOND)";
$result = mysqli_query($conn, $sql);

if (isset($_GET['id'])) {
    $usn = strtoupper($_GET['id']);
    $date = date('Y-m-d');
    $time = date('H:i:s');
    
    // Check if user exists in inout table (from previous records)
    $sql = "SELECT name, gender, cc, email, mob FROM `inout` WHERE cardnumber = '$usn' ORDER BY date DESC, entry DESC LIMIT 1";
    $result = mysqli_query($conn, $sql);
    
    if($result && mysqli_num_rows($result) > 0) {
        // User found in previous records
        $user_data = mysqli_fetch_assoc($result);
        $user_name = $user_data['name'];
        $user_gender = $user_data['gender'];
        $user_cc = $user_data['cc'];
        $user_email = $user_data['email'];
        $user_mob = $user_data['mob'];
    } else {
        // New user - use defaults
        $user_name = "New User ($usn)";
        $user_gender = "Unknown";
        $user_cc = "Student";
        $user_email = "";
        $user_mob = "";
    }
    
    // Check if user is already checked in today
    $sql = "SELECT * FROM `inout` WHERE `cardnumber` = '$usn' AND `date` = '$date' AND `status` = 'IN'";
    $result = mysqli_query($conn, $sql);
    
    if($result && mysqli_num_rows($result) > 0) {
        // User is checked in - check cooldown first
        $cooldown_check = "SELECT `usn` FROM tmp2 WHERE `usn`='$usn'";
        $cooldown_result = mysqli_query($conn, $cooldown_check);
        
        if($cooldown_result && mysqli_num_rows($cooldown_result) > 0) {
            // Still in cooldown period
            $msg = "2"; // Wait 10 seconds
            $e_name = null;
            $d_status = null;
        } else {
            // Check out the user
            $row = mysqli_fetch_assoc($result);
            $sql = "UPDATE `inout` SET `exit` = '$time', `status` = 'OUT' WHERE `sl` = " . $row['sl'];
            mysqli_query($conn, $sql);
            
            // Calculate duration
            $entry_time = strtotime($row['entry']);
            $exit_time = strtotime($time);
            $duration_seconds = $exit_time - $entry_time;
            $hours = floor($duration_seconds / 3600);
            $minutes = floor(($duration_seconds % 3600) / 60);
            $duration = sprintf("%02d:%02d", $hours, $minutes);
            
            $e_name = $user_name;
            $d_status = "OUT";
            $msg = "4"; // Checked out
            $otime = array($duration);
            $time1 = $time;
            
            // Add to cooldown table
            $sql = "INSERT INTO `tmp2` (`usn`, `time`) VALUES ('$usn', CURRENT_TIMESTAMP)";
            mysqli_query($conn, $sql);
        }
    } else {
        // User is not checked in - check cooldown first
        $cooldown_check = "SELECT `usn` FROM tmp2 WHERE `usn`='$usn'";
        $cooldown_result = mysqli_query($conn, $cooldown_check);
        
        if($cooldown_result && mysqli_num_rows($cooldown_result) > 0) {
            // Still in cooldown period
            $msg = "5"; // Wait 10 seconds
            $e_name = null;
            $d_status = null;
        } else {
            // Get next SL number
            $sl_query = "SELECT MAX(sl) as max_sl FROM `inout`";
            $sl_result = mysqli_query($conn, $sl_query);
            $sl_row = mysqli_fetch_assoc($sl_result);
            $sl = ($sl_row['max_sl'] ? $sl_row['max_sl'] + 1 : 1);
            
            // Check in the user
            $sql = "INSERT INTO `inout` (`sl`, `cardnumber`, `name`, `gender`, `date`, `entry`, `status`, `loc`, `cc`, `email`, `mob`) 
                    VALUES ('$sl', '$usn', '$user_name', '$user_gender', '$date', '$time', 'IN', '$loc', '$user_cc', '$user_email', '$user_mob')";
            mysqli_query($conn, $sql);
            
            $e_name = $user_name;
            $d_status = "IN";
            $msg = "1"; // Checked in
            $time1 = $time;
            
            // Add to cooldown table
            $sql = "INSERT INTO `tmp2` (`usn`, `time`) VALUES ('$usn', CURRENT_TIMESTAMP)";
            mysqli_query($conn, $sql);
        }
    }
} else {
    $e_name = null;
    $d_status = null;
    $msg = null;
}
?>
