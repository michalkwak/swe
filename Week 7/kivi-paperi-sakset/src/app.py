import os
import secrets

from flask import Flask, redirect, render_template, request, session, url_for

from kivi_paperi_sakset import KiviPaperiSakset
from pelitehdas import luo_peli

app = Flask(__name__)
app.secret_key = secrets.token_hex(16)

PELIMUODOT = {
    "a": {"nimi": "Player vs Player", "kuvaus": "Two players on the same screen.",
          "pelaaja1": "Player 1", "pelaaja2": "Player 2"},
    "b": {"nimi": "Player vs AI", "kuvaus": "A simple, predictable computer.",
          "pelaaja1": "You", "pelaaja2": "Computer"},
    "c": {"nimi": "Player vs Smart AI", "kuvaus": "Learns from your past moves.",
          "pelaaja1": "You", "pelaaja2": "Computer"},
}

SIIRROT = {
    "k": {"nimi": "Rock", "emoji": "✊"},
    "p": {"nimi": "Paper", "emoji": "✋"},
    "s": {"nimi": "Scissors", "emoji": "✌️"},
}

HISTORIAN_PITUUS = 5

# Pelit pidetään palvelimen muistissa; sessioon tallennetaan vain pelin tunniste.
_pelit = {}


class WebPeli:
    def __init__(self, tyyppi):
        self.tyyppi = tyyppi
        self.peli = luo_peli(tyyppi)
        self.odottava_siirto = None  # PvP: ensimmäisen pelaajan piilotettu siirto

    @property
    def kaksinpeli(self):
        return self.tyyppi == "a"

    def siirto(self, siirto):
        if self.peli.paattynyt():
            return

        if self.kaksinpeli and self.odottava_siirto is None:
            self.odottava_siirto = siirto
            return

        if self.kaksinpeli:
            ekan_siirto, tokan_siirto = self.odottava_siirto, siirto
            self.odottava_siirto = None
        else:
            ekan_siirto = siirto
            tokan_siirto = self.peli.tekoalyn_siirto(siirto)

        self.peli.pelaa_kierros(ekan_siirto, tokan_siirto)


def _nykyinen_peli():
    return _pelit.get(session.get("peli_id"))


@app.get("/")
def valikko():
    return render_template("valikko.html", pelimuodot=PELIMUODOT)


@app.post("/uusi/<tyyppi>")
def uusi_peli(tyyppi):
    if tyyppi not in PELIMUODOT:
        return redirect(url_for("valikko"))

    _pelit.pop(session.get("peli_id"), None)
    peli_id = secrets.token_hex(8)
    _pelit[peli_id] = WebPeli(tyyppi)
    session["peli_id"] = peli_id

    return redirect(url_for("peli"))


@app.get("/peli")
def peli():
    web_peli = _nykyinen_peli()
    if web_peli is None:
        return redirect(url_for("valikko"))

    if web_peli.peli.paattynyt():
        return _loppunakyma(web_peli)

    historia = web_peli.peli.historia
    return render_template(
        "peli.html",
        web_peli=web_peli,
        muoto=PELIMUODOT[web_peli.tyyppi],
        siirrot=SIIRROT,
        tuomari=web_peli.peli.tuomari,
        viimeisin=historia[-1] if historia else None,
        historia=list(reversed(historia[-HISTORIAN_PITUUS:])),
    )


@app.post("/siirto")
def siirto():
    web_peli = _nykyinen_peli()
    if web_peli is None:
        return redirect(url_for("valikko"))

    valinta = request.form.get("siirto", "")
    if KiviPaperiSakset.onko_ok_siirto(valinta):
        web_peli.siirto(valinta)

    return redirect(url_for("peli"))


@app.post("/lopeta")
def lopeta():
    web_peli = _pelit.pop(session.pop("peli_id", None), None)
    if web_peli is None:
        return redirect(url_for("valikko"))

    return _loppunakyma(web_peli)


def _loppunakyma(web_peli):
    historia = web_peli.peli.historia
    return render_template(
        "loppu.html",
        muoto=PELIMUODOT[web_peli.tyyppi],
        siirrot=SIIRROT,
        tuomari=web_peli.peli.tuomari,
        kierroksia=len(historia),
        viimeisin=historia[-1] if historia and web_peli.peli.paattynyt() else None,
    )


if __name__ == "__main__":
    # Debug mode exposes the Werkzeug debugger (remote code execution), so it is opt-in only.
    app.run(port=5001, debug=os.environ.get("FLASK_DEBUG") == "1")
