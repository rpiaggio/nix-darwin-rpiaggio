{ config, username, ... }:

{
  # import sub modules
  imports = [
    ./shell.nix
    ./core.nix
    ./git.nix
  ];

  # Home Manager needs a bit of information about you and the
  # paths it should manage.
  home = {
    username = username;
    homeDirectory = "/Users/${username}";

    # This value determines the Home Manager release that your
    # configuration is compatible with. This helps avoid breakage
    # when a new Home Manager release introduces backwards
    # incompatible changes.
    #
    # You can update Home Manager without changing this value. See
    # the Home Manager release notes for a list of state version
    # changes in each release.
    stateVersion = "23.11";

    # ~/bin is the live `home/bin` folder of this repo, not a copy in the
    # store, so a script is edited in place and needs no rebuild.
    file."bin".source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/.config/nix-darwin/home/bin";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
