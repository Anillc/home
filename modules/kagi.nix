{ pkgs, ... }: {
  systemd.user.services.kagi = {
    Unit.Description = "kagi";
    Install.WantedBy = [ "default.target" ];
    Service = {
      ExecStart = "${pkgs.writeScript "kagi" ''
        #!${pkgs.runtimeShell}
        exec ${pkgs.openssh}/bin/ssh -tt -R '*:0' \
          -F /dev/null -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
          -p 222 guest/$HOSTNAME@gw.ani.llc \
          < <(exec ${pkgs.coreutils}/bin/sleep infinity)
      ''}";
      StandardOutput = "null";
      Restart = "on-failure";
      RestartSec = 10;
    };
  };
}
