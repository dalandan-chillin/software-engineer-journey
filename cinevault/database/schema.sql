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