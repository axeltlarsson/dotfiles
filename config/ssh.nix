{ pkgs, config, ... }:
{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings."*".AddKeysToAgent = "yes";

    extraConfig = ''
      ServerAliveInterval 15
      ServerAliveCountMax 3
      # UseKeychain only exists in macOS's ssh
      IgnoreUnknown UseKeychain
      # `ssh-add --apple-load-keychain` might be required after reboot
      UseKeychain yes

      IdentityFile ~/.ssh/id_ed25519

      HOST andrimner
        HostName andrimner.axellarsson.nu
        Port 1022
        IdentityFile ~/.ssh/id_ed25519

      HOST andrimner_local
        HostName 192.168.0.160
        IdentityFile ~/.ssh/id_ed25519

      HOST unlock_andrimner_local
        HostName 192.168.0.160
        User root
        HostKeyAlias unlock_andrimner
        IdentityFile ~/.ssh/andrimner_dropbear

      HOST unlock_andrimner
        HostName andrimner.axellarsson.nu
        Port 1022
        HostKeyAlias unlock_andrimner
        User root
        IdentityFile ~/.ssh/andrimner_dropbear

      HOST nixpi
        HostName nixpi.local
        User axel
        IdentityFile ~/.ssh/id_ed25519

      HOST leif
        HostName leif.arthro.ai
        Port 1022
        User axel
        IdentityFile ~/.ssh/id_ed25519

      HOST unlock_leif
        HostName leif.arthro.ai
        HostName 192.168.128.94
        User root
        HostKeyAlias unlock_leif
        IdentityFile ~/.ssh/leif_dropbear

      HOST storagebox
        HostName u731884.your-storagebox.de
        User u731884
        Port 23
        IdentityFile ~/.ssh/storagebox
        IdentitiesOnly yes
        KexAlgorithms mlkem768x25519-sha256,sntrup761x25519-sha512,sntrup761x25519-sha512@openssh.com
    '';
  };
}
