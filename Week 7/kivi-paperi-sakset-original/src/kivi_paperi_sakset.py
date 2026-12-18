from tuomari import Tuomari


class KiviPaperiSakset:
    def pelaa(self):
        print(
            "Peli loppuu kun pelaaja antaa virheellisen siirron eli jonkun muun kuin k, p tai s"
        )
        tuomari = Tuomari()

        while True:
            ekan_siirto = input("Ensimmäisen pelaajan siirto: ")
            tokan_siirto = self._toisen_siirto(ekan_siirto)

            if not (self._onko_ok_siirto(ekan_siirto) and self._onko_ok_siirto(tokan_siirto)):
                break

            tuomari.kirjaa_siirto(ekan_siirto, tokan_siirto)
            print(tuomari)

        print("Kiitos!")
        print(tuomari)

    def _toisen_siirto(self, ensimmaisen_siirto):
        raise NotImplementedError

    def _onko_ok_siirto(self, siirto):
        return siirto in ("k", "p", "s")
