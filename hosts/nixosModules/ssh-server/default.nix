{ ... }:
{
  services.openssh = {
    enable = true;
    settings = {
      AuthenticationMethods = "publickey,password";
      Banner = ./banner.txt;
    };
  };
  users.users.dani.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJEE/75WcJFpPJpvzXHhKrNqepUG+pkJG5aYnsOnqK4p" # g15
  ];
}
