<?php 
ob_start();
session_start();

// DB Params - Modified for SQLite
define('DB_HOST', '');
define('DB_USER', '');
define('DB_PASS', '');
// For SQLite, DB_NAME is the path to the database file
define('DB_NAME', dirname(dirname(dirname(__FILE__))) . '/twitter.db');

// App Root 
define('APPROOT', dirname(dirname(__FILE__)));
// URL Root
define('URLROOT', 'http://localhost:8000');
// Site Name
define('SITENAME', 'TwitterClone');
