{
  ...
}:

{
  programs.git = {
    enable = true;

    ##################################################
    # CHANGE THESE
    ##################################################

    settings = {
      user.name = "Oliver Ellis";
      user.email = "ellis.oliver@gmail.com";
      init.defaultBranch = "main";
      pull.rebase = false;
    };
  };
}