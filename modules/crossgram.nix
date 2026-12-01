{ pkgs, ... }: {
  home.packages = [
    (pkgs.stdenv.mkDerivation (rec {
      pname = "crossgram";
      version = "7.3.1";

      src = pkgs.fetchurl {
        url = "https://github.com/crossgram-project/crossgram-desktop/releases/download/crossgram-277/crossgram-tdesktop-runtime-linux-v7.3.1.tar.xz";
        hash = "sha256-5X7J4sHQ5CBkpYESWDwdTfetxs9os1WJcKABK0YD8Jo=";
      };

      nativeBuildInputs = with pkgs; [ patchelfUnstable autoPatchelfHook makeWrapper ];

      buildInputs = with pkgs; [
        pango
        cairo
        libxkbcommon
        glib
        gtk3
        dbus
        freetype
        fontconfig
        krb5
        libGL
        libxcb
        wayland
        libva
        pipewire
        libpulseaudio
        alsa-lib
        libdrm
        libgbm
        xorg.libX11
        xorg.libXext
        xorg.libXrandr
        xorg.libXcomposite
        xorg.libXdamage
        xorg.libXfixes
        xorg.libXrender
        xorg.libXi
        xorg.libXtst
        xorg.libXcursor
        xorg.libXinerama
        xorg.xcbutil
        xorg.xcbutilimage
        xorg.xcbutilkeysyms
        xorg.xcbutilrenderutil
        xorg.xcbutilwm
        xorg.xcbutilcursor
      ];

      runtimeDependencies = buildInputs;

      sourceRoot = ".";
      dontStrip = true;

      installPhase = ''
        runHook preInstall

        mkdir -p $out/opt/crossgram
        cp CrossTelegram Updater $out/opt/crossgram/
        chmod +x $out/opt/crossgram/CrossTelegram $out/opt/crossgram/Updater

        mkdir -p $out/bin
        makeWrapper $out/opt/crossgram/CrossTelegram $out/bin/crossgram \
          --run 'export XDG_DATA_HOME="''${XDG_DATA_HOME:-$HOME/.local/share}/crossgram"' \
          --set QT_QPA_PLATFORM "wayland;xcb" \
          --set GDK_BACKEND "wayland,x11"

        runHook postInstall
      '';

      meta = {
        description = "Crossgram Desktop patched Telegram Desktop";
        homepage = "https://github.com/crossgram-project/crossgram-desktop";
        license = pkgs.lib.licenses.gpl3Plus;
        platforms = [ "x86_64-linux" ];
        mainProgram = "crossgram";
      };
    }))
  ];

  xdg.desktopEntries.crossgram = {
    name = "Crossgram";
    exec = "crossgram %U";
    categories = [ "Network" "InstantMessaging" ];
    terminal = false;
  };
}
