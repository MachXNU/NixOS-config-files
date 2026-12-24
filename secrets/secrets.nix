let
  macbook-pro-m4 = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKowU0cheZvziZQytTqOVF9LMzztug4tvQLPQHFB1H4i";
  aurora-j604 = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIK37eB4FKSKV7ZrH7sBmRIAennV1T3JtWpaOWwr92l1n";
in
{
  # Generate with nix run github:ryantm/agenix -- -e mySecret.age
  # "mySecret.age" = {
  #   publicKeys = [ asustor ];
  #   armor = true;
  # };
  "MacBook-Pro-M4-ProtonVPN-Netherlands-NL-752.age" = {
    publicKeys = [ macbook-pro-m4 ];
    armor = true;
  };

  "MacBook-Pro-M4-pwncollege.age" = {
    publicKeys = [ macbook-pro-m4 ];
    armor = true;
  };
  "ProtonVPN_Aurora_J604_US-AZ-103.age" = {
    publicKeys = [ aurora-j604 ];
    armor = true;
  };
  "ProtonVPN_Aurora_J604_NL-814.age" = {
    publicKeys = [ aurora-j604 ];
    armor = true;
  };
}
