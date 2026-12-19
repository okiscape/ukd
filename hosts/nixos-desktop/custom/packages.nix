{pkgs, inputs, lib, ...}:
let
  ukdignore = import ../lib/ukdignore.nix {inherit lib;};
  programModules = {
    throne = ./configs/throne.nix;
    wireshark = ./configs/wireshark.nix;
    pipewire = ./configs/pipewire.nix;
    konawalls = ./configs/konawalls.system.nix;
    obs-studio = ./configs/obs-studio.nix;
    docker = ./configs/docker.nix;
    wakatime = ./configs/wakatime.nix;
    xwayland-sattelite = ./configs/xwayland.nix;
    bluetooth = ./configs/bluetooth.nix;
    # lightdm = ./configs/lightdm.nix;
  };
  enabledModules = ukdignore.filterModules programModules;
in
{
  imports = map
    (name: enabledModules.${name})
    (builtins.attrNames enabledModules);

  nixpkgs.config.allowUnfree = true;
  programs.uwsm.enable = true;
  security.polkit.enable = true;
  networking.firewall.checkReversePath = "loose";
  networking.firewall.allowedUDPPorts = [  ];

  services.gvfs.enable = true;
  services.udisks2.enable = true;

  environment.systemPackages = [
    # base
    pkgs.git pkgs.curl pkgs.vim pkgs.tmux pkgs.nixd
    pkgs.nil pkgs.package-version-server pkgs.btop
    pkgs.flatpak pkgs.gnumake pkgs.musl pkgs.gcc
    pkgs.btrfs-progs pkgs.efibootmgr pkgs.refind
    pkgs.os-prober pkgs.pipewire pkgs.playerctl
    pkgs.xdg-desktop-portal pkgs.xdg-desktop-portal-wlr
    pkgs.xwayland-satellite

    # wm
    inputs.driftwm.packages.${pkgs.stdenv.hostPlatform.system}.default
    pkgs.uwsm pkgs.brightnessctl

    # ui, wallpapers
    pkgs.quickshell pkgs.awww pkgs.hellwal pkgs.cava pkgs.qt6.qtdeclarative

    # wo/ ui utils
    pkgs.wl-clipboard pkgs.cliphist

    # wm helpers
    pkgs.hyprpicker pkgs.grim

    pkgs.bluez pkgs.blueman
    pkgs.throne pkgs.ark
  ];
}
