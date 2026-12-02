{ config, pkgs, inputs, lib, ...}:

{
 ## ENABLE PROGRAMS
 programs.steam.enable = true;
 programs.firefox.enable = false;
 programs.kde-pim.enable = false;
 programs.nix-ld.enable = true;
 programs.ccache.enable = true;

 ## COMPATABILITY
 programs.nix-ld.libraries = with pkgs; [];
 programs.appimage = {
  enable = true;
  binfmt = true;
 };

 ## SYSTEM PACKAGES
 environment.systemPackages = [
   pkgs.fastfetch
   pkgs.btop
   pkgs.ncdu
   pkgs.pkg-config
   pkgs.python3
   pkgs.wineWow64Packages.stable
   pkgs.winetricks
   pkgs.wl-clipboard
   pkgs.unrar
   pkgs.p7zip
   pkgs.kdePackages.kde-cli-tools
   pkgs.kdePackages.kdialog
   pkgs.git
   pkgs.nil
   pkgs.klassy
   pkgs.scrcpy
   pkgs.waydroid-helper
   pkgs.lc0
   pkgs.en-croissant
   pkgs.aria2
 ];

 ## USER PACKAGES
 users.users.cris441.packages = with pkgs;  [
   (chromium.override { enableWideVine = true; })
   vesktop
   lutris
   krita
   zapzap
   vlc
   theclicker
   mpv
   vinegar
   chromium
   vscodium
   gamescope
   sc-controller
   hydralauncher
   protonplus
   papirus-icon-theme
   inputs.mocktail.packages.${pkgs.system}.default
 ];

 ## EXCLUDE PACKAGES
 environment.plasma6.excludePackages = with pkgs.kdePackages; [
   qrca
   elisa
   kwalletmanager
 ];
}
