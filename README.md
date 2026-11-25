# gtm-tool-finder (Lua)

Search the [OneGTMLab](https://www.onegtmlab.dev) GTM tool directory from Lua or your terminal:

- API reviews for 66 sales and marketing tools: pricing, rate limits, keys and MCP support
- 99 head-to-head tool comparisons, such as Apollo vs Clay
- 110 plain-English definitions of GTM terms

```bash
luarocks install gtm-tool-finder
gtm-tool-finder apollo
gtm-tool-finder --kind comparison clay
```

```lua
local finder = require("gtm_tool_finder")
for _, r in ipairs(finder.search("enrichment", "Tool")) do print(r.name, r.url) end
```

Every result links to the full page on [onegtmlab.dev/tool-directory](https://www.onegtmlab.dev/tool-directory). The list ships inside the rock, so it works offline and sends no data anywhere.

Built by [OneGTMLab](https://www.onegtmlab.dev), a GTM engineering agency. MIT licensed.
