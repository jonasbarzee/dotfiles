# Add Support for a New Language

1. Find the tools
    - Language Server Protocol
    - Formatter
    - Linter
    - Treesitter Parser

2. Delcare tools in the config
    - Add LSPs, formatters, and linters into the `ensure_installed` lua table
      in `mason.nvim.lua`
        - NOTE Some language servers are also the formatter and/or the linter.
          If that is the case, you don't another dedicated formatter and/or linter.
          The language server will do all of it.
    - Register the formater in the `formatters_by_ft` lua table in `conform.nvim.lua`
    - Register the linter in the `linters_by_ft` lua table in `nvim-lint.lua`
    - Add the Treesitter Parsers in the `ensure_installed` lua table in `nvim-treesitter.lua`

3. Verify Functionality
    - Open the file type of the language you are adding support for.
        - Run `:InspectTree` you should see a syntax tree of your file
        - Run `:Inspect` you should see a capture group from the syntax tree
        - Run `:ConformInfo` you should see your specified formatter for
          that file type
        - Run `:checkhealth vim.lsp` and find your newly added language server,
          verify the open it is listed as an active client
        - Test keymaps like `gd` (go to definition) or `K` (hover documentation)
          and `<leader>f` for testing the formatter
        - Begin typing a variable and verify that autocomplete is working
          through `blink.cmp`

If there are unrecognized filetypes after install
    - Register the filetypes in `filetypes.lua`
