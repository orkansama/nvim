return {
  'saghen/blink.cmp',
  dependencies = { 'rafamadriz/friendly-snippets' },

  version = '1.*',
  opts = {
    keymap = { preset = 'enter' },

    appearance = {
      nerd_font_variant = 'mono',
    },

    completion = {
      documentation = {
        auto_show = true,
      },
      menu = {
        draw = {
          columns = {
            { 'label', 'label_description', gap = 1 },
            { 'kind_icon', gap = 1, 'kind' },
          },
          snippet_indicator = '~',
        },
        scrollbar = false,
        scrolloff = 5,
      },
    },

    sources = {
      default = { 'lsp', 'path', 'snippets', 'buffer' },
      min_keyword_length = 2,
      providers = {
        lsp = { fallbacks = {} },
      },
    },
    cmdline = {
      enabled = false,
    },

    fuzzy = { implementation = 'prefer_rust_with_warning' },
  },
  opts_extend = { 'sources.default' },
}
