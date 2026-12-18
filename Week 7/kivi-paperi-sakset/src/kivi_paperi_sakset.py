from tuomari import Tuomari

SALLITUT_SIIRROT = ("k", "p", "s")


class KiviPaperiSakset:
    def __init__(self):
        self.tuomari = Tuomari()
        self.historia = []

    def pelaa(self):
        print(
            "Peli loppuu kun pelaaja antaa virheellisen siirron eli jonkun muun kuin k, p tai s"
            f" tai kun jollakin pelaajalla on vähintään {self.tuomari.voittoraja} voittoa"
            f" ja {self.tuomari.lead_points} voiton johto"
        )

        while True:
            ekan_siirto = input("Ensimmäisen pelaajan siirto: ")
            tokan_siirto = self._toisen_siirto(ekan_siirto)

            if not (self.onko_ok_siirto(ekan_siirto) and self.onko_ok_siirto(tokan_siirto)):
                break

            self.pelaa_kierros(ekan_siirto, tokan_siirto)
            print(self.tuomari)

            if self.paattynyt():
                break

        print("Kiitos!")
        print(self.tuomari)

    def paattynyt(self):
        return self.tuomari.peli_paattynyt()

    def pelaa_kierros(self, ekan_siirto, tokan_siirto):
        """Kirjaa yhden kierroksen ja palauttaa tuloksen: "tasapeli", "eka" tai "toka"."""
        if self.paattynyt():
            raise RuntimeError("Peli on jo päättynyt")

        tulos = self.tuomari.kirjaa_siirto(ekan_siirto, tokan_siirto)
        self.historia.append((ekan_siirto, tokan_siirto, tulos))

        return tulos

    def _toisen_siirto(self, ensimmaisen_siirto):
        raise NotImplementedError

    @staticmethod
    def onko_ok_siirto(siirto):
        return siirto in SALLITUT_SIIRROT
