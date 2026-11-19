{ pkgs, ... }:
{
  # Web apps in their own Firefox windows, via PWAsForFirefox. Sites get a
  # desktop entry (so they show up in fuzzel/noctalia) and run from the Firefox
  # runtime bundled with the nixpkgs package. The keys are ULIDs: any 26 chars
  # from 0-9 and A-Z minus I, L, O and U, unique per profile and site.
  programs.firefoxpwa = {
    enable = true;
    profiles."01KNNRMBPCTB4WJHCB11HC9VF4" = {
      name = "Web apps";
      sites."01KCBVA8TT21S99XARBKD3GJP0" = {
        name = "Gemini";
        url = "https://gemini.google.com/app";
        manifestUrl = "https://gemini.google.com/_/BardChatUi/manifest.json";
        desktopEntry = {
          icon = pkgs.fetchurl {
            url = "https://www.gstatic.com/lamda/images/gemini_sparkle_4g_512_lt_f94943af3be039176192d.png";
            sha256 = "18d487k0miqhjm4diykq99a2d0ali7rv12gy2finakrzlp5gwz2y";
          };
          categories = [ "Network" ];
        };
      };
    };
  };

  # Lets the PWAsForFirefox extension talk to firefoxpwa, for installing more
  # sites from the browser by hand.
  programs.firefox.nativeMessagingHosts = [ pkgs.firefoxpwa ];
}
