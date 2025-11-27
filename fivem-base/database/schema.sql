CREATE TABLE IF NOT EXISTS players (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    identifier VARCHAR(64) NOT NULL,
    license VARCHAR(64) DEFAULT NULL,
    discord VARCHAR(64) DEFAULT NULL,
    name VARCHAR(64) DEFAULT NULL,
    first_name VARCHAR(64) DEFAULT NULL,
    last_name VARCHAR(64) DEFAULT NULL,
    date_of_birth DATE DEFAULT NULL,
    gender ENUM('m','f','x') DEFAULT 'm',
    cash INT DEFAULT 1500,
    bank INT DEFAULT 5000,
    job VARCHAR(64) NOT NULL DEFAULT 'civ',
    job_grade VARCHAR(64) NOT NULL DEFAULT 'trainee',
    group_name VARCHAR(64) NOT NULL DEFAULT 'user',
    phone VARCHAR(20) DEFAULT NULL,
    metadata JSON DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY idx_players_identifier (identifier)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS whitelist (
    identifier VARCHAR(64) NOT NULL,
    allow TINYINT(1) NOT NULL DEFAULT 0,
    notes VARCHAR(255) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (identifier)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS job_history (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    player_identifier VARCHAR(64) NOT NULL,
    job VARCHAR(64) NOT NULL,
    grade VARCHAR(64) NOT NULL,
    author_identifier VARCHAR(64) DEFAULT NULL,
    reason VARCHAR(255) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    KEY idx_job_history_player (player_identifier),
    CONSTRAINT fk_job_history_player FOREIGN KEY (player_identifier) REFERENCES players(identifier) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS admin_notes (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    player_identifier VARCHAR(64) NOT NULL,
    note TEXT NOT NULL,
    author_identifier VARCHAR(64) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    KEY idx_admin_notes_player (player_identifier),
    CONSTRAINT fk_admin_notes_player FOREIGN KEY (player_identifier) REFERENCES players(identifier) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
