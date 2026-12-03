<?php
// This checks if the session is running. If none is running yet, start it.
if (session_status() === PHP_SESSION_NONE) {
    // This overrides the default options from php.ini
    session_start([
        'cookie_httponly' => true,
        'cookie_samesite' => 'Lax'
    ]);
}
