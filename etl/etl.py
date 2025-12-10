import pandas as pd

players = pd.read_csv("raw/player_stats.csv")
games = pd.read_csv("raw/game_logs.csv")

players.columns = players.columns.str.lower().str.replace(" ", "_")
games.columns = games.columns.str.lower().str.replace(" ", "_")

games["game_date"] = pd.to_datetime(games["game_date"])

players["player_name"] = players["player_name"].str.replace(".", "").str.strip()

merged = games.merge(players[["player_name", "player_id"]], how="left", on="player_name")

players.to_csv("clean/players_clean.csv", index=False)
games.to_csv("clean/games_clean.csv", index=False)
merged.to_csv("clean/player_game_stats_clean.csv", index=False)
