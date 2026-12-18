-- CineVault schema. Run as root in MySQL Workbench.
-- This file must never contain passwords or real user data.

USE cinevault;

CREATE TABLE users (
  id            INT UNSIGNED NOT NULL AUTO_INCREMENT,
  full_name     VARCHAR(100) NOT NULL,
  email         VARCHAR(255) NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  role          ENUM('user', 'admin') NOT NULL DEFAULT 'user',
  is_active     TINYINT(1) NOT NULL DEFAULT 1,
  created_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
                ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_users_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE titles (
  id              INT UNSIGNED NOT NULL AUTO_INCREMENT,
  type            ENUM('movie', 'anime') NOT NULL,
  tmdb_id         INT UNSIGNED NULL,
  title           VARCHAR(255) NOT NULL,
  original_title  VARCHAR(255) NULL,
  overview        TEXT NULL,
  release_year    SMALLINT UNSIGNED NULL,
  runtime_minutes SMALLINT UNSIGNED NULL,
  status          ENUM('upcoming', 'ongoing', 'completed') NULL,
  poster_path     VARCHAR(255) NULL,
  backdrop_path   VARCHAR(255) NULL,
  rating          DECIMAL(3,1) NULL,
  is_published    TINYINT(1) NOT NULL DEFAULT 0,
  created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
                  ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_titles_type_tmdb (type, tmdb_id),
  KEY idx_titles_type_year (type, release_year),
  KEY idx_titles_title (title)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE genres (
  id   SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(50) NOT NULL,
  slug VARCHAR(60) NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_genres_name (name),
  UNIQUE KEY uq_genres_slug (slug)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE title_genres (
  title_id INT UNSIGNED NOT NULL,
  genre_id SMALLINT UNSIGNED NOT NULL,
  PRIMARY KEY (title_id, genre_id),
  KEY idx_title_genres_genre (genre_id),
  CONSTRAINT fk_title_genres_title
    FOREIGN KEY (title_id) REFERENCES titles (id) ON DELETE CASCADE,
  CONSTRAINT fk_title_genres_genre
    FOREIGN KEY (genre_id) REFERENCES genres (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE seasons (
  id            INT UNSIGNED NOT NULL AUTO_INCREMENT,
  title_id      INT UNSIGNED NOT NULL,
  season_number SMALLINT UNSIGNED NOT NULL,
  name          VARCHAR(100) NULL,
  overview      TEXT NULL,
  release_year  SMALLINT UNSIGNED NULL,
  created_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
                ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_seasons_title_number (title_id, season_number),
  CONSTRAINT fk_seasons_title
    FOREIGN KEY (title_id) REFERENCES titles (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE episodes (
  id             INT UNSIGNED NOT NULL AUTO_INCREMENT,
  season_id      INT UNSIGNED NOT NULL,
  episode_number SMALLINT UNSIGNED NOT NULL,
  title          VARCHAR(255) NOT NULL,
  overview       TEXT NULL,
  runtime_minutes SMALLINT UNSIGNED NULL,
  air_date       DATE NULL,
  still_path     VARCHAR(255) NULL,
  is_published   TINYINT(1) NOT NULL DEFAULT 0,
  created_at     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
                 ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_episodes_season_number (season_id, episode_number),
  CONSTRAINT fk_episodes_season
    FOREIGN KEY (season_id) REFERENCES seasons (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE watchlists (
  user_id    INT UNSIGNED NOT NULL,
  title_id   INT UNSIGNED NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, title_id),
  KEY idx_watchlists_title (title_id),
  CONSTRAINT fk_watchlists_user
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
  CONSTRAINT fk_watchlists_title
    FOREIGN KEY (title_id) REFERENCES titles (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE favorites (
  user_id    INT UNSIGNED NOT NULL,
  title_id   INT UNSIGNED NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, title_id),
  KEY idx_favorites_title (title_id),
  CONSTRAINT fk_favorites_user
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
  CONSTRAINT fk_favorites_title
    FOREIGN KEY (title_id) REFERENCES titles (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE watch_history (
  id               INT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id          INT UNSIGNED NOT NULL,
  title_id         INT UNSIGNED NOT NULL,
  episode_id       INT UNSIGNED NULL,
  episode_key      INT UNSIGNED AS (IFNULL(episode_id, 0)) VIRTUAL,
  position_seconds INT UNSIGNED NOT NULL DEFAULT 0,
  duration_seconds INT UNSIGNED NULL,
  completed        TINYINT(1) NOT NULL DEFAULT 0,
  last_watched_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
                   ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_history_item (user_id, title_id, episode_key),
  KEY idx_history_user_recent (user_id, last_watched_at),
  KEY idx_history_title (title_id),
  KEY idx_history_episode (episode_id),
  CONSTRAINT fk_history_user
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
  CONSTRAINT fk_history_title
    FOREIGN KEY (title_id) REFERENCES titles (id) ON DELETE CASCADE,
  CONSTRAINT fk_history_episode
    FOREIGN KEY (episode_id) REFERENCES episodes (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE streaming_sources (
  id            INT UNSIGNED NOT NULL AUTO_INCREMENT,
  title_id      INT UNSIGNED NULL,
  episode_id    INT UNSIGNED NULL,
  source_type   ENUM('self_hosted', 'embed', 'external_link') NOT NULL,
  provider_name VARCHAR(100) NULL,
  url           VARCHAR(2048) NULL,
  rights_basis  ENUM('public_domain', 'creative_commons', 'licensed', 'official_embed') NOT NULL,
  rights_note   VARCHAR(255) NULL,
  is_enabled    TINYINT(1) NOT NULL DEFAULT 0,
  created_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
                ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_sources_title (title_id),
  KEY idx_sources_episode (episode_id),
  CONSTRAINT fk_sources_title
    FOREIGN KEY (title_id) REFERENCES titles (id) ON DELETE CASCADE,
  CONSTRAINT fk_sources_episode
    FOREIGN KEY (episode_id) REFERENCES episodes (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE video_variants (
  id            INT UNSIGNED NOT NULL AUTO_INCREMENT,
  source_id     INT UNSIGNED NOT NULL,
  height        SMALLINT UNSIGNED NOT NULL,
  playlist_path VARCHAR(500) NOT NULL,
  bitrate_kbps  INT UNSIGNED NULL,
  created_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_variants_source_height (source_id, height),
  CONSTRAINT fk_variants_source
    FOREIGN KEY (source_id) REFERENCES streaming_sources (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE password_reset_tokens (
  id         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id    INT UNSIGNED NOT NULL,
  token_hash CHAR(64) NOT NULL,
  expires_at DATETIME NOT NULL,
  used_at    DATETIME NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_reset_token_hash (token_hash),
  KEY idx_reset_user (user_id),
  CONSTRAINT fk_reset_user
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE activity_logs (
  id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id     INT UNSIGNED NULL,
  action      VARCHAR(50) NOT NULL,
  entity_type VARCHAR(50) NULL,
  entity_id   INT UNSIGNED NULL,
  details     JSON NULL,
  ip_address  VARCHAR(45) NULL,
  created_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_logs_user_time (user_id, created_at),
  KEY idx_logs_action_time (action, created_at),
  CONSTRAINT fk_logs_user
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;