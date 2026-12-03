{...}: {
  programs.tealdeer = {
    enable = true;
    settings = {
      # look like original
      display = {
        indent = {
          base = 2;
          command = 4;
        };
        show_title = true;
      };
      style = {
        command_name = {
          bold = false;
          foreground = "red";
        };
        description.bold = false;
        example_code.foreground = "red";
        example_text.foreground = "green";
        example_variable.underline = false;
      };
    };
  };
}
