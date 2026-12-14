-- X75 B - Steam lesson schema

CREATE TABLE games (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  title VARCHAR(320) NOT NULL,
  description TEXT,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE languages (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(60) NOT NULL,
  PRIMARY KEY (id),
  UNIQUE (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE game_languages (
  game_id INT UNSIGNED NOT NULL,
  language_id INT UNSIGNED NOT NULL,
  support_type ENUM('interface', 'subtitles', 'voice') NOT NULL,
  PRIMARY KEY (game_id, language_id, support_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE events (
  post_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  game_id INT UNSIGNED NOT NULL,
  post_type VARCHAR(50) NOT NULL,
  created_at DATE NOT NULL,
  title VARCHAR(100) NOT NULL,
  description TEXT,
  image VARCHAR(250),
  like_count INT UNSIGNED NOT NULL DEFAULT 0,
  comment_count INT UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (post_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
