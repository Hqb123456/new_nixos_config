{ config, lib, pkgs, ... }:

{
	programs.msime.enable = true;
	i18n.inputMethod = {
		type = "fcitx5";
		enable = true;
		fcitx5 = {
			addons = with pkgs; [
				fcitx5-gtk
					(libsForQt5.fcitx5-qt)
					qt6Packages.fcitx5-chinese-addons
			];
		};
	};

	environment.sessionVariables = {
		LIBVA_DRIVER_NAME = "iHD";
#GTK_IM_MODULE = "fcitx";
		GTK_ICON_THEME = "Adwaita";
		QT_IM_MODULE = "fcitx";
		XMODIFIERS = "@im=fcitx";
	};

	environment.variables = {
		QT_QPA_PLATFORM_PLUGIN_PATH = "${pkgs.qt6.qtbase.outPath}/lib/qt-6/plugins";
    EDITOR = "nvim";
    VISUAL = "nvim";
TERMINAL = "ghostty";
	};

  xdg.mime = {
    enable = true;
    defaultApplications = {
      # 文件夹默认用 Bennu 打开
      "inode/directory" = [ "bennu.desktop" ];
      "x-scheme-handler/terminal" = [ "com.mitchellh.ghostty.desktop" ];
      # 常见文本类型默认用 Vim 打开（需确保存在对应 .desktop 文件）
      "text/plain" = [ "nvim.desktop" ];
      "text/x-markdown" = [ "nvim.desktop" ];
      "application/json" = [ "nvim.desktop" ];
    };
};

	i18n.defaultLocale = "zh_CN.UTF-8";

	i18n.extraLocaleSettings = {
		LC_TIME = "zh_CN.UTF-8";
		LC_MONETARY = "zh_CN.UTF-8";
	};

	console = {
		font = "Lat2-Terminus16";
		keyMap = "us";
	};

}
