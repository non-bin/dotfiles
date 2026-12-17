{
  pkgs,
  ...
}:

{
  imports = [
    ../../imports/home/personal/base.nix
    ../../imports/home/common
  ];

  home.packages = with pkgs; [ libreoffice-stable ];
}
