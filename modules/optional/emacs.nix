_: {
  flake.modules.homeManager.emacs =
    { pkgs, ... }:

    {
      programs.emacs = {
        enable = true;
        package = pkgs.emacs-pgtk;
      };
    };
}
