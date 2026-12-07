class Komento:
    def __init__(self, sovelluslogiikka, lue_syote):
        self._sovelluslogiikka = sovelluslogiikka
        self._lue_syote = lue_syote

    def _syote_lukuna(self):
        try:
            return int(self._lue_syote())
        except ValueError:
            return 0

    def suorita(self):
        pass


class Summa(Komento):
    def suorita(self):
        self._sovelluslogiikka.plus(self._syote_lukuna())


class Erotus(Komento):
    def suorita(self):
        self._sovelluslogiikka.miinus(self._syote_lukuna())


class Nollaus(Komento):
    def suorita(self):
        self._sovelluslogiikka.nollaa()


class Kumoa(Komento):
    def suorita(self):
        self._sovelluslogiikka.kumoa()
