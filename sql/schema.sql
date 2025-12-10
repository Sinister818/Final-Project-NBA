CREATE TABLE Players (
    player_id INTEGER PRIMARY KEY,
    name TEXT,
    position TEXT,
    height INTEGER,
    birthdate DATE
);

CREATE TABLE Games (
    game_id INTEGER PRIMARY KEY,
    game_date DATE,
    home_team TEXT,
    away_team TEXT
);

CREATE TABLE PlayerGameStats (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    player_id INTEGER,
    game_id INTEGER,
    points INTEGER,
    assists INTEGER,
    rebounds INTEGER,
    minutes FLOAT,
    FOREIGN KEY (player_id) REFERENCES Players(player_id),
    FOREIGN KEY (game_id) REFERENCES Games(game_id)
);

CREATE INDEX idx_player_id ON PlayerGameStats(player_id);
CREATE INDEX idx_game_id ON PlayerGameStats(game_id);
