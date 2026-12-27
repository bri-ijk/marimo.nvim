local parser = require("marimo.parser")
local notebook_path = vim.fn.getcwd() .. "/tests/test.py"
local bufnr = vim.fn.bufadd(notebook_path)

vim.fn.bufload(bufnr)

local ranges = parser.get_cell_ranges(bufnr)
local expected_kinds = {
	"setup",
	"cell",
	"cell",
	"cell",
	"function",
	"class_definition",
}
local kinds = parser.get_cell_kinds(bufnr)

assert(#ranges == #expected_kinds, "expected setup, three code cells, function, and class cells")
assert(vim.deep_equal(kinds, expected_kinds), "unexpected parsed cell kinds")
assert(parser.has_setup_cell(bufnr), "setup cell was not detected")
assert(parser.cell_index_at_line(bufnr, 1) == nil, "line before first cell should have no index")

for index, range in ipairs(ranges) do
	assert(
		parser.cell_index_at_line(bufnr, range.start) == index - 1,
		"cell start should map to its 0-based index"
	)
end

local setup_code = parser.cell_code_at_index(bufnr, 0)
assert(setup_code and setup_code:find("import marimo as mo", 1, true), "setup imports were not extracted")

local first_cell = parser.cell_code_at_index(bufnr, 1)
assert(first_cell and first_cell:find("doubled = base * 2", 1, true), "first cell body was not extracted")
assert(not first_cell:find("return base", 1, true), "generated return block should be stripped")

local markdown_cell = parser.cell_code_at_index(bufnr, 3)
assert(markdown_cell and markdown_cell:find("mo.md(", 1, true), "Markdown cell body was not extracted")

-- Editing the buffer must invalidate the parser's changedtick cache.
local original_line_count = vim.api.nvim_buf_line_count(bufnr)
vim.api.nvim_buf_set_lines(bufnr, -1, -1, false, { "", "@app.cell", "def _():", "    pass" })
assert(#parser.get_cell_ranges(bufnr) == #ranges + 1, "parser cache did not refresh after buffer edit")
assert(vim.api.nvim_buf_line_count(bufnr) > original_line_count, "test buffer edit did not apply")

print("parser tests passed")
