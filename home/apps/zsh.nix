{ pkgs, ... }:

{
  programs.zsh = {
    enable = true;

    shellAliases = {
      rebuild = ''
        (
          set -e

          CONFIG_DIR="$HOME/.config/nixos"
          cd "$CONFIG_DIR"

          echo "==> Checking for flake updates..."

          nix flake update --dry-run 2>&1 || true

          echo ""
          echo "==> Updating flake inputs..."
          nix flake update

          if ! git diff --quiet -- flake.lock; then
            echo "==> Flake updates detected:"
            git diff --stat -- flake.lock
            git diff -- flake.lock
          else
            echo "==> Flake is already up to date."
          fi

          echo ""
          echo "==> Rebuilding NixOS..."
          sudo nixos-rebuild switch --flake ".#rabotnik"

          echo ""
          echo "==> Rebuild successful!"

          if [[ -n "$(git status --porcelain)" ]]; then
            echo "==> Changes detected:"
            git status --short

            echo "==> Adding changes..."
            git add -A

            echo "==> Committing changes..."
            git commit -m "Update NixOS configuration"

            echo "==> Changes committed."
          else
            echo "==> No changes to commit."
          fi

          echo ""
          echo "==> Done!"
        )
      '';
 
      garbage = "sudo nix-collect-garbage -d && nix-collect-garbage -d";
    };

    oh-my-zsh = {
      enable = true;
      theme = "arrow";

      plugins = [
        "git"
        "sudo"
        "docker"
      ];
    };

	initContent = ''
		export PKG_CONFIG_PATH="$(find /run/current-system/sw/lib \
	    -type f -name '*.pc' -printf '%h:' 2>/dev/null)"
	'';
  };
}
