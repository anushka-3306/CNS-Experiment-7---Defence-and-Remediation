GNU nano 7.2                     /var/www/html/dvwa/vulnerabilities/xss_r/source/low.php                              
<?php

// Recommended: set a strict Content Security Policy (prevents inline scripts executing).
// Place this before any output.
header("Content-Security-Policy: default-src 'self'; script-src 'self'; object-src 'none';");

// Remove/avoid disabling X-XSS-Protection; we'll rely on encoding + CSP instead.
// header("X-XSS-Protection: 0"); // removed on purpose

// Initialize output buffer variable
$html = '';

// Is there any input?
if (array_key_exists('name', $_GET) && $_GET['name'] !== null && $_GET['name'] !== '') {
    // Encode user input before output to prevent XSS
    $safe_name = htmlspecialchars($_GET['name'], ENT_QUOTES, 'UTF-8');

    // Feedback for end user — now safe
    $html .= '<pre>Hello ' . $safe_name . '</pre>';
}

// Output the page (make sure this is where original page prints)
echo $html;
?>
<?php

header ("X-XSS-Protection: 0");
// Is there any input?
if( array_key_exists( "name", $_GET ) && $_GET[ 'name' ] != NULL ) {
        // Feedback for end user
        $html .= '<pre>Hello ' . $_GET[ 'name' ] . '</pre>';
}

?>