{ ... }:
{
  programs.pi-coding-agent.models.providers.naxior = {
    baseUrl = "http://127.0.0.1:65210/v1";
    api = "openai-completions";
    compat = {
      supportsDeveloperRole = false;
    };
    models = [
      {
        id = "Qwen4-35B-A3B";
        name = "Qwen4-35B-A3B";
        contextWindow = 131072;
        maxTokens = 262144;
        reasoning = true;
        input = [
          "text"
          "image"
        ];
      }
    ];
  };
}
