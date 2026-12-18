# Pure-Janet JetBrains-style language intelligence for lua.

(def- lua-keywords ["and" "break" "do" "else" "elseif" "end" "false" "for" "function" "goto" "if" "in" "local" "nil" "not" "or" "repeat" "return" "then" "true" "until" "while"])
(def- lua-stdlib ["print" "pairs" "ipairs" "next" "type" "tostring" "tonumber" "pcall" "xpcall" "error" "assert" "require" "table.insert" "table.concat" "string.format"])
(def- lua-symbol-rules [["function " "function"] ["local function " "function"]])
(def- lua-import-prefixes ["require(" "require "])

(lang-intel/define "lua"
  {:keywords lua-keywords
    :completions (janet-intel/context-completions "lua" lua-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "lua" buf path text lua-symbol-rules lua-import-prefixes))
    :hover (janet-intel/hover-with-ast "lua")
    :inspections [(janet-intel/todo-inspection "lua")
                  (janet-intel/trailing-ws-inspection "lua")]
    :intentions [(janet-intel/flip-eq-intention "lua")
                 (janet-intel/doc-comment-intention "lua" "--")]})
