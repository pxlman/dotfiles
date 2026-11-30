{config, lib, pkgs, ...}:
{

    time.timeZone = config.cfg.timeZone;
    i18n.defaultLocale = config.cfg.locale;
    i18n.extraLocaleSettings = config.cfg.extraLocale;
# Fonts
    fonts.packages = with pkgs;[
#jetbrains-mono
# nerdfonts
        nerd-fonts.jetbrains-mono
            nerd-fonts.caskaydia-cove
            nerd-fonts.caskaydia-cove
            nerd-fonts.ubuntu
            nerd-fonts.ubuntu-mono
            nerd-fonts.hack
            nerd-fonts.fira-code
            source-code-pro # optional for spacemacs
            material-icons
            material-symbols

            font-awesome
# fira-code-nerdfont
#terminus-nerdfont
#hack-font
    ];
}
