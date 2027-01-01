{ ... }:
{
  programs.pi-coding-agent.models.providers.tongji = {
    baseUrl = "https://agi.tongji.edu.cn/v1";
    api = "openai-completions";
    compat = {
      supportsDeveloperRole = false;
    };
    models = [
      {
        id = "DeepSeek-V4.1-Flash";
        name = "DeepSeek-V4.1-Flash";
        contextWindow = 1048576;
        maxTokens = 393216;
        reasoning = true;
        input = [
          "text"
          "image"
        ];
      }
      {
        id = "GLM-5.4";
        name = "GLM-5.4";
        contextWindow = 524288;
        maxTokens = 131072;
        reasoning = true;
        input = [ "text" ];
      }
      {
        id = "GLM-5.3";
        name = "GLM-5.3";
        contextWindow = 524288;
        maxTokens = 131072;
        reasoning = true;
        input = [ "text" ];
      }
      {
        id = "MiniMax-M3.1-Flash";
        name = "MiniMax-M3.1-Flash";
        contextWindow = 524288;
        maxTokens = 524288;
        reasoning = true;
        input = [ "text" ];
      }
      {
        id = "Kimi-K3.1-Pro";
        name = "Kimi-K3.1-Pro";
        contextWindow = 524288;
        maxTokens = 131072;
        reasoning = true;
        input = [ "text" ];
      }
      {
        id = "Qwen4-35B-A3B";
        name = "Qwen4-35B-A3B";
        contextWindow = 1048576;
        maxTokens = 262144;
        reasoning = true;
        input = [
          "text"
          "image"
        ];
      }
      {
        id = "MiMo-V2.6-Pro";
        name = "MiMo-V2.6-Pro";
        contextWindow = 524288;
        maxTokens = 262144;
        reasoning = true;
        input = [ "text" ];
      }
      {
        id = "GLM-5.3-Flash";
        name = "GLM-5.3-Flash";
        contextWindow = 1048576;
        maxTokens = 131072;
        reasoning = true;
        input = [ "text" ];
      }
      {
        id = "Qwen3.8-Flash-Next";
        name = "Qwen3.8-Flash-Next";
        contextWindow = 1048576;
        maxTokens = 524288;
        reasoning = true;
        input = [ "text" ];
      }
      {
        id = "MiMo-V2.6-Flash";
        name = "MiMo-V2.6-Flash";
        contextWindow = 1048576;
        maxTokens = 524288;
        reasoning = true;
        input = [ "text" ];
      }
      {
        id = "Qwen3.8-27B";
        name = "Qwen3.8-27B";
        contextWindow = 262144;
        maxTokens = 131072;
        reasoning = true;
        input = [ "text" ];
      }
    ];
  };
}