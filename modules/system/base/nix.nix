{inputs, ...}: {
  nix = {
    settings = {
      auto-optimise-store = true;
      min-free = 5 * 1024 * 1024 * 1024;
      max-free = 15 * 1024 * 1024 * 1024;
      experimental-features = ["nix-command" "flakes"];
      substituters = [
        "https://hyprland.cachix.org"
        "https://nixr2.khanmdtaufik.dev" # task-master binary cache (Cloudflare R2)
        "https://niri-epireyn.cachix.org"
        "https://noctalia.cachix.org"
        "https://zed.cachix.org"
      ];
      trusted-public-keys = [
        "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
        "pnixcache:udwuNE91RhF8wyMTOqcn1mr7G5hH1/QrpqjUGyZgJ88="
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
        "niri-epireyn.cachix.org-1:tlVyFN7CtsDT+ZcLPS+ekFWeT1X6X4OqvWqbBMyIzFA="
        "zed.cachix.org-1:/pHQ6dpMsAZk2DiP4WCL0p9YDNKWj2Q5FL20bNmw1cU="
      ];
    };
    optimise.automatic = true;
    nixPath = ["nixpkgs=${inputs.nixpkgs}"];
    channel.enable = false;
  };

  programs.nh = {
    enable = true;
    flake = "/home/kdx/abyss";
    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep-since 4d --keep 3";
    };
  };

  boot.tmp.cleanOnBoot = true;

  services.journald.settings.Journal = {
    SystemMaxUse = "100M";
    MaxRetentionSec = "14day";
  };

  systemd.coredump.settings.Coredump = {
    MaxUse = "100M";
    KeepFree = "1G";
  };
}
