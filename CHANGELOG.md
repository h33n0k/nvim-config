# Changelog

All notable changes to this project will be documented in this file. See [standard-version](https://github.com/conventional-changelog/standard-version) for commit guidelines.

## 3.0.0 (2026-12-20)


### ⚠ BREAKING CHANGES

* **plugins:** Replaced `packer.nvim` with `lazy.nvim`

### Features

* **plugins:** Migrate plugin manager from `packer.nvim` to `lazy.nvim`
* **hop:** Switch from archived `phaazon/hop.nvim` to `smoka7/hop.nvim`
* **neo-tree:** Upgrade `neo-tree.nvim` to `v3.x`

### Bug Fixes

* **theme:** Set `priority = 1000` on `catppuccin/nvim` to avoid circular require with `barbar.nvim`
* **barbecue:** Disable `barbecue.nvim` (incompatible with Neovim 0.13 `BufModifiedSet` removal)
* **lsp:** Add `nvim-navic` to `cmp-nvim-lsp` dependencies

## 2.0.0 (2024-12-11)


### ⚠ BREAKING CHANGES

* **config:** Config restructuration
* Project Restructuring
* Replaced rm by trash

### Features

* Added LSP for C Langage ([1c77523](https://github.com/h33n0k/nvim-config/commit/1c77523f2a071f63b364e68e29a0af37633fc79e))
* **autocmds:** Add autocmds ([145e0ad](https://github.com/h33n0k/nvim-config/commit/145e0ad02b5cacb5cd76e15a392d7ad99ae1c08f))
* **keymaps:** Keymaps refactoring ([112b1a8](https://github.com/h33n0k/nvim-config/commit/112b1a80f7837d217d3a15b6db45b93fc79ded31))
* **keymaps:** update keymaps ([16a0de5](https://github.com/h33n0k/nvim-config/commit/16a0de5577ea6866d52080e2322184b041d6665c))
* Replaced rm by trash ([35c0eae](https://github.com/h33n0k/nvim-config/commit/35c0eae764f216f81df81ac8bf874b8fe62c2ed4))
* UI layout ([6338748](https://github.com/h33n0k/nvim-config/commit/6338748b1cc8ca0df1289140669ba3a16d00bd31))
* **ui:** Floating windows border ([d69c143](https://github.com/h33n0k/nvim-config/commit/d69c1432788ea44d563a3c59f25fb6eebdb68590))


### Bug Fixes

* **lsp:** navic attach errors ([74990c3](https://github.com/h33n0k/nvim-config/commit/74990c3466f89be74d40f38a3813aade4efb9d55))
* Modules Resolutions ([da27260](https://github.com/h33n0k/nvim-config/commit/da272603c854deb826cc622b5934dff6a879787c))
* Project Restructuring ([6efdb3d](https://github.com/h33n0k/nvim-config/commit/6efdb3d1c7966566640e2ad6f7e3427539368f25))


* **config:** Config restructuration ([3ae9690](https://github.com/h33n0k/nvim-config/commit/3ae96909ca8ee54eb2b59c2fcd580b27bd0128ca))
