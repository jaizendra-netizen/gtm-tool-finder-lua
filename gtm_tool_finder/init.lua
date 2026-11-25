--- Search the OneGTMLab GTM tool directory (https://www.onegtmlab.dev/tool-directory):
-- API reviews of sales and marketing tools, head-to-head comparisons and GTM glossary terms.
-- The list ships inside the rock, so it works offline and sends no data anywhere.
local M = {}

M.VERSION = "1.0.0"
M.KINDS = { Tool = 1, Category = 2, Comparison = 3, Glossary = 4 }

local entries
--- Every entry as a list of tables with name, kind, url and description.
function M.load()
  if not entries then entries = require("gtm_tool_finder.data") end
  return entries
end

--- Entries whose name or description contains every word of the query.
-- @param query string of words (all must match, case-insensitive)
-- @param kind optional "Tool", "Category", "Comparison" or "Glossary"
-- @param limit optional maximum number of results (default 20)
function M.search(query, kind, limit)
  limit = limit or 20
  local words = {}
  for w in string.gmatch(string.lower(query or ""), "%S+") do words[#words + 1] = w end
  local hits = {}
  for i, e in ipairs(M.load()) do
    if not kind or string.lower(e.kind) == string.lower(kind) then
      local text = string.lower(e.name .. " " .. e.description)
      local ok = true
      for _, w in ipairs(words) do
        if not string.find(text, w, 1, true) then ok = false; break end
      end
      if ok then
        local first = (#words > 0 and string.sub(string.lower(e.name), 1, #words[1]) == words[1]) and 0 or 1
        hits[#hits + 1] = { first, M.KINDS[e.kind] or 9, i, e }
      end
    end
  end
  table.sort(hits, function(a, b)
    if a[1] ~= b[1] then return a[1] < b[1] end
    if a[2] ~= b[2] then return a[2] < b[2] end
    return a[3] < b[3]
  end)
  local out = {}
  for i = 1, math.min(limit, #hits) do out[i] = hits[i][4] end
  return out
end

return M
