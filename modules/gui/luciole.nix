{ inputs, ... }:
{
  modules.nixos.gui.luciole = { ... }: {
    imports = [ inputs.luciole.nixosModules.default ];

    programs.luciole.enable = true;
    services.gvfs.enable = true;

    custom.keybinds = {
      "Mod+E".spawn = [
        "luciole"
      ];
    };

  };
}
