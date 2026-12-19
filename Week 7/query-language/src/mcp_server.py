from mcp.server import MCPServer
from statistics import Statistics
from player_reader import PlayerReader
from query_builder import QueryBuilder
from pathlib import Path

LOG_FILE = Path(__file__).parent.parent / "mcp.log"

URL = "https://studies.cs.helsinki.fi/nhlstats/2024-25/players.txt"
stats = Statistics(PlayerReader(URL))

mcp = MCPServer("NHL-tilastot")

def log(message: str):
    with open(LOG_FILE, "a", encoding="utf-8") as f:
        print(message, file=f)

@mcp.tool()
def top_scorers(how_many: int) -> list[str]:
    """Return the players with the most points in the NHL 2024-25 season."""
    log(f"top_scorers(how_many={how_many!r})")
    return [str(player) for player in stats.top_scorers(how_many)]


@mcp.tool()
def team_players(team: str) -> list[str]:
    """Return the players of the given NHL team in the 2024-25 season,
    sorted by points. The team is given as a three-letter abbreviation,
    e.g. "EDM", "PHI" or "TBL"."""
    log(f"team_players(team={team!r})")
    players = sorted(stats.team(team.upper()), key=lambda p: p.points, reverse=True)
    return [str(player) for player in players]


@mcp.tool()
def query_players(team: str = "", min_goals: int = 0, min_assists: int = 0) -> list[str]:
    """Return NHL 2024-25 players matching a query, sorted by points.
    All conditions are optional and combined with AND:
    team is a three-letter team abbreviation (e.g. "EDM"; empty = any team),
    min_goals is the minimum number of goals and
    min_assists is the minimum number of assists."""
    log(f"query_players(team={team!r}, min_goals={min_goals!r}, min_assists={min_assists!r})")
    query = QueryBuilder()
    if team:
        query = query.plays_in(team.upper())
    if min_goals > 0:
        query = query.has_at_least(min_goals, "goals")
    if min_assists > 0:
        query = query.has_at_least(min_assists, "assists")

    players = sorted(stats.matches(query.build()), key=lambda p: p.points, reverse=True)
    return [str(player) for player in players]


if __name__ == "__main__":
    mcp.run()
