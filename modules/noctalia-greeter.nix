{
  pkgs,
  ...
}:
{
  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      session = {
        default = "Hyprland";
      };
      cursor = {
        theme = "Bibata-Modern-Ice";
        size = 24;
        path = pkgs.bibata-cursors;
      };
    };
  };

  environment.etc."wayland-sessions/hyprland.desktop".text = ''
    [Desktop Entry]
    Name=Hyprland
    Comment=Hyprland compositor
    Exec=start-hyprland
    Type=Application
    DesktopNames=Hyprland
  '';
}
