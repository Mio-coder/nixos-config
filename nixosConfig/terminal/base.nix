{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    neovim
    git
    wget
    fd
    ripgrep
    btop-cuda
    nvtop
    jq
    file
  ];
  environment.variables.EDITOR = "nvim";

  # time
  services.chrony.enable = true;
}
