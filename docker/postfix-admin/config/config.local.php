<?php
$CONF['database_type'] = 'mysqli';
$CONF['database_host'] = '172.22.0.100';
$CONF['database_port'] = '3306';
$CONF['database_user'] = getenv('POSTFIXADMIN_DB_USER');
$CONF['database_password'] = getenv('POSTFIXADMIN_DB_PASSWORD');
$CONF['database_name'] = getenv('POSTFIXADMIN_DB_NAME');
$CONF['setup_password'] = getenv('POSTFIXADMIN_SETUP_PASSWORD');
$CONF['smtp_server'] = 'smtp.fabian-feichter.at';
$CONF['smtp_port'] = '465';
$CONF['encrypt'] = 'php_crypt:BLOWFISH:12:{BLF-CRYPT}';
$CONF['configured'] = true;
$CONF['dkim'] = 'YES';
$CONF['dkim_all_admins'] = 'YES';

/*****************************************************************
 *  !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
 * You have to set $CONF['configured'] = true; before the
 * application will run!
 * Doing this implies you have changed this file as required.
 * i.e. configuring database etc; specifying setup.php password etc.
 */
$CONF['configured'] = true;

// Site Admin
// Define the Site Admin's email address below.
// This will be used to send emails from to
//  * create mailboxes and
//  * Send Email / Broadcast message pages and
//  * In password reset emails.
//
// Leave blank to send email from the logged-in Admin's Email address.
$CONF['admin_email'] = getenv('POSTFIXADMIN_ADMIN_EMAIL');

// Define the smtp password for admin_email.
// This will be used to send emails from to create mailboxes and
// from Send Email / Broadcast message pages.
// Leave blank to send emails without authentification
$CONF['admin_smtp_password'] = getenv('POSTFIXADMIN_ADMIN_SMTP_PASSWORD');

// Site admin name
// This will be used as signature in notification messages
$CONF['admin_name'] = 'Fabian Feichter';

// The communication layer used.
//
// 'plain'    Everything in plain text (standard port: 25).
// 'tls'      TLS/SSL from the very beginning (standard port: 465).
// 'starttls' "STARTTLS" in plain text and then TLS/SSL (standard port: 587).
$CONF['smtp_type'] = 'tls';

// SMTP Client
// Hostname (FQDN) of the server hosting Postfix Admin
// Used in the HELO when sending emails from Postfix Admin
$CONF['smtp_client'] = 'mta.fabian-feichter.at';

// Default Aliases
// The default aliases that need to be created for all domains.
// You can specify the target address in two ways:
// a) a full mail address
// b) only a localpart ('postmaster' => 'admin') - the alias target will point to the same domain
$CONF['default_aliases'] = array (
    'abuse' => 'abuse',
    'hostmaster' => 'hostmaster',
    'postmaster' => 'postmaster',
    'webmaster' => 'webmaster'
);

// Footer
// Below information will be on all pages.
// If you don't want the footer information to appear set this to 'NO'.
$CONF['show_footer_text'] = 'YES';
$CONF['footer_text'] = 'Return to mta.fabian-feichter.at';
$CONF['footer_link'] = 'https://mta.fabian-feichter.at';
?>