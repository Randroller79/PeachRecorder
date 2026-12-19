# Peach Recorder

**Simple Windows app for recording live streams.** A friendly window around [yt-dlp](https://github.com/yt-dlp/yt-dlp) and [ffmpeg](https://ffmpeg.org/): paste a channel address, press a button, and the stream is saved to your disk.

*Prosty program dla Windows do nagrywania transmisji na żywo. Wygodne okno nad yt-dlp i ffmpeg: wklejasz adres kanału, klikasz i nagranie ląduje na dysku.*

> **Status: beta.** Please report problems in [Issues](../../issues). / *Wersja testowa – błędy zgłaszaj w zakładce Issues.*

---

## English

### Features
- Record several streams at once, with pause / stop per recording and a live status bar
- Favourite channels with an online indicator, optional automatic recording when a channel goes online, optional Windows notification
- Planned recordings (start at a given time, optional time limit)
- Reconnects automatically when a stream drops
- Disk protection: warning before the disk fills up, automatic stop-and-save below a threshold
- Saved recordings with thumbnails, search, protection from cleanup, link to the channel profile, optional automatic conversion to MP4
- Statistics, cleanup of old recordings (to the Recycle Bin), backup and restore of settings
- Tab with supported services and your own list of services
- 5 languages: English, Polski, Deutsch, Українська, Русский; 4 colour themes
- Checks for new versions of yt-dlp (optional automatic update) and of the program itself (the program never updates itself; you download new versions manually)
- No account, no ads, no telemetry

### Requirements
- Windows 10 or 11 (Windows PowerShell 5.1, built into Windows)
- `yt-dlp.exe` and `ffmpeg.exe` placed in the same folder as the program (they are **not** included, see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md))

### Installation
1. Download `PeachRecorder.exe` from the [Releases](../../releases) page (or `PeachRecorder.bat` – the same program as a script).
2. Download `yt-dlp.exe` from <https://github.com/yt-dlp/yt-dlp/releases> and `ffmpeg.exe` (a Windows build from <https://ffmpeg.org/download.html>).
3. Put all three files in one folder. Recordings are saved to the parent folder by default (you can change it in Settings).
4. Run Peach Recorder.

### Windows SmartScreen / antivirus warning
The `.exe` is **not code-signed** (certificates cost money and this is a free hobby project), so Windows SmartScreen or some antivirus programs may warn you. You can:
- compare the SHA-256 checksum shown in the release notes with the file you downloaded (`Get-FileHash .\PeachRecorder.exe -Algorithm SHA256` in PowerShell),
- build the program yourself from the source (see below),
- or run the `.bat` version, which is plain readable text.

### Build the .exe yourself
Put `PeachRecorder.bat`, `PeachRecorder.ico` and `Zbuduj_exe.bat` in one folder and run `Zbuduj_exe.bat`. It installs the PS2EXE module (once) and creates `PeachRecorder.exe`.

### Responsible use
Record only streams that you have the right and the permission to record. You are responsible for following copyright law, the terms of the services you use and the privacy of other people. Read [DISCLAIMER.md](DISCLAIMER.md).

### Contributing
Bug reports and ideas are welcome in [Issues](../../issues). Please include the program version (Help → About), what you did and what happened.

### License
Peach Recorder is free software under the **GNU General Public License v3.0** – see [LICENSE](LICENSE). yt-dlp and ffmpeg are separate programs under their own licenses.

---

## Polski

### Funkcje
- Nagrywanie wielu transmisji naraz, pauza i stop przy każdym nagraniu, pasek stanu na żywo
- Ulubione kanały ze wskaźnikiem online, opcjonalne automatyczne nagrywanie po wejściu kanału online i powiadomienie systemowe
- Nagrania planowane (start o wybranej godzinie, opcjonalny limit czasu)
- Automatyczne ponawianie połączenia po zerwaniu transmisji
- Ochrona dysku: ostrzeżenie, zanim dysk się zapełni, automatyczne zatrzymanie i zapis poniżej progu
- Zapisane nagrania z miniaturami, wyszukiwarką, ochroną przed czyszczeniem, linkiem do profilu kanału i opcjonalną konwersją do MP4
- Statystyki, czyszczenie starych nagrań (do Kosza), kopia zapasowa ustawień
- Zakładka z obsługiwanymi serwisami i własna lista serwisów
- 5 języków (English, Polski, Deutsch, Українська, Русский) i 4 skórki kolorystyczne
- Sprawdzanie nowych wersji yt-dlp (opcjonalna automatyczna aktualizacja) i samego programu (program sam się nie aktualizuje – nową wersję pobierasz ręcznie)
- Bez konta, reklam i zbierania danych

### Wymagania
- Windows 10 lub 11 (Windows PowerShell 5.1, wbudowany w system)
- `yt-dlp.exe` i `ffmpeg.exe` w tym samym folderze co program (**nie** są dołączone – patrz [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md))

### Instalacja
1. Pobierz `PeachRecorder.exe` ze strony [Releases](../../releases) (albo `PeachRecorder.bat` – ten sam program jako skrypt).
2. Pobierz `yt-dlp.exe` z <https://github.com/yt-dlp/yt-dlp/releases> oraz `ffmpeg.exe` (wersja dla Windows ze strony <https://ffmpeg.org/download.html>).
3. Umieść wszystkie trzy pliki w jednym folderze. Nagrania domyślnie trafiają do folderu nadrzędnego (można to zmienić w Ustawieniach).
4. Uruchom Peach Recorder.

### Ostrzeżenie SmartScreen / antywirusa
Plik `.exe` **nie jest podpisany certyfikatem** (to darmowy projekt hobbystyczny), więc Windows SmartScreen lub niektóre antywirusy mogą ostrzegać. Możesz:
- porównać sumę SHA-256 z opisu wydania z pobranym plikiem (`Get-FileHash .\PeachRecorder.exe -Algorithm SHA256` w PowerShellu),
- zbudować program samodzielnie ze źródła,
- albo uruchamiać wersję `.bat`, która jest zwykłym, czytelnym tekstem.

### Budowanie .exe samodzielnie
Umieść `PeachRecorder.bat`, `PeachRecorder.ico` i `Zbuduj_exe.bat` w jednym folderze i uruchom `Zbuduj_exe.bat`. Skrypt jednorazowo zainstaluje moduł PS2EXE i utworzy `PeachRecorder.exe`.

### Odpowiedzialne korzystanie
Nagrywaj wyłącznie transmisje, do których masz prawo i zgodę. Odpowiadasz za zgodność z prawem autorskim, regulaminami serwisów i prywatnością innych osób. Przeczytaj [DISCLAIMER.md](DISCLAIMER.md).

### Zgłaszanie błędów
Błędy i pomysły zgłaszaj w [Issues](../../issues). Podaj wersję programu (Pomoc → O programie), co zrobiłeś i co się stało.

### Licencja
Peach Recorder jest wolnym oprogramowaniem na licencji **GNU General Public License v3.0** – patrz [LICENSE](LICENSE). yt-dlp i ffmpeg to osobne programy na własnych licencjach.
