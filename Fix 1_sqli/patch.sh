GNU nano 7.2                     /var/www/html/dvwa/vulnerabilities/sqli/source/low.php                              
<?php

if( isset( $_REQUEST[ 'Submit' ] ) ) {
        // Get input
        $id = $_REQUEST[ 'id' ];

        switch ($_DVWA['SQLI_DB']) {
                case MYSQL:
                        // Check database
                        // --- START: Prepared statement replacement (procedural mysqli) ---
$id = isset($_REQUEST['id']) ? $_REQUEST['id'] : '';
$id = (int) $id; // cast to integer to be safe

/* Basic input length check (optional) */
if ($id < 0 || $id > 2147483647) {
    die('Invalid input');
}

/* Prepared statement to prevent SQL injection */
/* Note: use procedural mysqli functions because DVWA stores connection in $GLOBALS["___mysqli_ston"] */
$stmt = mysqli_prepare($GLOBALS["___mysqli_ston"], "SELECT first_name, last_name FROM users WHERE user_id = ?");

if ($stmt) {
    mysqli_stmt_bind_param($stmt, "i", $id);      // 'i' for integer
    mysqli_stmt_execute($stmt);
    $result = mysqli_stmt_get_result($stmt);

    if ($result) {
while ($row = mysqli_fetch_assoc($result)) {
            $first = htmlspecialchars($row['first_name'], ENT_QUOTES, 'UTF-8');
            $last  = htmlspecialchars($row['last_name'], ENT_QUOTES, 'UTF-8');

            $html .= "<pre>ID: {$id}<br />First name: {$first}<br />Surname: {$last}</pre>";
        }
        mysqli_free_result($result);
    } else {
        error_log("mysqli_stmt_get_result failed: " . mysqli_error($GLOBALS["___mysqli_ston"]));
    }

    mysqli_stmt_close($stmt);
} else {
    error_log("mysqli_prepare failed: (" . mysqli_errno($GLOBALS["___mysqli_ston"]) . ") " . mysqli_error($GLOBALS["___>
    die("Database error");
}
// --- END: Prepared statement replacement ---