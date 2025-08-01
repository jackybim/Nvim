-- lua/lualine.lua



-- Bảng lưu lại 4 phím cuối khi được ấn
local last_keys = {}

-- Sử dụng vim.on_key nếu có (yêu cầu Neovim ≥ 0.9)
if vim.on_key then
  vim.on_key(function(key)
    table.insert(last_keys, key)
    if #last_keys > 4 then
      table.remove(last_keys, 1)
    end
    -- Làm mới status bar mỗi khi có phím được nhấn
    vim.cmd("redrawstatus")
  end)
end

-- Hàm trả về thời gian hiện tại (định dạng HH:MM:SS)
local function current_time()
  return os.date("%H:%M:%S")
end

-- Hàm hiển thị thông tin vị trí con trỏ: dòng, cột và chiều dài dòng hiện tại
local function cursor_info()
  local line = vim.fn.line(".")
  local col  = vim.fn.col(".")
  local line_text = vim.fn.getline(".")
  return "Ln " .. line .. ", Col " .. col .. "/" .. #line_text
end

-- Component status bar hiển thị 4 phím cuối được ấn
local function last_mapping_component()
  if #last_keys == 0 then
    return ""
  end
  return table.concat(last_keys, " ")
end

-- Cấu hình lualine
require('lualine').setup{
  options = {
    theme = "auto",
    globalstatus = true,  -- Sử dụng status bar chung cho tất cả cửa sổ
    component_separators = "│",
    section_separators = { left = "", right = "" },
  },
  sections = {
    lualine_a = { 'mode' },
    lualine_b = { 'branch' },
    lualine_c = {
      { 'filename', path = 1, shorting_target = 40 }
    },
    lualine_x = {
      { last_mapping_component, color = { fg = "#aaaaaa" } },  -- Hiển thị 4 phím cuối với màu chữ mờ, không có nền
      'filetype',
    },
    lualine_y = { cursor_info },
    lualine_z = { current_time },
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_c = { 'filename' },
    lualine_x = { 'location' },
    lualine_y = {},
    lualine_z = {},
  },
  extensions = {}
}
