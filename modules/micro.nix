{ inputs, ... }:
{
  flake.modules.homeManager.micro =
    { pkgs, ... }:
    let
      yui = inputs.yui.packages.${pkgs.stdenv.hostPlatform.system}.micro;
    in
    {
      programs.micro = {
        enable = true;
        settings.colorscheme = "yui_light";
      };

      # Only link individual files. Micro writes its own state (backups/,
      # buffers/) to the same directory, so that has to stay writable.
      xdg.configFile = {
        "micro/colorschemes/yui_dark.micro".source = "${yui}/micro/yui_dark.micro";
        "micro/colorschemes/yui_light.micro".source = "${yui}/micro/yui_light.micro";

        "micro/bindings.json".source = (pkgs.formats.json { }).generate "micro-bindings" {
          "Alt-/" = "lua:comment.comment";
          "CtrlUnderscore" = "lua:comment.comment";
        };
      };
    };
}
