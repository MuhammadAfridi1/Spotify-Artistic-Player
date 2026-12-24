-- Database setup for Spotify Artistic Player
CREATE DATABASE IF NOT EXISTS spotify_player CHARACTER SET utf8mb4;
USE spotify_player;

CREATE TABLE IF NOT EXISTS songs (
    id     INT AUTO_INCREMENT PRIMARY KEY,
    title  VARCHAR(255)  NOT NULL,
    artist VARCHAR(255),
    path   VARCHAR(1024) NOT NULL,  -- absolute path to the MP3 file
    cover  VARCHAR(1024)            -- absolute path to the cover image
);
