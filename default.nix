{ pkgs, ... }:
{
  programs.hyprland.enable = true;
  fonts.packages = [ pkgs.jetbrains-mono ];
  environment.systemPackages = with pkgs; [
    kitty waybar wofi swaybg fastfetch btop cmatrix tty-clock cava
    wireplumber playerctl
    (writeShellApplication {
      name = "noir-install";
      runtimeInputs = [ coreutils ];
      text = ''
        bash ${./install.sh} ${./config}
      '';
    })
  ];
}
