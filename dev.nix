{ pkgs, ... }: {
  # চ্যানেল নির্বাচন - stable-24.11 হলো সর্বশেষ stable রিলিজ
  channel = "stable-24.11";
  
  # প্যাকেজ ইনস্টলেশন
  packages = [
    # সিস্টেম টুলস
    pkgs.curl
    pkgs.git
    pkgs.wget
    pkgs.vim
    pkgs.htop
    pkgs.tree
    pkgs.unzip
    pkgs.zip
    
    # প্রোগ্রামিং ল্যাঙ্গুয়েজ এবং রানটাইম
    pkgs.nodejs_22
    pkgs.python3
    pkgs.python3Packages.pip
    pkgs.go
    pkgs.rustc
    pkgs.cargo
    pkgs.jdk21
    
    # বিল্ড টুলস
    pkgs.gcc
    pkgs.gnumake
    pkgs.cmake
    pkgs.maven
    
    # ডাটাবেস ক্লায়েন্ট
    pkgs.postgresql
    pkgs.mongodb
    pkgs.redis
    
    # Google Cloud SDK (অতিরিক্ত কম্পোনেন্ট সহ)
    (pkgs.google-cloud-sdk.withExtraComponents [
      pkgs.google-cloud-sdk.components.cloud-datastore-emulator
      pkgs.google-cloud-sdk.components.pubsub-emulator
    ])
    
    # Firebase টুলস
    pkgs.nodePackages.firebase-tools
    
    # ডকার (rootless)
    pkgs.docker
  ];
  
  # এনভায়রনমেন্ট ভ্যারিয়েবল
  env = {
    NODE_ENV = "development";
    PYTHON_VERSION = "3.11";
    # PATH এ কাস্টম লোকেশন যোগ করা
    PATH = [
      "$HOME/.local/bin"
      "$HOME/bin"
    ];
  };
  
  # IDX স্পেসিফিক কনফিগারেশন
  idx = {
    # VS Code এক্সটেনশন
    extensions = [
      # প্রোগ্রামিং ল্যাঙ্গুয়েজ সাপোর্ট
      "ms-python.python"
      "golang.go"
      "rust-lang.rust-analyzer"
      "redhat.java"
      
      # ওয়েব ডেভেলপমেন্ট
      "dbaeumer.vscode-eslint"
      "esbenp.prettier-vscode"
      "bradlc.vscode-tailwindcss"
      
      # Firebase এবং Cloud
      "GoogleCloudTools.cloudcode"
      
      # টুলিং
      "eamodio.gitlens"
      "ms-azuretools.vscode-docker"
    ];
    
    # প্রিভিউ কনফিগারেশন
    previews = {
      enable = true;
      previews = {
        web = {
          command = ["npm" "run" "dev"];
          manager = "web";
          env = {
            PORT = "3000";
          };
        };
      };
    };
    
    # ওয়ার্কস্পেস লাইফসাইকেল হুকস
    workspace = {
      # প্রথমবার workspace তৈরি হলে
      onCreate = {
        install-deps = "npm install";
        setup-git = ''
          git config --global user.name "Your Name"
          git config --global user.email "your.email@example.com"
        '';
      };
      
      # workspace স্টার্ট হলে
      onStart = {
        run-dev = "npm run dev";
      };
      
      # workspace ওপেন হলে কোন ফাইল খুলবে
      default.openFiles = [
        "src/index.js"
        "README.md"
      ];
    };
  };
  
  # সার্ভিস এনাবল করা
  services = {
    # PostgreSQL ডাটাবেস
    postgres = {
      enable = true;
      extensions = ["pgvector"];
      enableTcp = true;
    };
    
    # MongoDB
    mongodb = {
      enable = true;
      port = 27017;
    };
    
    # Redis
    redis = {
      enable = true;
    };
    
    # Docker (rootless mode)
    docker = {
      enable = true;
    };
  };
}
