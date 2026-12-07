{ lib, config,unstable, pkgs, ... }:
let
withDev = pkg: [ pkg pkg.dev ];
mycenv = pkgs.buildEnv {
    name = "my-c-env";
    paths = with pkgs; [
        gdb
            glib.dev
            glibc.dev
            gtk3.dev
            gtk4.dev
            zlib.dev
            ncurses.dev
            libgcrypt.dev
            libevent.dev
            curl.dev
            jsoncpp.dev
            imgui
            freetype
            ffmpeg-full # for video encoding and decoding in some tools like ghidra 
            ffmpeg-full.dev
            cmake
            gnumake
            pkg-config
            hwloc
            numactl
            # mpi.dev
            boost.dev
            boost.dev
            # gmp.dev
            # gmpxx.dev
    ];
};
android = pkgs.androidenv.composeAndroidPackages {
    platformVersions = [ "33" ]; # Choose platform version you need
        buildToolsVersions = [ "33.0.2" ];
    abiVersions = [ "x86_64" ]; # For emulator
};
in
{
    options = {
        development = {
            enable = lib.mkEnableOption "Enable development environment configuration.";
        };
        windows-dev = {
            enable = lib.mkEnableOption "Enable Windows development environment configuration.";
        };
    };
    config = lib.mkIf config.development.enable {
        nixpkgs.config.android_sdk.accept_license = true; # Accept android sdk license

            home.packages = with pkgs; [
### Formatting and Nix Tools
            jsonfmt
                nixpkgs-fmt
                ripgrep # for searching in files in neovim
                git-filter-repo

### Android development
                android-studio #.overrideAttrs (old: { unpackPhase = "true"; })  # disable the default unpacking
                android.androidsdk
                android.platform-tools
# android.cmdline-tools
# unstable.gradle
                unstable.android-tools
                javaPackages.compiler.openjdk17

### Database Tools
                sqlcmd

### Web Development and JS Ecosystem
                yarn
                openssl.dev
                unstable.nodejs_26
                unstable.prisma # DB orms for nodejs
                unstable.prisma-engines_7 # db orms
                postman

### Editors and IDEs
                unstable.vscode
                sublime3
# jetbrains.phpstorm
# jetbrains.clion
# jetbrains.pycharm-professional
# jetbrains.idea-ultimate

### Virtualization and Containers
                docker

### Qt Development
                qtcreator # To make qt gui programs
# libsForQt5.full deprecated
               libsForQt5.qtutilities
               libsForQt5.qtmultimedia
               libsForQt5.qtx11extras
# libsForQt5.qtwebsockets
# libsForQt5.qtwebchannel
                libsForQt5.qtstyleplugins
                libsForQt5.qt5ct
                qt5.qtxmlpatterns
# libsForQt5.qt5.qtwebview
                qt5.qtwayland
                qt5.qttools

### PHP Development
                php84Packages.composer
                php84Extensions.sqlite3
                php84Extensions.mysqli
                php84Extensions.curl
                php84

### Systems, Networking, and HPC
                tftp-hpa # for tftp server and client (adv-os)
                mpi # for parallel computing in c++ (hpc)
                mpi.dev
                hwloc
                numactl

### Logic Programming and AI
# swi-prolog # Prolog interpreter (ai)
                swi-prolog-gui # Prolog interpreter (ai)

### C++ Development Tools and Libraries
                # mycenv
                gcc
                # gcc.cc
                gdb
                cmake
                gnumake
                pkg-config
                boost
                boost.dev
                glib.dev
                glibc.dev
                gtk3.dev
                gtk4.dev
                zlib.dev
                ncurses.dev
                ncurses
                libgcrypt.dev
                libevent.dev
                curl.dev
                jsoncpp.dev
                gtk3.dev
                gtk-layer-shell
                gtk-layer-shell.dev
                imgui
                freetype
                ffmpeg-full # for video encoding and decoding in some tools like ghidra 
                ffmpeg-full.dev
                linuxHeaders
                # mips-gcc # takes ~= 2GB
                pkgs.pkgsCross.mips-linux-gnu.buildPackages.gcc
                # pkgs.pkgsCross.mips-linux-gnu.gcc.cc
# GMP Bundle
                (buildEnv {
                 name = "gmp-with-cxx";
                 paths = with pkgs; [
                 gmp # C++ library for arbitrary precision arithmetic
                 gmp.dev
                 gmpxx # C++ library for arbitrary precision arithmetic (C++ interface)
                 gmpxx.dev 
                 ];
                 })

### Hardware Description Languages
        iverilog # Verilog simulator (arch)

### Python Interpreter and Modules
            (python3.withPackages (python-pkgs: with python-pkgs; [
                                     uv
                                     ipython
                                     pwntools
                                     requests
                                     sympy
                                     uni-curses
                                     evdev
                                     python-uinput
                                     ipykernel
                                     pandas
                                     numpy
                                     sklearn-compat
                                     matplotlib
                                     pip
                                     tkinter
                                     pillow
                                     ttkbootstrap
            ]))
            (pkgs.writeShellScriptBin "mingw64-g++" ''
             C_INCLUDE_PATH="" CPLUS_INCLUDE_PATH="" CPATH="" \
             NIX_CFLAGS_COMPILE="-isystem ${pkgs.pkgsCross.mingw-msvcrt-x86_64.windows.mcfgthreads.dev}/include" \
             ${pkgs.pkgsCross.mingw-msvcrt-x86_64.stdenv.cc}/bin/x86_64-w64-mingw32-g++ "$@" \
             -I${pkgs.pkgsCross.mingw-msvcrt-x86_64.windows.pthreads}/include \
             -I${pkgs.pkgsCross.mingw-msvcrt-x86_64.windows.mcfgthreads.dev}/include \
             -I${pkgs.pkgsCross.mingw-msvcrt-x86_64.stdenv.cc}/include \
             -L${pkgs.pkgsCross.mingw-msvcrt-x86_64.windows.pthreads}/lib \
             -L${pkgs.pkgsCross.mingw-msvcrt-x86_64.windows.mcfgthreads}/lib \
             -static -lgdi32
             '')
            ];
        home.sessionVariables = {
            _JAVA_AWT_WM_NONREPARENTING=1;
            PYTHONPATH = "${pkgs.python312}/lib/python3.12/site-packages";
            ANDROID_HOME = "$HOME/Android/Sdk";
            # CPLUS_INCLUDE_PATH = "$HOME/.nix-profile/include";
            C_INCLUDE_PATH = "${pkgs.glibc.dev}/include:$HOME/.nix-profile/include";
            CPLUS_INCLUDE_PATH = "${pkgs.gcc.cc}/include/c++/${pkgs.gcc.version}:${pkgs.gcc.cc}/include/c++/${pkgs.gcc.version}/${pkgs.stdenv.hostPlatform.linuxArch}-unknown-linux-gnu:${pkgs.glibc.dev}/include:$HOME/.nix-profile/include";
            LD_LIBRARY_PATH = "$LD_LIBRARY_PATH:$HOME/.nix-profile/lib:/run/current-system/sw/lib:/run/opengl-driver/lib:/run/opengl-driver-32/lib:${pkgs.libdecor}/lib";

            NIX_LD_LIBRARY_PATH = "$NIX_LD_LIBRARY_PATH:$HOME/.nix-profile/lib:/run/current-system/sw/lib";
            PRISMA_SCHEMA_ENGINE_BINARY="${unstable.prisma-engines_7}/bin/schema-engine";
            PRISMA_QUERY_ENGINE_BINARY="${unstable.prisma-engines_7}/bin/query-engine";
            PRISMA_QUERY_ENGINE_LIBRARY="${unstable.prisma-engines_7}/lib/libquery_engine.node";
            PRISMA_FMT_BINARY="${unstable.prisma-engines_7}/bin/prisma-fmt";
        };
        programs.tmux.enable = true;
    };
}
