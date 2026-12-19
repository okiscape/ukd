{ config, ... }:
{
  xdg.configFile."hellwal/templates".source =
    ../../../../common/hellwal;

  xdg.configFile."strata/themes/hellwal.toml".source =
    config.lib.file.mkOutOfStoreSymlink "${config.xdg.cacheHome}/hellwal/strata.toml";

  systemd.user.tmpfiles.rules = [
    "d %h/.cache/hellwal/cache 0755 - - -"
  ];
}
