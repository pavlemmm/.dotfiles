{ pkgs, ... }:

let
  hyprexpo = pkgs.hyprlandPlugins.mkHyprlandPlugin {
    pluginName = "hyprexpo";
    version = "0.57.2+1";
    src = pkgs.fetchFromGitHub {
      owner = "sandwichfarm";
      repo = "hyprexpo";
      rev = "02eae16f85e1cbd6d37617f2bf84bdf1d19d3742";
      hash = "sha256-tqf+aJ8Tl8EnyaFAz8GxTqoOc2WEvGEnF6PkCeeZHrs=";
    };
    nativeBuildInputs = [ pkgs.cmake ];
    buildInputs = [ pkgs.hyprgraphics ];
    doCheck = true;
    checkPhase = "ctest --output-on-failure";
    meta.description = "HyprExpo workspace overview";
  };
in
{
  system.build.hyprexpo = hyprexpo;
  environment.sessionVariables.HYPREXPO_PLUGIN = "${hyprexpo}/lib/libhyprexpo.so";
}
