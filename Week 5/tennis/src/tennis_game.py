SCORE_NAMES = ["Love", "Fifteen", "Thirty", "Forty"]


class TennisGame:
    def __init__(self, player1_name, player2_name):
        self.player1_name = player1_name
        self.player2_name = player2_name
        self.player1_score = 0
        self.player2_score = 0

    def won_point(self, player_name):
        if player_name == "player1":
            self.player1_score += 1
        else:
            self.player2_score += 1

    def get_score(self):
        if self._is_tied():
            return self._tied_score()
        if self._is_endgame():
            return self._endgame_score()
        return self._regular_score()

    def _is_tied(self):
        return self.player1_score == self.player2_score

    def _is_endgame(self):
        return self.player1_score >= 4 or self.player2_score >= 4

    def _tied_score(self):
        if self.player1_score < 3:
            return f"{SCORE_NAMES[self.player1_score]}-All"
        return "Deuce"

    def _endgame_score(self):
        score_difference = self.player1_score - self.player2_score
        leader = "player1" if score_difference > 0 else "player2"

        if abs(score_difference) == 1:
            return f"Advantage {leader}"
        return f"Win for {leader}"

    def _regular_score(self):
        return f"{SCORE_NAMES[self.player1_score]}-{SCORE_NAMES[self.player2_score]}"
