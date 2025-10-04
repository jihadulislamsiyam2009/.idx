{ pkgs, ... }: {
  # Which nixpkgs channel to use
  channel = "stable-24.05"; # or "unstable"

  # Core packages (Linux VPS feel)
  packages = [
    # Essentials
    pkgs.git
    pkgs.curl
    pkgs.wget
    pkgs.unzip
    pkgs.zip
    pkgs.sudo
    pkgs.htop
    pkgs.ncdu
    pkgs.tree
    pkgs.tmux
    pkgs.vim
    pkgs.neovim
    pkgs.zsh
    pkgs.bashInteractive

    # Networking
    pkgs.openssh
    pkgs.nettools
    pkgs.socat
    pkgs.nmap
    pkgs.tcpdump
    pkgs.bind

    # Languages & build tools
    pkgs.nodejs_20
    pkgs.python3
    pkgs.python311Packages.pip
    pkgs.gcc
    pkgs.gnumake
    pkgs.go
    pkgs.rustc
    pkgs.cargo
    pkgs.openjdk

    # Databases & servers
    pkgs.mysql
    pkgs.postgresql
    pkgs.redis
    pkgs.mongodb
    pkgs.sqlite
    pkgs.nginx
    pkgs.apacheHttpd

    # Virtualization / cloud utils (limited in Firebase Studio sandbox)
    pkgs.qemu
    pkgs.qemu_kvm
    pkgs.cdrkit
    pkgs.cloud-utils
    pkgs.docker
    pkgs.podman

    # Security / DevOps tools
    pkgs.jq
    pkgs.wireshark
  ];

  # Default environment variables
  env = {
    EDITOR = "vim";
    SHELL = "bash";
  };

  idx = {
    # VS Code / Firebase Studio extensions
    extensions = [
      "ms-azuretools.vscode-docker"
      "ms-python.python"
      "ms-vscode.cpptools"
      "rust-lang.rust-analyzer"
      "golang.go"
      "redhat.vscode-yaml"
      "Dart-Code.flutter"
      "Dart-Code.dart-code"
      "svelte.svelte-vscode"
      "vue.volar"
    ];

    workspace = {
      # First-time setup (only once when workspace is created)
      onCreate = {
        npm-install = "npm install"; # Example, you can change
      };
      # Runs each time workspace restarts
      onStart = {
        greeting = "echo '🚀 VPS-like Linux environment loaded!'";
      };
    };

    # Preview system (optional)
    previews = {
      enable = true; # turn on preview support
      previews = {
        web = {
          command = [
            "npm"
            "run"
            "dev"
            "--"
            "--port"
            "$PORT"
            "--host"
            "0.0.0.0"
          ];
          manager = "web";
        };
      };
    };
  };
}
