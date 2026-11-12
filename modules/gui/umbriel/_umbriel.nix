{
  modules.nixos.gui.umbriel =
  {
    inputs
  }:
  {
    imports = [
      inputs.umbriel.nixosModules.default
    ];

    programs.umbriel.enable = true;

    programs.umbriel.settings = import ./_settings.nix { };

    services.gnome.gnome-keyring.enable = true;
    security.pam.services.greetd.enableGnomeKeyring = true;

    custom.persist.user = {
      directories = [
        ".local/share/keyrings"
      ];
    };
  };
}
