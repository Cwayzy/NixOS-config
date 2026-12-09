{
  flake.modules.homeManager.hypr-files = {
    xdg.configFile."hypr/scripts" = {
      source = ./scripts;
      recursive = true;
    };

    xdg.configFile."hypr/wallpapers" = {
      source = ./wallpapers;
      recursive = true;
    };
    
    xdg.configFile."hypr/xdph.conf".text = ''
      screencopy {
        allow_token_by_default = true
      }
    '';
  };
}
