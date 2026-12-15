{ config, pkgs, ... }:

{
  # Enable Syncthing service
  services.syncthing = {
    enable = true;
    user = "capris";
    dataDir = "/home/capris/Documents/Sync"; # Default sync directory
    configDir = "/home/capris/.config/syncthing"; # Config directory

    # Web GUI settings
    guiAddress = "127.0.0.1:8384"; # Only accessible locally by default

    # Open firewall ports for Syncthing
    openDefaultPorts = true;

    # Optional: Override settings - uncomment and modify as needed
    settings = {
      # Global options
      options = {
        globalAnnounceEnabled = true;
        localAnnounceEnabled = true;
        relaysEnabled = true;
        urAccepted = -1; # Don't send usage reporting
      };

      # Device configurations
      devices = {
        "capriomi" = {
          id = "PTX5Q4L-W3I4HH3-7WQAXF5-XEUQ6UJ-FIUQXHH-KIZPFF5-RFFVCHW-PG7R7QM";
          name = "myPhone";
          introducer = false;
        };
      };

      # Folder configurations
      folders = {
        "logseq" = {
          id = "logseq";
          path = "/home/capris/Documents/Sync/logseq";
          devices = [ "capriomi" ]; # Sync with your phone
          ignorePerms = false;
          # Only sync text files and images for logseq vault
          ignorePatterns = [
            "!*.md" # Include markdown files
            "!*.org" # Include org files
            "!*.txt" # Include text files
            "!*.edn" # Include EDN files (logseq config)
            "!*.json" # Include JSON files
            "!*.css" # Include CSS files
            "!*.js" # Include JavaScript files
            "!*.png" # Include PNG images
            "!*.jpg" # Include JPEG images
            "!*.jpeg" # Include JPEG images
            "!*.gif" # Include GIF images
            "!*.svg" # Include SVG images
            "!*.webp" # Include WebP images
            "!*/" # Include directories
            "*" # Ignore everything else
          ];
        };
        # Example additional folder - uncomment and modify as needed
        # "Documents" = {
        #   id = "documents";
        #   path = "/home/capris/Documents/Sync";
        #   devices = [ "device1" ];
        #   ignorePerms = false;
        # };
      };
    };
  };

  # Ensure the sync directories exist
  systemd.tmpfiles.rules = [
    "d /home/capris/Documents/Sync 0755 capris users -"
    "d /home/capris/Documents/Sync/logseq 0755 capris users -"
  ];

  # Optional: Add syncthing to environment packages for CLI access
  environment.systemPackages = with pkgs; [
    syncthing
    moonlight-qt
  ];
}
