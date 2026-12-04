-- schema.sql : Lost & Found Matcher (MySQL 8.0.16+ — CHECK constraints are enforced from this version)
DROP DATABASE IF EXISTS lost_and_found;
CREATE DATABASE lost_and_found CHARACTER SET utf8mb4;
USE lost_and_found;

CREATE TABLE category (
    category_id   INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(30) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE item (
    item_id      INT AUTO_INCREMENT PRIMARY KEY,
    item_name    VARCHAR(40) NOT NULL UNIQUE,
    category_id  INT NOT NULL,
    is_specified TINYINT(1) NOT NULL DEFAULT 1,      -- 0 = placeholder 'Unspecified <category>'
    CONSTRAINT chk_item_specified CHECK (is_specified IN (0, 1)),
    CONSTRAINT fk_item_category FOREIGN KEY (category_id)
        REFERENCES category (category_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE location (
    location_id   INT AUTO_INCREMENT PRIMARY KEY,
    location_name VARCHAR(40) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE report (
    record_id     CHAR(5) PRIMARY KEY,
    report_type   VARCHAR(5) NULL,                   -- NULL = missing in source data
    item_id       INT NULL,                          -- NULL = item and category both missing in source
    location_id   INT NULL,
    date_reported DATE NULL,
    status        VARCHAR(10) NOT NULL DEFAULT 'Open',
    CONSTRAINT chk_report_id     CHECK (record_id LIKE 'R____'),
    CONSTRAINT chk_report_type   CHECK (report_type IN ('Lost', 'Found')),
    CONSTRAINT chk_report_status CHECK (status IN ('Open', 'Matched', 'Closed')),
    CONSTRAINT chk_report_date   CHECK (date_reported BETWEEN '2026-01-01' AND '2026-12-31'),
    CONSTRAINT fk_report_item     FOREIGN KEY (item_id)
        REFERENCES item (item_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_report_location FOREIGN KEY (location_id)
        REFERENCES location (location_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE INDEX idx_report_item     ON report (item_id);
CREATE INDEX idx_report_location ON report (location_id);
CREATE INDEX idx_report_date     ON report (date_reported);
