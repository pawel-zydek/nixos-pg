{ ... }:
{
  # Agenta SSH uruchamia GNOME (gcr-ssh-agent w modules/nixos/desktop/gnome.nix).
  # Hasło do klucza pamięta w pęku kluczy, ale tylko gdy obok klucza leży plik .pub.
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;          # nowa forma ustawień w Home Managerze 26.05
    settings."*" = {
      AddKeysToAgent = "yes";             # klucz trafia do agenta przy pierwszym użyciu
    };
    settings."ansible-prod" = {
      HostName = "10.200.200.10";
      User = "pzydek";
      IdentityFile = "~/.ssh/ansible_prod";
      IdentitiesOnly = true;
    };
  };
}
