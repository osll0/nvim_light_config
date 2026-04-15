-- -------------------------------------------------------------------------- --
--                                                                            --
--                                                        :::      ::::::::   --
--   init.lua                                           :+:      :+:    :+:   --
--                                                    +:+ +:+         +:+     --
--   By: seokson <seokson@student.42gyeongsan.kr>   +#+  +:+       +#+        --
--                                                +#+#+#+#+#+   +#+           --
--   Created: 2026/01/17 22:04:29 by seokson           #+#    #+#             --
--   Updated: 2026/04/15 17:32:24 by seokson          ###   ########.fr       --
--                                                                            --
-- -------------------------------------------------------------------------- --

-- ~/.config/nvim/init.lua 0) 리더/기본 옵션 가장 먼저
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- 1) 내 옵션/키맵/오토커맨드 읽기 (플러그인보다 먼저)
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- 2) lazy.nvim 부트스트랩
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
end
vim.opt.rtp:prepend(lazypath)

-- 3) 플러그인 로드 (plugins 폴더 전체 import)
require("lazy").setup({
  spec = { { import = "plugins" } },
  change_detection = { notify = false },
  ui = { border = "rounded" },
})

-- 4) 테마 로드 (첫 부팅 보호용 pcall)
pcall(vim.cmd, "colorscheme tokyonight")


-- 5) lsp.log 자동 정리
local log_path = vim.fn.stdpath("state") .. "/lsp.log"
local max_size = 10 * 1024 * 1024

local f = io.open(log_path, "r")
if f then
  local size = f:seek("end")
  f:close()
  if size > max_size then
    os.execute("tail -c 1M " .. log_path .. " > " .. log_path .. ".tmp && mv " .. log_path .. ".tmp " .. log_path)
  end
end

vim.lsp.set_log_level("error")
