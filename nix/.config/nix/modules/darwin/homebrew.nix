{ config, pkgs, ... }:
{
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      upgrade = true;
    };

    taps = [
      "FelixKratz/formulae"
      "nikitabobko/tap"
      "datadog-labs/pack"
      "siderolabs/tap"
    ];

    brews = [
      "circleci"
      "helm"
      "libyaml"
      "sketchybar"
      "uv"
      "telepresenceio/telepresence/telepresence-oss"
      "datadog-labs/pack/pup"
      # "fish"
      "worktrunk"
      "reattach-to-user-namespace"
      "direnv"
      "rtk"
      "herdr"
      "jj"
      "raine/workmux/workmux"
      "siderolabs/tap/sidero-tools"
      "mold"
    ];

    casks = [
      "opensuperwhisper"
      # "handy"
      "dbeaver-community"
      # "snipaste"
      # "outerbase-studio"
      "orbstack"
      # "cursor"
      # "kindavim"
      "keycastr"
      "tailscale-app"
      "aerospace"
      "font-hack-nerd-font"
      # "headlamp"
      "bruno"
      "codex"
      "copilot-cli"
    ];

    # masApps = {
    #   "RunCat" = 1429033973;
    #   "Bitwarden" = 1352778147; 
    # };
  };
}
