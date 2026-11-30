{config, lib, pkgs, ...}:

{
# Firewall settings
    networking.firewall = {
        enable = true;
        allowedTCPPorts = config.cfg.firewall.tcpPorts;
        allowedUDPPorts = config.cfg.firewall.udpPorts;
    };
# Networking Hostname
    networking.hostName = config.cfg.hostname;
# Wifi enabling
    networking.networkmanager.enable = true;  # Easiest to use and most distros use this by default.
    # For the qemu
    networking.firewall.trustedInterfaces = [ "tap0" ];
    services.tailscale.enable = false;
# Configure network proxy if necessary
# networking.proxy.default = "http://user:password@proxy:port/";
# networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";
}
