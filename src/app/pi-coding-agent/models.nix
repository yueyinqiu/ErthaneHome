{ ... }:
{
  programs.pi-coding-agent.settings = {
    defaultProvider = "tongji";
    defaultModel = "Qwen4-35B-A3B";
    defaultThinkingLevel = "low";
  };

  programs.pi-coding-agent.models = {
    providers = {
      "tongji" = {
        baseUrl = "https://agi.tongji.edu.cn/v1";
        api = "openai-completions";
        compat = {
          supportsDeveloperRole = false;
        };
        models = [
          {
            id = "DeepSeek-V4.1-Flash";
            name = "DeepSeek-V4.1-Flash";
            contextWindow = 900000;
            maxTokens = 384000;
            reasoning = true;
            input = [
              "text"
              "image"
            ];
          }
          {
            id = "Qwen4-35B-A3B";
            name = "Qwen4-35B-A3B";
            contextWindow = 900000;
            maxTokens = 262144;
            reasoning = true;
            input = [
              "text"
              "image"
            ];
          }
        ];
      };
      "intern-ai" = {
        baseUrl = "https://discovery-api.intern-ai.org.cn/v1";
        api = "openai-completions";
        compat = {
          supportsDeveloperRole = false;
        };
        models = [
          {
            id = "deepseek-v4.1-flash-1017";
            name = "deepseek-v4.1-flash-1017";
            contextWindow = 900000;
            maxTokens = 384000;
            reasoning = true;
            input = [
              "text"
              "image"
            ];
          }
          {
            id = "Atria-Dawn";
            name = "Atria-Dawn";
            contextWindow = 450000;
            maxTokens = 65536;
            reasoning = true;
            input = [ "text" ];
          }
          {
            id = "glm-5.3-flash-3rd";
            name = "glm-5.3-flash-3rd";
            contextWindow = 900000;
            maxTokens = 131072;
            reasoning = true;
            input = [
              "text"
              "image"
            ];
          }
        ];
      };
      "test" = {
        baseUrl = "https://discovery-api.intern-ai.org.cn/v1";
        api = "openai-completions";
        models = [
          {
            id = "test-model";
            name = "test-model";
            contextWindow = 450000;
            maxTokens = 65536;
            reasoning = true;
            input = [ "text" ];
          }
        ];
      };
    };
  };
}
