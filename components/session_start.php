<?php
// This checks if the session is running. If none is running yet, start it.
if (session_status() === PHP_SESSION_NONE) {

    $is_admin = str_starts_with($_SERVER['SCRIPT_NAME'] ?? '', '/yangon_atelier/admin/');
    session_name($is_admin ? 'YA_ADMIN_SESS' : 'YA_CLIENT_SESS');
    
    // This overrides the default options from php.ini
    session_start([
        'cookie_httponly' => true,
        'cookie_samesite' => 'Lax'
    ]);
}
