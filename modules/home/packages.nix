{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # --- Multimedia ---
    vlc                           # Odtwarzacz filmów
    gapless                       # Odtwarzacz muzyki
    spotify                       # Klient Spotify
    eartag                        # Edytor tagów MP3/FLAC
    lame flac vorbis-tools opus-tools   # kodery MP3, FLAC, Ogg

    # --- Biuro i nauka ---
    libreoffice-stable            # Pakiet biurowy (niski priorytet, żeby działało ukrywanie ikon niżej)
    hunspell                      # Silnik sprawdzania pisowni
    hunspellDicts.pl_PL           # Polski słownik (pl_PL)
    obsidian                      # Aplikacja do notatek w MD
    anki-bin                      # Program do fiszek
    newsflash                     # Czytnik RSS
    drawio                        # Tworzenie diagramów i schematów

    # --- Narzędzia ---
    remmina                       # Klient VNC i RDP
    impression                    # Impresja - zapisywanie obrazów ISO na USB
    keepassxc                     # Menadżer haseł (Bitwarden jest w pakietach systemowych)

    # --- Programy terminalowe ---
    ttt                           # Edytor/IDE
    lnav                          # Przeglądarka logów
    usbtree                       # Drzewo urządzeń USB
    weathr                        # Pogoda (ustawienia niżej)
  ];

  # Pogoda w terminalu: Piekary Śląskie (bez wykrywania położenia po adresie IP)
  xdg.configFile."weathr/config.toml".text = ''
    [location]
    latitude = 50.38
    longitude = 18.95
    auto = false
    city = "Piekary Śląskie"
    display = "city"

    [units]
    temperature = "celsius"
    wind_speed = "kmh"
    precipitation = "mm"
  '';

  # LibreOffice jest w nixpkgs jednym pakietem, więc zbędne moduły są tylko ukryte w menu
  # (zostają Writer, Calc i Impress).
  xdg.desktopEntries = builtins.mapAttrs (module: name: {
    inherit name;
    exec = "libreoffice --${module} %U";
    noDisplay = true;
  }) {
    base = "LibreOffice Base";
    draw = "LibreOffice Draw";
    math = "LibreOffice Math";
  } // {
    startcenter = {
      name = "LibreOffice";
      exec = "libreoffice %U";
      noDisplay = true;
    };

    # Programy konsolowe - uruchamiane z terminala, bez ikon w menu
    btop = { name = "btop++"; exec = "btop"; terminal = true; noDisplay = true; };
    htop = { name = "Htop"; exec = "htop"; terminal = true; noDisplay = true; };
    vim = { name = "Vim"; exec = "vim %F"; terminal = true; noDisplay = true; };

    # Pozostałe zbędne ikony (podręcznik nadal otwiera polecenie nixos-help)
    gvim = { name = "GVim"; exec = "gvim -f %F"; noDisplay = true; };
    nixos-manual = { name = "NixOS Manual"; exec = "nixos-help"; noDisplay = true; };
  };
}
