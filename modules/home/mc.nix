{ pkgs, ... }:
{
  # Kolorowanie składni Nix w mcedit (mc nie ma go w zestawie)
  xdg.dataFile."mc/syntax/nix.syntax".source = ../../assets/mc/nix.syntax;

  # Własny spis składni zastępuje systemowy, dlatego reguła dla *.nix
  # jest dopisywana na początku spisu z zainstalowanej wersji mc.
  xdg.dataFile."mc/syntax/Syntax".source = pkgs.runCommand "mc-syntax" { } ''
    {
      echo 'file ..\*\\.nix$ Nix\sExpression'
      echo 'include nix.syntax'
      echo
      cat ${pkgs.mc}/share/mc/syntax/Syntax
    } > $out
  '';
}
