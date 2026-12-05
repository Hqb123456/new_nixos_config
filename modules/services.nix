{ config, lib, pkgs, ... }:

{
	services.printing.enable = true;

	services.pipewire = {
		enable = true;
		pulse.enable = true;
	};

	services.libinput.enable = true;

	services.openssh.enable = true;

	services.flatpak.enable = true;

	services.emacs = {
		enable = true;
		package = pkgs.emacs-gtk;
	};
	services.displayManager.defaultSession = "niri";
services.restic.backups.home = {
    initialize = true;
    repository = "/home/shorin/restic/repo";
    passwordFile = "/home/shorin/restic/passwd";

    paths = [
      "/home/shorin"
    ];

    exclude = [
      "/home/shorin/restic" # 排除备份目录自身
      "/home/shorin/.cache"
      "/home/shorin/.local/share/Trash"
      "/home/shorin/.cargo"
      "/home/shorin/.rustup"
      "/home/shorin/Downloads"
      "**/node_modules"
      "**/target"
      "**/.direnv"
    ];

    timerConfig = {
      OnCalendar = "daily";
      RandomizedDelaySec = "30m";
      Persistent = true;
    };

    pruneOpts = [
      "--keep-daily 7"
      "--keep-weekly 4"
      "--keep-monthly 3"
    ];
  };
}
