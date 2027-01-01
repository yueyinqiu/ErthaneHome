{ ... }:
{
  programs.pi-coding-agent.models.providers.agnes = {
    baseUrl = "https://api.agnes-ai.cn/v1";
    api = "openai-completions";
    compat = {
      supportsDeveloperRole = false;
    };
    models = [
      {
        id = "agnes-3.1-flash";
        name = "agnes-3.1-flash";
        contextWindow = 520000;
        maxTokens = 65536;
        reasoning = true;
        input = [ "text" ];
      }
      {
        id = "agnes-3.0-flash";
        name = "agnes-3.0-flash";
        contextWindow = 520000;
        maxTokens = 65536;
        reasoning = true;
        input = [ "text" ];
      }
    ];
  };
}