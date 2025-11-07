# Weather App (Flutter + Firebase + Dio)

Preprosta Flutter mobilna aplikacija, ki prikazuje trenutno vreme in večdnevno napoved za izbrano mesto.
Uporabnik se lahko prijavi prek Firebase avtentikacije (Google ali e-pošta/geslo).

## Funkcionalnosti

* Prijava uporabnika (Firebase Authentication)
* Pridobivanje trenutnega vremena in 5-dnevne napovedi (OpenWeatherMap API)
* Iskanje po mestu z možnostjo menjave lokacije
* API klici izvedeni s pomočjo knjižnice Dio
* Uporaba `.env` datoteke za shranjevanje API ključa

## Tehnologije

* Flutter
* Firebase Authentication
* Dio (HTTP klient)
* OpenWeatherMap API
* flutter_dotenv

## Navodila za zagon

1. Ustvari `.env` datoteko v korenu projekta:

   ```env
   OPENWEATHER_API_KEY=your_api_key_here
   ```
2. Poveži projekt s Firebase (uporabi `flutterfire configure`).
3. Namesti odvisnosti in zaženi aplikacijo:

   ```bash
   flutter pub get
   flutter run
   ```

## Avtor

Mojca Marin, 2025
Projekt za predmet RViR (Vaja 3)
