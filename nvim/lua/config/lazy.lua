local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    -- add LazyVim and import its plugins
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },

    -- import/override with your plugins
    -- lua/plugins/ 配下はカテゴリ別のサブフォルダに分けている。
    -- lazy.nvim はサブフォルダを自動では読まないので、
    -- フォルダを1つ増やすたびに、ここへ import を1行追加すること。
    -- ★この4行を消すと、自分の設定が丸ごと読み込まれなくなる。
    { import = "plugins.lsp" }, -- LSP / 言語サーバ
    { import = "plugins.editor" }, -- 補完・編集操作
    { import = "plugins.ui" }, -- 見た目・ステータスライン
    { import = "plugins.tools" }, -- ファイラー・その他ツール
  },
  defaults = {
    -- By default, only LazyVim plugins will be lazy-loaded. Your custom plugins will load during startup.
    -- If you know what you're doing, you can set this to `true` to have all your custom plugins lazy-loaded by default.
    lazy = false,
    -- It's recommended to leave version=false for now, since a lot the plugin that support versioning,
    -- have outdated releases, which may break your Neovim install.
    version = false, -- always use the latest git commit
    -- version = "*", -- try installing the latest stable version for plugins that support semver
  },
  install = { colorscheme = { "tokyonight", "habamax" } },
  -- 回線が遅いと、大きいプラグインのダウンロードが既定の 2 分で
  -- 打ち切られ、いつまでもインストールが終わらない。
  -- そのため打ち切りまでの時間を延ばし、同時に落とす数も絞る。
  git = { timeout = 600 }, -- 打ち切りまでの秒数（既定 120）
  concurrency = 4, -- 同時にダウンロードする数（既定は制限なし）
  checker = {
    enabled = true, -- check for plugin updates periodically
    notify = false, -- notify on update
  }, -- automatically check for plugin updates
  performance = {
    rtp = {
      -- disable some rtp plugins
      disabled_plugins = {
        "gzip",
        -- "matchit",
        -- "matchparen",
        -- "netrwPlugin",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})
