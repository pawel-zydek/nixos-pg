{
  programs.bash = {
    enable = true;
    enableCompletion = true;

    shellAliases = {
      rebuild = "sudo nixos-rebuild switch --flake ~/nixos-pg";
    };

    historyControl = [ "ignoredups" "ignorespace" ];  # bez duplikatów, spacja na początku = nie zapisuj
    historySize = 10000;
  };
}
