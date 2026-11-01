{ pkgs, ... }:

let
  r = pkgs.rWrapper.override { packages = with pkgs.rPackages; [ rmarkdown ]; };

  rStudio = pkgs.rstudioWrapper.override {
    packages = with pkgs.rPackages; [ rmarkdown ];
  };
in
{
  home.packages = [
    r
    rStudio
  ];
}
