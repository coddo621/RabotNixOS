{ ... }:

{
  security = {
    rtkit = {
      enable = true;
    };

    pam = {
      services = {
        login = {
          kwallet = {
            enable = true;
          };
        };
      };
    };
  };
}