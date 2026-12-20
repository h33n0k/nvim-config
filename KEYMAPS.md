_**Find your way around my Neovim configuration!**_

A keyboard reference for the mappings defined in this setup, with plugin controls close at hand. Shortcuts are grouped by workflow, with their modes and configuration files linked below.

![Neovim](https://img.shields.io/badge/-neovim-none?style=for-the-badge&logo=neovim&logoColor=%23FFFFFF&labelColor=%23363A4F&color=%23a6da95)
![Leader](https://img.shields.io/badge/leader-space-a6da95?style=for-the-badge&labelColor=%23363A4F)

[Back to the README](README.md)

### Reading the maps

| Notation                          | Meaning                                          |
| --------------------------------- | ------------------------------------------------ |
| `<Leader>`                        | **Space**, configured in [init.lua](init.lua)    |
| `<C-…>`                           | Ctrl + key                                       |
| `<A-…>` / `<M-…>`                 | Alt / Meta + key                                 |
| `<S-…>`                           | Shift + key                                      |
| `<AS-…>`                          | Alt + Shift + key, as written in this config     |
| `<CR>` / `<Esc>` / `<BS>`         | Enter / Escape / Backspace                       |
| `N` / `I` / `T`                   | Normal / Insert / Terminal mode                  |
| `V` / `S` / `O`                   | Visual / Select / Operator-pending mode          |
| `{char}` / `{motion}` / `{group}` | A character, motion or bookmark group you supply |

Sequences are typed in order: `<Leader>lgr` means **Space → l → g → r**. Uppercase letters matter. `V` includes characterwise, linewise and blockwise Visual mode; `S` is Neovim's separate Select mode.

### Jump to

- [Files and buffers](#files-and-buffers)
- [Editing and clipboard](#editing-and-clipboard)
- [Movement and jumping](#movement-and-jumping)
- [Windows and splits](#windows-and-splits)
- [Finding and replacing](#finding-and-replacing)
- [File explorer](#file-explorer)
- [Terminals and tools](#terminals-and-tools)
- [LSP and diagnostics](#lsp-and-diagnostics)
- [Completion and pairs](#completion-and-pairs)
- [Git](#git)
- [Treesitter text objects](#treesitter-text-objects)
- [Marks and bookmarks](#marks-and-bookmarks)
- [Dashboard and help](#dashboard-and-help)
- [Plugin references](#plugin-references)

---

# Files and buffers

> Keep files saved, buffers organized and the workspace tidy.

Source: [core/keymaps.lua](lua/core/keymaps.lua).

| Key         | Mode | Action                                              |
| ----------- | ---- | --------------------------------------------------- |
| `<Leader>w` | N    | Save the current buffer                             |
| `<Leader>q` | N    | Close the current window with `:q`                  |
| `<Leader>Q` | N    | Quit all windows with `:qall`                       |
| `<Leader>x` | N    | Save all buffers and quit with `:wqa`               |
| `<Leader>R` | N    | Reload the current file, discarding unsaved changes |
| `<A-,>`     | N    | Previous buffer                                     |
| `<A-;>`     | N    | Next buffer                                         |
| `<A-c>`     | N    | Close the current buffer                            |
| `<AS-c>`    | N    | Close all buffers except the current one            |
| `<AS-,>`    | N    | Move the current buffer left                        |
| `<AS-;>;`   | N    | Move the current buffer right                       |

The buffer-navigation mappings use **Barbar** and are registered on `VimEnter`. The right-move binding includes a second, plain `;` after Alt + Shift + `;`.

# Editing and clipboard

Source: [core/keymaps.lua](lua/core/keymaps.lua).

| Key         | Mode          | Action                                                               |
| ----------- | ------------- | -------------------------------------------------------------------- |
| `<Leader>y` | N / V / S / O | Yank to the system clipboard (`"+y`); supply a motion when needed    |
| `Y`         | N             | Yank from the cursor to the end of the line                          |
| `p`         | N / V / S     | Paste after the cursor, then reindent                                |
| `P`         | N / V / S     | Paste before the cursor, then reindent                               |
| `<Leader>p` | N / V / S     | Paste from the system clipboard after the cursor, then reindent      |
| `<Leader>P` | N / V / S     | Paste from the system clipboard before the cursor, then reindent     |
| `<A-p>`     | V             | Replace the selection without yanking the replaced text              |
| `<A-d>`     | V / S         | Delete the selection without changing the yank registers             |
| `<A-v>`     | N             | Select the line's contents, excluding surrounding whitespace         |
| `$`         | V / S         | Extend to the last non-blank character without selecting the newline |
| `<Leader>j` | N             | Move the current line down; accepts a count                          |
| `<Leader>k` | N             | Move the current line up; accepts a count                            |

The paste mappings accept counts and leave the pasted text available to reselect with `gv`.

**Context matters:** `<A-d>` is also initially defined as a Normal-mode delete operator, but the Toggleterm mapping replaces it with **lazydocker**. `<A-p>` opens the coding assistant in Normal/Terminal mode and preserves the clipboard when pasting in Visual mode.

# Movement and jumping

Source: [core/keymaps.lua](lua/core/keymaps.lua), with Hop configured in [init.lua](init.lua).

| Key         | Mode          | Action                                                                         |
| ----------- | ------------- | ------------------------------------------------------------------------------ |
| `<C-e>`     | N / V / S / O | Scroll down 10 lines                                                           |
| `<C-y>`     | N / V / S / O | Scroll up 10 lines                                                             |
| `<A-h>`     | N / V / S / O | Move 5 characters left                                                         |
| `<A-l>`     | N / V / S / O | Move 5 characters right                                                        |
| `<A-j>`     | N / V / S / O | Move 5 lines down                                                              |
| `<A-k>`     | N / V / S / O | Move 5 lines up                                                                |
| `<A-Space>` | N             | Clear search highlighting                                                      |
| `S`         | N             | Hop to a one-character search target                                           |
| `s`         | N             | Hop to a two-character search target                                           |
| `<Leader>f` | N / V / S / O | Configured to Hop to a character after the cursor on this line; see note below |
| `<Leader>F` | N / V / S / O | Hop to a character before the cursor on this line                              |
| `<Leader>t` | N / V / S / O | Hop to just before a character after the cursor on this line                   |
| `<Leader>T` | N / V / S / O | Hop to just after a character before the cursor on this line                   |

Hop uses labels drawn from `hjkl`, displayed in uppercase.

The current `<Leader>f` callback declares its own `hint` argument, shadowing the imported module. Neovim does not supply that argument, so this binding currently errors instead of jumping.

### Repeatable motions

| Key                   | Mode      | Action                                                 |
| --------------------- | --------- | ------------------------------------------------------ |
| `f{char}` / `F{char}` | N / V / O | Find the next / previous character on the line         |
| `t{char}` / `T{char}` | N / V / O | Move just before / after the next / previous character |
| `;`                   | N / V / O | Repeat the last supported motion **forward**           |
| `,`                   | N / V / O | Repeat the last supported motion **backward**          |
| `]g` / `[g`           | N / V / O | Next / previous Git hunk                               |
| `]d` / `[d`           | N / V / O | Next / previous diagnostic                             |
| `]q` / `[q`           | N / V / O | Next / previous quickfix entry; accepts a count        |

Treesitter jumps, Git hunks, diagnostics, quickfix navigation and the remapped `f` / `F` / `t` / `T` motions share this repeat system. `;` always goes forward and `,` always goes backward, even after a backward jump.

# Windows and splits

Source: [core/keymaps.lua](lua/core/keymaps.lua).

| Key         | Mode          | Action                              |
| ----------- | ------------- | ----------------------------------- |
| `<C-h>`     | N / V / S / T | Focus the left window               |
| `<C-j>`     | N / V / S / T | Focus the window below              |
| `<C-k>`     | N / V / S / T | Focus the window above              |
| `<C-l>`     | N / V / S / T | Focus the right window              |
| `<C-A-h>`   | N / V / S / T | Decrease window width by 15 columns |
| `<C-A-l>`   | N / V / S / T | Increase window width by 15 columns |
| `<C-A-j>`   | N / V / S / T | Decrease window height by 5 lines   |
| `<C-A-k>`   | N / V / S / T | Increase window height by 5 lines   |
| `<Leader>v` | N             | Open a vertical split               |
| `<Leader>s` | N             | Open a horizontal split             |

# Finding and replacing

> Find a file, search the project or update matching text with Spectre.

Sources: [core/keymaps.lua](lua/core/keymaps.lua) and [configs/telescope.lua](lua/core/configs/telescope.lua).

### File and text search

| Key          | Mode | Action                                           |
| ------------ | ---- | ------------------------------------------------ |
| `<C-p>`      | N    | Find files with Telescope                        |
| `<Leader>fh` | N    | Search project text with Telescope live grep     |
| `<Leader>r`  | N    | Browse recently opened files                     |
| `<Leader>ff` | N    | Start `:find `; enter a filename and press Enter |

<details>
<summary><strong>Inside Telescope — default picker controls</strong></summary>

These are buffer-local plugin defaults. In Insert mode, `<Esc>` returns to Normal mode; press it again to close.

| Key                             | Mode  | Action                                                  |
| ------------------------------- | ----- | ------------------------------------------------------- |
| `<C-n>` / `<C-p>`               | I     | Next / previous result                                  |
| `<Down>` / `<Up>`               | I / N | Next / previous result                                  |
| `j` / `k`                       | N     | Next / previous result                                  |
| `H` / `M` / `L`                 | N     | Select the top / middle / bottom result                 |
| `gg` / `G`                      | N     | Select the first / last result                          |
| `<CR>`                          | I / N | Open the selected result                                |
| `<C-x>`                         | I / N | Open in a horizontal split                              |
| `<C-v>`                         | I / N | Open in a vertical split                                |
| `<C-t>`                         | I / N | Open in a new tab                                       |
| `<C-c>`                         | I     | Close the picker                                        |
| `<Esc>`                         | N     | Close the picker                                        |
| `<Tab>` / `<S-Tab>`             | I / N | Toggle selection and move to the next / previous result |
| `<C-u>` / `<C-d>`               | I / N | Scroll the preview up / down                            |
| `<C-f>` / `<C-k>`               | I / N | Scroll the preview left / right                         |
| `<PageUp>` / `<PageDown>`       | I / N | Scroll the results up / down                            |
| `<M-f>` / `<M-k>`               | I / N | Scroll the results left / right                         |
| `<C-q>`                         | I / N | Send all results to the quickfix list and open it       |
| `<M-q>`                         | I / N | Send selected results to the quickfix list and open it  |
| `<C-l>`                         | I     | Complete the current tag                                |
| `<C-w>`                         | I     | Delete the previous word in the prompt                  |
| `<C-r><C-w>`                    | I     | Insert the original buffer's word under the cursor      |
| `<C-r><C-a>`                    | I     | Insert the original buffer's WORD under the cursor      |
| `<C-r><C-f>`                    | I     | Insert the original buffer's filename under the cursor  |
| `<C-r><C-l>`                    | I     | Insert the original buffer's current line               |
| `<C-/>` / `<C-_>`               | I     | Show available picker mappings                          |
| `?`                             | N     | Show available picker mappings                          |
| `<C-j>`                         | I     | Disabled in the prompt                                  |
| `<LeftMouse>` / `<2-LeftMouse>` | I / N | Select / open the clicked result                        |

</details>

### Search and replace

| Key          | Mode | Action                                                |
| ------------ | ---- | ----------------------------------------------------- |
| `<Leader>!o` | N    | Toggle Spectre                                        |
| `<Leader>!p` | N    | Search the current file for the word under the cursor |
| `<Leader>!v` | N    | Open Spectre through its visual-selection helper      |
| `<Leader>!w` | N    | Search the project for the word under the cursor      |

`<Leader>!v` calls `spectre.open_visual()` but is registered in **Normal mode** in this configuration.

<details>
<summary><strong>Inside Spectre — default panel controls</strong></summary>

These Normal-mode mappings apply inside the Spectre buffer.

| Key                 | Action                                      |
| ------------------- | ------------------------------------------- |
| `<Tab>` / `<S-Tab>` | Next / previous query field                 |
| `dd`                | Include or exclude the current result       |
| `<CR>`              | Open the result's file                      |
| `<Leader>q`         | Send results to the quickfix list           |
| `<Leader>c`         | Enter a replacement command                 |
| `<Leader>o`         | Show options                                |
| `<Leader>rc`        | Replace the current item                    |
| `<Leader>R`         | Run all enabled replacements                |
| `<Leader>v`         | Change the result view                      |
| `trs` / `tro`       | Choose the `sed` / `oxi` replacement engine |
| `tu`                | Toggle live updates when files are written  |
| `ti`                | Toggle case-insensitive search              |
| `th`                | Toggle searching hidden files               |
| `<Leader>l`         | Resume the last search                      |
| `<Leader>rp`        | Pick a replacement template                 |
| `<Leader>rd`        | Delete matching lines                       |

</details>

# File explorer

Sources: [core/keymaps.lua](lua/core/keymaps.lua) and [configs/neo-tree.lua](lua/core/configs/neo-tree.lua).

| Key     | Mode / context     | Action                                                        |
| ------- | ------------------ | ------------------------------------------------------------- |
| `<A-n>` | N / V / T          | Toggle or focus the Neo-tree sidebar                          |
| `<A-f>` | N / V / T          | Toggle the floating file tree                                 |
| `P`     | N, inside Neo-tree | Toggle a floating preview; image.nvim previews are disabled   |
| `d`     | N, filesystem tree | Confirm and move the selected item to the trash using `trash` |

<details>
<summary><strong>Inside Neo-tree — default tree controls</strong></summary>

These controls come from the configured **v2.x** branch. Press `?` inside the tree to see the mappings for the active source.

#### Common controls

| Key                      | Action                                                           |
| ------------------------ | ---------------------------------------------------------------- |
| `<Space>`                | Expand or collapse the current node                              |
| `<CR>` / `<2-LeftMouse>` | Open the selected item                                           |
| `<Esc>`                  | Revert the preview                                               |
| `l`                      | Focus the preview                                                |
| `S` / `s`                | Open in a horizontal / vertical split                            |
| `t`                      | Open in a new tab                                                |
| `w`                      | Open using a window picker, if `nvim-window-picker` is available |
| `C`                      | Close the current node                                           |
| `z`                      | Collapse all nodes                                               |
| `R`                      | Refresh the tree                                                 |
| `a`                      | Add a file or directory                                          |
| `A`                      | Add a directory; the Git-status source overrides this            |
| `r`                      | Rename the selected item                                         |
| `y` / `x`                | Copy / cut an item to Neo-tree's clipboard                       |
| `p`                      | Paste from Neo-tree's clipboard                                  |
| `c` / `m`                | Copy / move an item to a prompted destination                    |
| `e`                      | Toggle automatic window-width expansion                          |
| `q`                      | Close the tree                                                   |
| `?`                      | Show source-specific help                                        |
| `<` / `>`                | Previous / next source                                           |

#### Filesystem source

| Key                | Action                                    |
| ------------------ | ----------------------------------------- |
| `<BS>`             | Go to the parent directory                |
| `.`                | Make the selected directory the root      |
| `H`                | Toggle filtered items                     |
| `/`                | Fuzzy-find files                          |
| `D`                | Fuzzy-find directories                    |
| `#`                | Fuzzy-sort the tree                       |
| `f`                | Enter a filter and apply it on submission |
| `<C-x>`            | Clear the filter                          |
| `[g` / `]g`        | Previous / next Git-modified file         |
| `<Down>` / `<C-n>` | Next result in the fuzzy-finder popup     |
| `<Up>` / `<C-p>`   | Previous result in the fuzzy-finder popup |

#### Other sources

| Key          | Source     | Action                     |
| ------------ | ---------- | -------------------------- |
| `<BS>` / `.` | Buffers    | Go up / set the root       |
| `bd`         | Buffers    | Delete the selected buffer |
| `A`          | Git status | Stage all files            |
| `ga`         | Git status | Stage the selected file    |
| `gu`         | Git status | Unstage the selected file  |
| `gr`         | Git status | Revert the selected file   |
| `gc`         | Git status | Commit                     |
| `gp`         | Git status | Push                       |
| `gg`         | Git status | Commit and push            |

</details>

# Terminals and tools

Sources: [core/keymaps.lua](lua/core/keymaps.lua) and [configs/toggleterm.lua](lua/core/configs/toggleterm.lua).

| Key       | Mode  | Action                                                                  |
| --------- | ----- | ----------------------------------------------------------------------- |
| `<A-Esc>` | T     | Leave Terminal-input mode and return to Normal mode                     |
| `<A-g>`   | N / T | Toggle lazygit in a floating terminal                                   |
| `<A-d>`   | N / T | Toggle lazydocker in a floating terminal                                |
| `<A-y>`   | N / T | Toggle yazi in a floating terminal                                      |
| `<A-s>`   | N / T | Toggle the music client (`spotatui`)                                    |
| `<A-:>`   | N / T | Toggle a floating `zsh` shell                                           |
| `<A-p>`   | N / T | Toggle `opencode` in a vertical terminal, using 40% of the editor width |

The `<A-p>` helper is named `term_cursor()` in the code, but launches **opencode**. The window-navigation and resize mappings also work in Terminal mode.

# LSP and diagnostics

Source: [core/keymaps.lua](lua/core/keymaps.lua). These actions use the language server attached to the current buffer.

| Key           | Mode      | Action                                        |
| ------------- | --------- | --------------------------------------------- |
| `<Leader>lgr` | N         | Browse references with Telescope              |
| `<Leader>lr`  | N         | Rename the symbol                             |
| `<Leader>lca` | N         | Show code actions                             |
| `<Leader>lD`  | N         | Go to the definition                          |
| `<Leader>li`  | N         | Go to the implementation                      |
| `<Leader>ll`  | N         | Show hover documentation                      |
| `<Leader>ld`  | N         | Show diagnostics in a rounded floating window |
| `]d` / `[d`   | N / V / O | Next / previous diagnostic                    |

The entire LSP group uses the `<Leader>l` prefix, including the references binding `<Leader>lgr`.

# Completion and pairs

### Completion menu

Source: [configs/mason/cmp.lua](lua/core/configs/mason/cmp.lua). The setup uses `cmp.mapping.preset.insert` with custom confirmation keys.

| Key               | Mode | Action                                                                         |
| ----------------- | ---- | ------------------------------------------------------------------------------ |
| `<CR>`            | I    | Confirm the selected completion, or the first item if none is selected         |
| `<Tab>`           | I    | Confirm completion with the same behavior as Enter                             |
| `<C-e>`           | I    | Abort completion                                                               |
| `<Down>` / `<Up>` | I    | Select the next / previous completion item                                     |
| `<C-n>` / `<C-p>` | I    | Next / previous item with insertion, or start completion if the menu is closed |
| `<C-y>`           | I    | Confirm an explicitly selected completion                                      |

When completion cannot handle a key, it falls back to its normal behavior.

### Fast wrapping

Source: [configs/autopairs.lua](lua/core/configs/autopairs.lua).

| Key                   | Context                      | Action                                                       |
| --------------------- | ---------------------------- | ------------------------------------------------------------ |
| `<M-e>`               | I                            | Start fast wrap after an opening pair                        |
| `h` / `j` / `k` / `l` | Fast-wrap target selection   | Choose a highlighted target                                  |
| `$`                   | Fast-wrap target selection   | Wrap to the end of the line                                  |
| `h` / `l`             | Fast-wrap position selection | Place the closing pair before / after the target             |
| `H` / `L`             | Fast-wrap position selection | Place it before / after the target and move the cursor there |
| `<Esc>`               | Fast-wrap selection          | Cancel target selection                                      |

Configured opening characters: `{`, `[`, `(`, `"` and `'`. Fast wrap uses manual positioning, with the cursor placed before the closing pair when moving to the target.

# Git

Source: [core/keymaps.lua](lua/core/keymaps.lua). Hunk actions use **Gitsigns**; file staging and diff splits use **Fugitive**.

| Key           | Mode      | Action                                           |
| ------------- | --------- | ------------------------------------------------ |
| `<Leader>gw`  | N         | Write and stage the current file with `:Gwrite`  |
| `<Leader>gh`  | N         | Preview the current hunk                         |
| `<Leader>gi`  | N         | Preview the current hunk inline                  |
| `<Leader>gb`  | N         | Show full blame information for the current line |
| `<Leader>gs`  | N         | Stage the current hunk                           |
| `<Leader>gr`  | N         | Reset the current hunk                           |
| `<Leader>gs`  | V / S     | Stage the selected line range                    |
| `<Leader>gr`  | V / S     | Reset the selected line range                    |
| `<Leader>gdv` | N         | Open a vertical Git diff split                   |
| `<Leader>gds` | N         | Open a horizontal Git diff split                 |
| `]g` / `[g`   | N / V / O | Next / previous hunk                             |
| `<A-g>`       | N / T     | Toggle lazygit                                   |

`<Leader>gs` and `<Leader>gr` each appear twice for Normal mode in the source; both definitions perform the same action.

# Treesitter text objects

> Select, rearrange and navigate code by its structure.

Sources: [core/keymaps.lua](lua/core/keymaps.lua) and [configs/treesitter.lua](lua/core/configs/treesitter.lua). Available objects depend on the language's parser and text-object queries.

### Selections

All of these work in **V / O** modes. Use them after an operator, such as `d`, `c` or `y`, or from Visual mode.

| Object                       | Around | Inside |
| ---------------------------- | ------ | ------ |
| Assignment                   | `a=`   | `i=`   |
| Object property              | `ao`   | `io`   |
| Parameter / argument         | `aa`   | `ia`   |
| Conditional                  | `ai`   | `ii`   |
| Loop                         | `al`   | `il`   |
| Function call                | `af`   | `if`   |
| Function / method definition | `am`   | `im`   |
| Class                        | `ac`   | `ic`   |
| Comment                      | `ah`   | `ih`   |

| Key         | Mode  | Action                                             |
| ----------- | ----- | -------------------------------------------------- |
| `l=` / `r=` | V / O | Select the left / right side of an assignment      |
| `lo` / `ro` | V / O | Select the left / right side of an object property |

Examples: `cia` changes an argument, `vam` selects a function definition and `yih` yanks the inside of a comment. Lookahead is enabled, so objects ahead of the cursor can be selected.

### Swapping

| Object               | Swap with next | Swap with previous | Mode |
| -------------------- | -------------- | ------------------ | ---- |
| Parameter / argument | `<Leader>na`   | `<Leader>pa`       | N    |
| Object property      | `<Leader>n:`   | `<Leader>p:`       | N    |
| Function / method    | `<Leader>nm`   | `<Leader>pm`       | N    |

### Structural jumps

All of these work in **N / V / O** modes and are repeatable with `;` and `,`.

| Object                       | Next start | Previous start | Next end | Previous end |
| ---------------------------- | ---------- | -------------- | -------- | ------------ |
| Function call                | `]f`       | `[f`           | `]F`     | `[F`         |
| Function / method definition | `]m`       | `[m`           | `]M`     | `[M`         |
| Class                        | `]c`       | `[c`           | `]C`     | `[C`         |
| Conditional                  | `]i`       | `[i`           | `]I`     | `[I`         |
| Loop                         | `]l`       | `[l`           | `]L`     | `[L`         |
| Comment                      | `]h`       | `[h`           | `]H`     | `[H`         |
| Fold                         | `]z`       | —              | —        | —            |

# Marks and bookmarks

Source: [configs/marks.lua](lua/core/configs/marks.lua). Mark navigation is cyclic.

| Key                       | Mode | Action                                                     |
| ------------------------- | ---- | ---------------------------------------------------------- |
| `<Tab>`                   | N    | Jump to the next mark                                      |
| `<S-Tab>`                 | N    | Jump to the previous mark                                  |
| `<Leader>mp`              | N    | Preview a mark; enter its name, or Enter for the next mark |
| `<Leader><Leader>m`       | N    | Set the next available lowercase mark                      |
| `<Leader>md{char}`        | N    | Delete the specified letter mark                           |
| `<Leader>ml`              | N    | Delete all marks on the current line                       |
| `<Leader>mL`              | N    | Delete all marks in the current buffer                     |
| `<Leader>{group}`         | N    | Jump to the next bookmark in group **0–8**                 |
| `<Leader><Leader>{group}` | N    | Set a bookmark in group **0–8**                            |
| `<Leader>md{group}`       | N    | Delete all bookmarks in group **0–8**                      |

The loop generates groups **0 through 8** (`i - 1` for `i = 1..9`). For example, `<Leader>0`, `<Leader><Leader>0` and `<Leader>md0` navigate, set and clear group 0.

<details>
<summary><strong>Marks defaults retained by this setup</strong></summary>

| Key         | Mode | Action                                                 |
| ----------- | ---- | ------------------------------------------------------ |
| `m{char}`   | N    | Set a letter mark                                      |
| `m;`        | N    | Toggle the next available mark on this line            |
| `m}` / `m{` | N    | Next / previous bookmark in the group under the cursor |
| `dm=`       | N    | Delete the bookmark under the cursor                   |
| `m9`        | N    | Set a bookmark in group 9                              |
| `dm9`       | N    | Delete all bookmarks in group 9                        |

</details>

# Dashboard and help

Sources: [configs/alpha.lua](lua/core/configs/alpha.lua) and [core/autocmds.lua](lua/core/autocmds.lua).

| Key | Mode / context     | Action                          |
| --- | ------------------ | ------------------------------- |
| `f` | N, Alpha dashboard | Find a file with Telescope      |
| `r` | N, Alpha dashboard | Browse recent files             |
| `u` | N, Alpha dashboard | Sync plugins with `:PackerSync` |
| `h` | N, Alpha dashboard | Open Neovim help                |
| `q` | N, Alpha dashboard | Quit Neovim                     |
| `q` | N, help buffer     | Close the help window           |

---

# Plugin references

The setup also enables plugins with their own default mappings. Their complete, version-specific references are available through Neovim help:

| Plugin           | Useful entry points                                                                                                    | Full reference             |
| ---------------- | ---------------------------------------------------------------------------------------------------------------------- | -------------------------- |
| vim-commentary   | `gcc` toggles a line comment; `gc{motion}` or Visual `gc` comments a range                                             | `:help commentary`         |
| vim-surround     | `ys{motion}{char}` adds a surround; `cs{old}{new}` changes it; `ds{char}` removes it; Visual `S` surrounds a selection | `:help surround`           |
| vim-visual-multi | Normal/Visual `<C-n>` selects an occurrence; `<C-Down>` / `<C-Up>` add cursors                                         | `:help vm-mappings`        |
| vim-fugitive     | Git status, diff and blame buffers provide context-specific actions                                                    | `:help fugitive-maps`      |
| nvim-autopairs   | Automatic pairs and pair-aware Insert-mode editing                                                                     | `:help nvim-autopairs`     |
| Telescope        | `<C-/>` in Insert mode or `?` in Normal mode opens picker help                                                         | `:help telescope.mappings` |
| Neo-tree         | `?` shows mappings for the current tree source                                                                         | `:help neo-tree-mappings`  |
| Spectre          | Panel-local search and replacement actions                                                                             | `:help spectre`            |
| marks.nvim       | Marks and bookmark controls                                                                                            | `:help marks-mappings`     |

### Inspect a binding

Plugin buffers can override a global shortcut. To see the active binding and where it was defined, run these from the relevant buffer:

```vim
:verbose nmap <leader>gs
:verbose xmap <A-p>
:verbose imap <Tab>
:verbose tmap <A-g>
```

`nmap`, `xmap`, `imap` and `tmap` list Normal, Visual, Insert and Terminal mappings respectively. Use `smap` for Select mode and `omap` for Operator-pending mode.

[Back to top](#reading-the-maps) · [Back to the README](README.md)
