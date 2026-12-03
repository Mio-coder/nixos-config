{
  pkgs,
  lib,
  ...
}: let
  commonFlags = [
    "-xc++"
    "-std=c++23"
    "-O3"

    # https://oooz.edu.pl/przewodnik/#testowanie
    # https://web.archive.org/web/20261203195240/https://oooz.edu.pl/przewodnik/
    "-Wall"
    "-Wextra"
    "-Wpedantic"
    "-Wconversion"
    "-Wshadow"
    "-Wfloat-equal"
    "-Wsign-conversion"
    "-Wlogical-op"
    "-Wduplicated-cond"
    "-Wduplicated-branches"
    "-Wnull-dereference"

    "-DDEBUG"
    "-ggdb3"
    "-g"
  ];
in {
  xdg.configFile."clangd/config.yaml".source = let
    yaml = pkgs.formats.yaml {};
  in
    yaml.generate "clangd-config.yaml" {
      CompileFlags = {
        Compiler = "g++";
        Add = let
          glibc = pkgs.glibc.dev;
          gcc = pkgs.gcc-unwrapped;
          ver = gcc.version;
          triplet = pkgs.stdenv.hostPlatform.config;

          cxxBase = "${gcc}/include/c++/${ver}";
          gccLibBase = "${gcc}/lib/gcc/${triplet}/${ver}";
        in
          [
            "-I${cxxBase}/"
            "-I${cxxBase}/${triplet}"
            "-I${cxxBase}/backward"
            "-I${gcc}/include"
            "-I${gccLibBase}/include"
            "-I${gccLibBase}/include-fixed"
            "-I${glibc}/include"
          ]
          ++ commonFlags;
      };
      Index.Background = "Skip";
    };
  home.file.".clang-format".text = ''
    IndentWidth: 4
  '';
  home.packages = [
    # (
    #   let
    #     libcxxLinkerScript = "${pkgs.llvmPackages_18.libcxx}/lib/libc++${pkgs.clangStdenv.hostPlatform.extensions.sharedLibrary}";
    #     libcxxSharedObject = "${libcxxLinkerScript}.1.0";
    #     flags =
    #       map (
    #         flag:
    #           if flag == libcxxLinkerScript
    #           then libcxxSharedObject
    #           else flag
    #       )
    #       pkgs.cling.flags;
    #     wrappedFlags =
    #       ["-I" "${placeholder "out"}/include"]
    #       ++ flags;
    #   in
    #     pkgs.cling.overrideAttrs (oldAttrs: {
    #       flags = wrappedFlags;
    #     })
    # )
    pkgs.cling
    (pkgs.writeShellScriptBin "g--" ''
      ${pkgs.gcc}/bin/g++ -O0 ${lib.join " " commonFlags} $@
    '')
  ];
}
