{ username, lib, ... }: {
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
}
