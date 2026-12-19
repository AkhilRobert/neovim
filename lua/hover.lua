-- Use Neovim's built-in LSP hover, focus controls and syntax highlighting.
local api, ts = vim.api, vim.treesitter
local namespace = api.nvim_create_namespace("helix-hover")
local rule = "───"

-- Reflow only ordinary paragraphs. Keep lists, code, tables and explicit breaks intact.
local function format_markdown(contents)
    local source = table.concat(contents, "\n")
    local root = ts.get_string_parser(source, "markdown"):parse()[1]:root()
    local blocks = ts.query.parse("markdown", "(section (paragraph (inline) @text)) (thematic_break) @rule")
    local joins, rules = {}, {}
    for _, node in blocks:iter_captures(root, source) do
        local first, _, last = node:range()
        if node:type() == "thematic_break" then
            rules[first + 1] = true
        else
            for i = first + 1, last do
                if not contents[i]:match("  $") and not contents[i]:match("\\$") then
                    joins[i + 1] = true
                end
            end
        end
    end
    local lines = {}
    for i, line in ipairs(contents) do
        if rules[i] then
            vim.list_extend(lines, { "", rule, "" })
        elseif joins[i] then
            lines[#lines] = lines[#lines] .. " " .. line:gsub("^%s+", "")
        else
            lines[#lines + 1] = line
        end
    end
    return lines
end

-- Concealed URL bytes still affect Neovim's line wrapping. Store the destination
-- on the label instead, so both terminal hyperlinks and gx keep working.
local function style_markdown(buf, win)
    local parser = ts.get_parser(buf, "markdown")
    parser:parse(true)
    local links = {}
    local query = ts.query.parse("markdown_inline", [[
        (inline_link (link_text) @label (link_destination) @url) @link
    ]])
    parser:for_each_tree(function(tree, lang)
        if lang:lang() ~= "markdown_inline" then return end
        for _, match in query:iter_matches(tree:root(), buf) do
            local label, url, link = match[1][1], match[2][1], match[3][1]
            local row, start, last, stop = link:range()
            if row == last then
                table.insert(links, { row = row, start = start, stop = stop,
                    label = ts.get_node_text(label, buf), url = ts.get_node_text(url, buf) })
            end
        end
    end)
    -- Edit from right to left so byte offsets stay valid.
    table.sort(links, function(a, b) return a.start > b.start end)
    if #links > 0 then vim.bo[buf].modifiable = true end
    for _, link in ipairs(links) do
        api.nvim_buf_set_text(buf, link.row, link.start, link.row, link.stop, { link.label })
        api.nvim_buf_set_extmark(buf, namespace, link.row, link.start, {
            end_col = link.start + #link.label, url = link.url, hl_group = "@markup.link.label",
        })
    end
    vim.bo[buf].modifiable = false

    local root = parser:parse()[1]:root()
    local headings = ts.query.parse("markdown", "(atx_heading heading_content: (inline) @title)")
    for _, title in headings:iter_captures(root, buf) do
        local row, col = title:start()
        api.nvim_buf_set_extmark(buf, namespace, row, 0, { end_col = col, conceal = "" })
    end
    for i, line in ipairs(api.nvim_buf_get_lines(buf, 0, -1, false)) do
        if line == rule then
            api.nvim_buf_set_extmark(buf, namespace, i - 1, 0, {
                end_col = #line, hl_group = "Keyword",
            })
        end
    end
    local height = api.nvim_win_get_height(win)
    local used = api.nvim_win_text_height(win, { max_height = height }).all
    if used < height then api.nvim_win_set_height(win, math.max(1, used)) end
end

local open_preview = vim.lsp.util.open_floating_preview
vim.lsp.util.open_floating_preview = function(contents, syntax, opts)
    if not opts or opts.focus_id ~= "textDocument/hover" then
        return open_preview(contents, syntax, opts)
    end

    opts = vim.tbl_extend("force", {
        max_width = math.min(100, math.max(1, vim.o.columns - 4)),
        max_height = math.max(1, math.min(30, math.floor(vim.o.lines * 0.65))),
        border = "solid",
    }, opts)
    if syntax == "markdown" then contents = format_markdown(contents) end

    local buf, win = open_preview(contents, syntax, opts)
    if win and api.nvim_win_is_valid(win) and not vim.b[buf].helix_hover then
        vim.wo[win].winhighlight = "FloatBorder:NormalFloat"
        vim.wo[win].winblend = 0
        vim.wo[win].concealcursor = "nc"
        if vim.bo[buf].filetype == "markdown" then style_markdown(buf, win) end
        vim.b[buf].helix_hover = true
    end
    return buf, win
end
