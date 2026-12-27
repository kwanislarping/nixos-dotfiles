{ pkgs, ... }: {
    programs.neovim = {
        enable = true;
        defaultEditor = true;
        plugins = with pkgs.vimPlugins; [
            tokyonight-nvim
        ];
        initLua = builtins.readFile ./init.lua;
    };
}
