function parameters = buildOpenRouterParameters(messages, functions, nvp)
%buildOpenRouterParameters Build parameters struct for OpenRouter Chat API
%
%   PARAMETERS = buildOpenRouterParameters(MESSAGES, FUNCTIONS, NVP) builds a
%   struct in the format expected by the OpenRouter Chat Completions API,
%   combining MESSAGES, FUNCTIONS and parameters in NVP.
%
%   NVP is a struct with fields: ToolChoice, ModelName, Temperature, TopP,
%   NumCompletions, StopSequences, MaxNumTokens, PresencePenalty,
%   FrequencyPenalty, ResponseFormat, Seed, StreamFun.
%
%   See also: llms.internal.callOpenRouterChatAPI

%   Copyright 2025-2026 The MathWorks, Inc.

parameters = llms.internal.buildAzureParameters(messages, functions, nvp);

parameters.model = nvp.ModelName;

end
