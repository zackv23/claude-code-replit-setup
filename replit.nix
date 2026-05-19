{ pkgs }: {
  deps = [
    pkgs.nodejs_20
    pkgs.nodePackages.npm
  ];

  env = {
    CLAUDE_CONFIG_DIR = "/home/runner/workspace/.claude-user";
  };
}
