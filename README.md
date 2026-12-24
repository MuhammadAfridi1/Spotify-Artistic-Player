# Spotify Artistic Player

A desktop music player built with **Java**, **JavaFX** and **MySQL**. You add your own MP3 files with cover art, browse them as a grid of cards, and play them from a playback bar at the bottom of the window.

> **Academic project:** developed as our second-semester university project.

![Song library shown as a grid of cover art cards](docs/screenshots/library.png)

## Features

- **Song library:** every song appears as a card with its cover, title and artist.
- **Add songs:** choose an MP3 and a cover image from your computer, then enter the title and artist.
- **Playback controls:** play, pause, previous, next, and restart the current song.
- **Progress bar:** shows the elapsed and total time, and can be dragged to seek.
- **Saved library:** song details are stored in MySQL, so they are still there the next time you open the app.

## Screenshots

### Now playing

Clicking a card starts the song and opens the playback bar.

![Playback bar with controls and song progress](docs/screenshots/now-playing.png)

### Adding a song

![Add Song dialog with title, artist, MP3 and image fields](docs/screenshots/add-song.png)

*The songs and covers shown are placeholders created for these screenshots.*

## Built with

| Technology | Purpose |
| --- | --- |
| Java 21 | Application language |
| JavaFX 21 | User interface and audio playback |
| MySQL | Storing the song library |
| JDBC (MySQL Connector/J) | Connecting Java to the database |
| Maven | Dependencies and build |

## Getting started

### Requirements

- Windows (the project uses the Windows builds of JavaFX)
- JDK 21 or later
- Maven
- MySQL Server, running on port 3306

### 1. Clone the repository

```bash
git clone https://github.com/MuhammadAfridi1/Spotify-Artistic-Player.git
cd Spotify-Artistic-Player
```

### 2. Create the database

Open the MySQL client from the project folder:

```bash
mysql -u root -p
```

Then run the setup script:

```sql
source database/schema.sql
```

### 3. Set your database login

If your MySQL login differs from the defaults, edit these lines in [`SpotifyArtisticPlayer.java`](SemesterProject/src/main/java/com/example/SpotifyArtisticPlayer.java):

```java
private static final String DB_USER = "root";
private static final String DB_PASS = "password";
```

Avoid committing your real password.

### 4. Run the app

```bash
cd SemesterProject
mvn javafx:run
```

Click **+** to add your first song. A title, an MP3 file and a cover image are all required.

## How it works

1. On startup, the app reads the `songs` table through JDBC and creates a card for each song.
2. Adding a song saves its title, artist and file locations to the database. The MP3 and image files stay where they are on your computer.
3. Clicking a card loads the MP3 into a JavaFX `MediaPlayer`, which drives the controls and progress bar.

## Project structure

```text
Spotify-Artistic-Player/
├── database/
│   └── schema.sql                       # Creates the database and songs table
├── docs/screenshots/                    # Images used in this README
└── SemesterProject/
    ├── pom.xml                          # Maven configuration
    └── src/main/java/com/example/
        ├── Song.java                    # Song data model
        └── SpotifyArtisticPlayer.java   # Interface, playback and database code
```

## Known limitations

- Moving or deleting an MP3 or image breaks its entry, because only the file location is saved.
- Songs cannot be edited or removed from within the app.
- Playback does not move on to the next song automatically.
- Database settings are written directly in the source code.

## Disclaimer

This is a student project made for learning. It is not affiliated with or endorsed by Spotify, and it does not connect to Spotify's service.
