{
  username,
  lib,
  config,
  ...
}:
{
  # Swap modifier keys to mimic PC layout

  boot.kernelModules = [ "hid_apple" ];
  boot.kernelParams = [ "mem_sleep_default=s2idle" ];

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

  age.secrets.ProtonVPN_NL = {
    file = ../../secrets/ProtonVPN_Aurora_J604_NL-814.age;
    mode = "0400";
  };

  networking.wg-quick.interfaces.Proton_NL = {
    configFile = config.age.secrets.ProtonVPN_NL.path;
    autostart = false;
  };

  age.secrets = {
    proton-us-az = {
      file = ../../secrets/ProtonVPN_Aurora_J604_US-AZ-103.age;
      path = "/etc/NetworkManager/system-connections/proton-us-az.nmconnection";
      mode = "0600";
      owner = "root";
      group = "root";
    };

    proton-nl = {
      file = ../../secrets/ProtonVPN_Aurora_J604_NL-814.age;
      path = "/etc/NetworkManager/system-connections/proton-nl.nmconnection";
      mode = "0600";
      owner = "root";
      group = "root";
    };
  };
}
