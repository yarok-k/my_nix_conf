{ pkgs, ... }:

pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    clang
    gcc
    gdb
    cmake
  ];
  LIBCLANG_PATH = "${pkgs.llvmPackages.libclang.lib}/lib";
}
