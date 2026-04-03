-- ============================================================
-- Islamic Super App — MySQL Database Schema
-- Generated: 2026-04-03
-- ============================================================

CREATE DATABASE IF NOT EXISTS islamic_super_app
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE islamic_super_app;

-- -------------------------------------------------------
-- Table: users
-- -------------------------------------------------------
CREATE TABLE users (
  id          INT PRIMARY KEY AUTO_INCREMENT,
  name        VARCHAR(100) NOT NULL,
  email       VARCHAR(150) UNIQUE NOT NULL,
  password    VARCHAR(255) NOT NULL,
  role        ENUM('admin', 'user') DEFAULT 'user',
  avatar      VARCHAR(255),
  bio         TEXT,
  is_active   BOOLEAN DEFAULT TRUE,
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- -------------------------------------------------------
-- Table: categories
-- -------------------------------------------------------
CREATE TABLE categories (
  id          INT PRIMARY KEY AUTO_INCREMENT,
  name        VARCHAR(100) NOT NULL,
  slug        VARCHAR(100) UNIQUE NOT NULL,
  type        ENUM('article', 'fatwa', 'video', 'halal') NOT NULL,
  icon        VARCHAR(255),
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------------------------------------
-- Table: ustadz
-- -------------------------------------------------------
CREATE TABLE ustadz (
  id          INT PRIMARY KEY AUTO_INCREMENT,
  name        VARCHAR(150) NOT NULL,
  bio         TEXT,
  photo       VARCHAR(255),
  expertise   VARCHAR(255),
  city        VARCHAR(100),
  social_ig   VARCHAR(255),
  social_yt   VARCHAR(255),
  is_active   BOOLEAN DEFAULT TRUE,
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- -------------------------------------------------------
-- Table: articles
-- -------------------------------------------------------
CREATE TABLE articles (
  id            INT PRIMARY KEY AUTO_INCREMENT,
  title         VARCHAR(255) NOT NULL,
  slug          VARCHAR(255) UNIQUE NOT NULL,
  content       LONGTEXT NOT NULL,
  excerpt       TEXT,
  thumbnail     VARCHAR(255),
  category_id   INT,
  author_id     INT,
  status        ENUM('draft', 'published') DEFAULT 'draft',
  views         INT DEFAULT 0,
  published_at  TIMESTAMP NULL,
  created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL,
  FOREIGN KEY (author_id) REFERENCES users(id) ON DELETE SET NULL
);

-- -------------------------------------------------------
-- Table: fatwas
-- -------------------------------------------------------
CREATE TABLE fatwas (
  id            INT PRIMARY KEY AUTO_INCREMENT,
  title         VARCHAR(255) NOT NULL,
  slug          VARCHAR(255) UNIQUE NOT NULL,
  content       LONGTEXT NOT NULL,
  dalil         TEXT,
  category_id   INT,
  year          YEAR,
  number        VARCHAR(50),
  source        VARCHAR(255),
  status        ENUM('draft', 'published') DEFAULT 'draft',
  created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);

-- -------------------------------------------------------
-- Table: videos
-- -------------------------------------------------------
CREATE TABLE videos (
  id            INT PRIMARY KEY AUTO_INCREMENT,
  title         VARCHAR(255) NOT NULL,
  description   TEXT,
  thumbnail     VARCHAR(255),
  video_url     VARCHAR(500) NOT NULL,
  source_type   ENUM('youtube', 'self_hosted') DEFAULT 'youtube',
  duration      VARCHAR(20),
  category_id   INT,
  ustadz_id     INT,
  views         INT DEFAULT 0,
  status        ENUM('draft', 'published') DEFAULT 'draft',
  created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL,
  FOREIGN KEY (ustadz_id) REFERENCES ustadz(id) ON DELETE SET NULL
);

-- -------------------------------------------------------
-- Table: halal_products
-- -------------------------------------------------------
CREATE TABLE halal_products (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  name            VARCHAR(255) NOT NULL,
  brand           VARCHAR(150),
  barcode         VARCHAR(100) UNIQUE,
  category        VARCHAR(100),
  producer        VARCHAR(255),
  certificate_no  VARCHAR(100),
  status          ENUM('halal', 'haram', 'syubhat', 'unverified') DEFAULT 'unverified',
  valid_until     DATE,
  image           VARCHAR(255),
  created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- -------------------------------------------------------
-- Table: surahs
-- -------------------------------------------------------
CREATE TABLE surahs (
  id              INT PRIMARY KEY,
  name_arabic     VARCHAR(100) NOT NULL,
  name_latin      VARCHAR(100) NOT NULL,
  name_indonesian VARCHAR(100) NOT NULL,
  revelation      ENUM('makkiyah', 'madaniyah'),
  total_ayah      INT NOT NULL,
  order_no        INT NOT NULL
);

-- -------------------------------------------------------
-- Table: ayahs
-- -------------------------------------------------------
CREATE TABLE ayahs (
  id           INT PRIMARY KEY AUTO_INCREMENT,
  surah_id     INT NOT NULL,
  number       INT NOT NULL,
  arabic       TEXT NOT NULL,
  latin        TEXT,
  translation  TEXT NOT NULL,
  tafsir       TEXT,
  audio_url    VARCHAR(500),
  FOREIGN KEY (surah_id) REFERENCES surahs(id) ON DELETE CASCADE
);

-- -------------------------------------------------------
-- Table: bookmarks
-- -------------------------------------------------------
CREATE TABLE bookmarks (
  id            INT PRIMARY KEY AUTO_INCREMENT,
  user_id       INT NOT NULL,
  content_id    INT NOT NULL,
  content_type  ENUM('article', 'video', 'fatwa', 'ayah') NOT NULL,
  created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  UNIQUE KEY unique_bookmark (user_id, content_id, content_type)
);

-- -------------------------------------------------------
-- Table: ustadz_schedules (jadwal kajian)
-- -------------------------------------------------------
CREATE TABLE ustadz_schedules (
  id          INT PRIMARY KEY AUTO_INCREMENT,
  ustadz_id   INT NOT NULL,
  title       VARCHAR(255) NOT NULL,
  description TEXT,
  location    VARCHAR(255),
  event_date  DATETIME NOT NULL,
  is_online   BOOLEAN DEFAULT FALSE,
  link_online VARCHAR(500),
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (ustadz_id) REFERENCES ustadz(id) ON DELETE CASCADE
);

-- -------------------------------------------------------
-- Table: notifications
-- -------------------------------------------------------
CREATE TABLE notifications (
  id          INT PRIMARY KEY AUTO_INCREMENT,
  user_id     INT NOT NULL,
  title       VARCHAR(255) NOT NULL,
  body        TEXT NOT NULL,
  type        VARCHAR(50),
  is_read     BOOLEAN DEFAULT FALSE,
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- -------------------------------------------------------
-- Seed: Default Admin User
-- -------------------------------------------------------
INSERT INTO users (name, email, password, role) VALUES 
('Admin MUI', 'admin@islamic-app.id', '$2b$10$placeholder_hashed_password', 'admin');

-- -------------------------------------------------------
-- Seed: Article Categories
-- -------------------------------------------------------
INSERT INTO categories (name, slug, type) VALUES
('Akhlak', 'akhlak', 'article'),
('Fiqih', 'fiqih', 'article'),
('Muamalah', 'muamalah', 'article'),
('Aqidah', 'aqidah', 'article'),
('Inspirasi', 'inspirasi', 'article');

-- Fatwa Categories
INSERT INTO categories (name, slug, type) VALUES
('Pinjaman Online', 'pinjaman-online', 'fatwa'),
('Isu Sosial', 'isu-sosial', 'fatwa'),
('Lingkungan', 'lingkungan', 'fatwa'),
('Ekonomi', 'ekonomi', 'fatwa'),
('Ibadah', 'ibadah', 'fatwa');

-- Video Categories
INSERT INTO categories (name, slug, type) VALUES
('Ceramah', 'ceramah', 'video'),
('Kajian Kitab', 'kajian-kitab', 'video'),
('Podcast', 'podcast', 'video'),
('Talkshow', 'talkshow', 'video');

-- Halal Categories
INSERT INTO categories (name, slug, type) VALUES
('Makanan', 'makanan', 'halal'),
('Kosmetik', 'kosmetik', 'halal'),
('Obat-obatan', 'obat-obatan', 'halal');
