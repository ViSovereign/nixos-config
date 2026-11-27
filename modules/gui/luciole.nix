{ inputs, ... }:
{
  modules.nixos.gui.luciole = _: {
    imports = [ inputs.luciole.nixosModules.default ];

    programs.luciole.enable = true;
    services.gvfs.enable = true;

    custom.persist.user.directories = [ ".config/luciole" ];

    custom.keybinds = {
      "Mod+E".spawn = [
        "luciole"
      ];
    };
  };
}
