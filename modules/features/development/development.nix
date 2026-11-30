{...}: {
  flake.homeModules.development = {
    pkgs,
    config,
    lib,
    ...
  }: {
    home.packages = with pkgs; [
      # Databases
      #dbeaver-bin
      #jetbrains.datagrip

      # C
      gcc
      gnumake
      # jetbrains.clion

      # Go
      go
      gopls
      delve

      # .NET
      dotnet-sdk_9

      # Java
      jdk25
      maven
      gradle
      jetbrains.idea

      # Node & Python
      nodejs_24
      pnpm
      micromamba

      # Latex
      texliveFull
      graphviz
      inkscape

      # Dev Tools
      devenv
      obsidian

      # Etcher
      caligula

      # Creative tools
      gimp
      blender
    ];

    # --- Session Paths ---
    home.sessionPath = [
      "${config.home.homeDirectory}/go/bin"
    ];

    # --- Session Variables ---
    home.sessionVariables = {
      # .NET - needed because ~/.dotnet (manually installed) can't find ICU on NixOS
      DOTNET_SYSTEM_GLOBALIZATION_INVARIANT = "1";
    };

    systemd.user.sessionVariables = {
      DOTNET_SYSTEM_GLOBALIZATION_INVARIANT = "1";

      # Go
      GOPATH = "${config.home.homeDirectory}/go";

      # Java
      JAVA_HOME = "${pkgs.jdk25}/lib/openjdk";
      LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [
        pkgs.libXxf86vm
        pkgs.libXtst
        pkgs.libglvnd
        pkgs.gtk3
        pkgs.glib
        pkgs.cairo
        pkgs.pango
        pkgs.atk
        pkgs.gdk-pixbuf
      ];
    };

    # JDK Source Linking
    home.file.".jdks/nixos-jdk25".source = "${pkgs.jdk25}/lib/openjdk";
  };
}
