{
  config,
  hostname,
  vars,
  ...
}:
{
  sops.secrets = {
    "syncthing/${hostname}/cert" = { };
    "syncthing/${hostname}/key" = { };
    "syncthing/password" = { };
  };
  services.syncthing = {
    enable = true;

    guiCredentials = {
      username = vars.user;
      passwordFile = config.sops.secrets."syncthing/password".path;
    };

    cert = config.sops.secrets."syncthing/${hostname}/cert".path;
    key = config.sops.secrets."syncthing/${hostname}/key".path;

    settings.options = {
      localAnnounceEnabled = false;
      globalAnnounceEnabled = false;
      relaysEnabled = false;
      natEnabled = false;
      urAccepted = -1;
    };

    overrideDevices = false;
    settings.devices = vars.syncthing.devices;

    overrideFolders = false;
    # FIXME: update the following to also be able to specify which host can share the folder from
    settings.folders = {
      "screenshots" = {
        devices = [
          "hawk"
          "axiom"
        ];
        id = "screenshots";
        path = "~/Pictures/Screenshots";
      };
      "notes" = {
        devices = [
          "hawk"
          "axiom"
          "anomaly"
          "impel"
        ];
        id = "notes";
        path = vars.paths.notes;
      };
      "state" = {
        devices = [
          "hawk"
        ];
        id = "state";
        path = "~/.local/share/arete-state";
        maxConflicts = 0;
      };
    };
  };
  home.file.".local/share/arete-state/.stignore".text = "(?d)*.tmp";
}
