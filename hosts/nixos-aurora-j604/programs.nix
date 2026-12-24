{
  username,
  lib,
  config,
  ...
}:
{
  # Swap modifier keys to mimic PC layout

  boot.kernelModules = [ "hid_apple" ];

  boot.extraModprobeConfig = ''
    options hid_apple swap_fn_leftctrl=1
    options hid_apple swap_opt_cmd=1
  '';

  home-manager.users.${username} =
    { ... }:
    {
      programs.noctalia.settings = {
        bar.default.enabled = lib.mkForce false;
        bar.notched.enabled = lib.mkForce true;
      };
    };

  age.secrets.ProtonVPN_US_Arizona = {
    file = ../../secrets/ProtonVPN_Aurora_J604_US-AZ-103.age;
    mode = "0400";
  };

  networking.wg-quick.interfaces.Proton_US_AZ = {
    configFile = config.age.secrets.ProtonVPN_US_Arizona.path;
    autostart = true;
  };
}
