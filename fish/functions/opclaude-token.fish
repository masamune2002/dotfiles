function opclaude-token
    jq -r '
      .. | objects
      | select((.id? // .provider? // .name?) == "anthropic")
      | (.apiKey? // .key? // .token? // .access_token? // empty)
    ' ~/.local/share/opencode/auth.json
end

