{ pkgs, ... }:
let
  gitCmScript = pkgs.writeShellApplication {
    name = "git-cmp-helper";
    runtimeInputs = with pkgs; [ git gawk coreutils ];
    text = ''
      msg="$1"
      shift

      git add .

      added=$(git diff --cached --name-status --diff-filter=A | awk '{print $2}' | paste -sd ", " -)
      updated=$(git diff --cached --name-status --diff-filter=M | awk '{print $2}' | paste -sd ", " -)
      removed=$(git diff --cached --name-status --diff-filter=D | awk '{print $2}' | paste -sd ", " -)

      body=""
      [ -n "$added" ] && body="''${body}add: ''${added}\n"
      [ -n "$updated" ] && body="''${body}upd: ''${updated}\n"
      [ -n "$removed" ] && body="''${body}rm: ''${removed}\n"

      if [ -n "$body" ]; then
        printf "%s\n\n%b" "$msg" "$body" | git commit -F - "$@"
      else
        git commit -m "$msg" "$@"
      fi
      git push
    '';
  };
in
{
  programs.git = {
    enable = true;
    settings = {
      alias = {
        cmp = "!${gitCmScript}/bin/git-cmp-helper";
      };
    };
  };
}
