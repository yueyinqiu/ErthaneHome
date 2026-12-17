{ pkgs, ... }:
{
  programs.pi-coding-agent.extraPackages = [
    pkgs.python314
    pkgs.jq
  ];

  programs.pi-coding-agent.context = builtins.readFile ./agent.md;

  programs.pi-coding-agent.settings.retry = {
    maxRetries = 30;
    baseDelayMs = 1000;
    maxAgentDelayMs = 1000;
  };
}
