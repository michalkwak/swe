# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

A rock-paper-scissors ("kivi-paperi-sakset") game with a console UI and a Flask web UI, written as a software engineering course exercise (Week 7) whose point is refactoring toward clean design patterns. Identifiers, comments and console strings are in Finnish; keep new code in Finnish to match (web UI text is English). Moves are the strings `"k"` (kivi/rock), `"p"` (paperi/paper), `"s"` (sakset/scissors); any other input ends a game.

The sibling directory `../kivi-paperi-sakset-original/` is the untouched starting version of this exercise, kept for comparison. Don't edit it.

## Commands

Managed with `uv`, Python >= 3.14. The runtime dependency is Flask, for the web UI; Robot Framework and its Browser library (Playwright) are dev dependencies for the tests.

The existing code must be reused as much as possible, and the game logic must not be reimplemented.

```sh
uv run python src/index.py   # console game (interactive, reads stdin)
uv run python src/app.py     # web UI at http://localhost:5001 (set FLASK_DEBUG=1 for debug mode)
```

Modules import each other by bare name (`from tuomari import Tuomari`), so they must be run with `src/` on the path: run the scripts in `src/` directly, or run from inside `src/`. No linter is configured.

### Robot Framework tests

End-to-end tests in `src/tests/` drive the web UI in a browser; the app must already be running on port 5001.

```sh
uv run rfbrowser install chromium                      # once per venv: download the browser
uv run python src/app.py                               # in another terminal
uv run robot src/tests                                 # visible browser, slowed down (500ms)
uv run robot --variable HEADLESS:true src/tests        # headless, fast
uv run robot --variable HEADLESS:true --test "Player Wins A Round" src/tests   # one test
```

Shared keywords and variables live in `src/tests/resource.robot`. The tests rely on the AIs being deterministic: the simple AI plays Paper, Scissors, Rock, ... and the smart AI opens with Rock twice. Tests find elements by the ids `pisteet-1`, `tasapelit`, `pisteet-2`, `tulos` and `vuoro` in the templates, and each test isolates itself by starting a new game from the menu (no reset endpoint needed).

## Architecture

- **Template method**: `KiviPaperiSakset` ([src/kivi_paperi_sakset.py](src/kivi_paperi_sakset.py)) owns the console game loop (`pelaa`), move validation (`onko_ok_siirto`), and `pelaa_kierros(eka, toka)`, which scores one round via `Tuomari`, appends `(eka, toka, tulos)` to `historia` and returns `tulos` (`"tasapeli"`, `"eka"` or `"toka"`). Both UIs go through `pelaa_kierros`. Subclasses only implement `_toisen_siirto(ensimmaisen_siirto)`, which supplies the second player's move:
  - `KPSPelaajaVsPelaaja`: reads the move from a second human.
  - `KPSTekoaly`: wraps any AI object (strategy) and delegates to it.
- **Strategy (AI)**: AI classes share an informal interface, `anna_siirto()` (give a move) and `aseta_siirto(siirto)` (record the opponent's move). `Tekoaly` cycles k/p/s; `TekoalyParannettu(muistin_koko)` predicts from a bounded memory of past opponent moves. A new AI only needs these two methods and a branch in the factory.
- **Factory**: `luo_peli(tyyppi)` in [src/pelitehdas.py](src/pelitehdas.py) maps the menu choice (`"a"`, `"b"`, `"c"`) to a configured game, or returns `None` to quit. [src/index.py](src/index.py) is just the menu loop around it.
- `Tuomari` (referee) tracks scores and draws; its `__str__` is the console score display. It also owns the end rule: `peli_paattynyt()` is true once either side reaches `voittoraja` wins (module constant `VOITTORAJA = 5`; draws don't count). `KiviPaperiSakset.paattynyt()` delegates to it, the console loop stops on it, and `pelaa_kierros` raises if called after the game has ended.
- **Web UI** ([src/app.py](src/app.py), `templates/`, `static/`): Flask with Post/Redirect/Get. Games live in an in-memory dict keyed by an id stored in the Flask session (the secret key is random per process, so a restart drops all games). `WebPeli` wraps a game from `luo_peli`. In PvP mode (`"a"`) it holds player 1's move hidden in `odottava_siirto` until player 2 picks; in AI modes it calls `KPSTekoaly.tekoalyn_siirto`, which avoids the console `print`. Once the game has ended, `/peli` renders the end screen (`loppu.html`) instead of the board and further moves are ignored; "End game" (`/lopeta`) ends a game early and discards it. UI text is English; Python identifiers stay Finnish.
