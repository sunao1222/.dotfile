{
  programs.nixvim = {
    clipboard = {
      register = [
        "unnamed"
        "unnamedplus"
      ];
      providers.wl-copy = {
        enable = true;
      };
    };
    opts = {
      cursorline = true;
      expandtab = true;
      fileencoding = "utf-8";
      guicursor = "n:blinkon0";
      ignorecase = true;
      listchars = "tab:▸\\ ,eol:↲,space:･";
      list = true;
      mouse = "";
      number = true;
      shiftwidth = 2;
      swapfile = false;
      tabstop = 2;
    };
  };
}
