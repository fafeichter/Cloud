vault {
  address = "http://127.0.0.1:8200"
}

auto_auth {
  method {
    type        = "approle"
    max_backoff = "30s"
    config = {
      role_id_file_path                   = "/vault/auth/role-id"
      secret_id_file_path                 = "/vault/auth/secret-id"
      remove_secret_id_file_after_reading = false
    }
  }
}

template_config {
  # How long it takes at most until a changed secret is written to the files
  static_secret_render_interval = "1m"
}

# ===============
# Docker services
# ===============

template {
  source               = "/vault/agent/templates/docker/fabian-feichter.env"
  destination          = "/rendered/docker/fabian-feichter.env"
  perms                = "0600"
  backup               = false
  error_on_missing_key = true
}

template {
  source               = "/vault/agent/templates/docker/food.env"
  destination          = "/rendered/docker/food.env"
  perms                = "0600"
  backup               = false
  error_on_missing_key = true
}

template {
  source               = "/vault/agent/templates/docker/keycloak.env"
  destination          = "/rendered/docker/keycloak.env"
  perms                = "0600"
  backup               = false
  error_on_missing_key = true
}

template {
  source               = "/vault/agent/templates/docker/money-manager.env"
  destination          = "/rendered/docker/money-manager.env"
  perms                = "0600"
  backup               = false
  error_on_missing_key = true
}

template {
  source               = "/vault/agent/templates/docker/mysql.env"
  destination          = "/rendered/docker/mysql.env"
  perms                = "0600"
  backup               = false
  error_on_missing_key = true
}

template {
  source               = "/vault/agent/templates/docker/pi-hole.env"
  destination          = "/rendered/docker/pi-hole.env"
  perms                = "0600"
  backup               = false
  error_on_missing_key = true
}

template {
  source               = "/vault/agent/templates/docker/postfix-admin.env"
  destination          = "/rendered/docker/postfix-admin.env"
  perms                = "0600"
  backup               = false
  error_on_missing_key = true
}

template {
  source               = "/vault/agent/templates/docker/reparieren-statt-wegwerfen-backoffice.env"
  destination          = "/rendered/docker/reparieren-statt-wegwerfen-backoffice.env"
  perms                = "0600"
  backup               = false
  error_on_missing_key = true
}

template {
  source               = "/vault/agent/templates/docker-registry/registry.password"
  destination          = "/rendered/docker-registry/registry.password"
  perms                = "0600"
  backup               = false
  error_on_missing_key = true
}

template {
  source               = "/vault/agent/templates/letsencrypt/do.ini"
  destination          = "/rendered/letsencrypt/do.ini"
  perms                = "0600"
  backup               = false
  error_on_missing_key = true
}

# =============
# Host services
# =============

template {
  source               = "/vault/agent/templates/dovecot/mysql.conf"
  destination          = "/rendered/dovecot/mysql.conf"
  perms                = "0640"
  backup               = false
  error_on_missing_key = true
  exec {
    command = ["sh", "/vault/agent/fix-group.sh", "/rendered/dovecot/mysql.conf"]
  }
}

template {
  source               = "/vault/agent/templates/opendkim/mysql.conf"
  destination          = "/rendered/opendkim/mysql.conf"
  perms                = "0640"
  backup               = false
  error_on_missing_key = true
  exec {
    command = ["sh", "/vault/agent/fix-group.sh", "/rendered/opendkim/mysql.conf"]
  }
}

template {
  source               = "/vault/agent/templates/postfix/mysql-sender-login-maps.cf"
  destination          = "/rendered/postfix/mysql-sender-login-maps.cf"
  perms                = "0640"
  backup               = false
  error_on_missing_key = true
  exec {
    command = ["sh", "/vault/agent/fix-group.sh", "/rendered/postfix/mysql-sender-login-maps.cf"]
  }
}

template {
  source               = "/vault/agent/templates/postfix/mysql-virtual-alias-maps.cf"
  destination          = "/rendered/postfix/mysql-virtual-alias-maps.cf"
  perms                = "0640"
  backup               = false
  error_on_missing_key = true
  exec {
    command = ["sh", "/vault/agent/fix-group.sh", "/rendered/postfix/mysql-virtual-alias-maps.cf"]
  }
}

template {
  source               = "/vault/agent/templates/postfix/mysql-virtual-domains-maps.cf"
  destination          = "/rendered/postfix/mysql-virtual-domains-maps.cf"
  perms                = "0640"
  backup               = false
  error_on_missing_key = true
  exec {
    command = ["sh", "/vault/agent/fix-group.sh", "/rendered/postfix/mysql-virtual-domains-maps.cf"]
  }
}

template {
  source               = "/vault/agent/templates/postfix/mysql-virtual-mailbox-maps.cf"
  destination          = "/rendered/postfix/mysql-virtual-mailbox-maps.cf"
  perms                = "0640"
  backup               = false
  error_on_missing_key = true
  exec {
    command = ["sh", "/vault/agent/fix-group.sh", "/rendered/postfix/mysql-virtual-mailbox-maps.cf"]
  }
}