-- Koda theme for NvChad (base46), with dedicated border/edge colors.
--
-- New palette keys:
--   edge       : quiet, always-visible border (splits, floats, pickers, popups)
--   edge_focus : brighter border for the active / focused element
--
-- `border` (bright, used for base07 / "white") is left alone so syntax and
-- UI that rely on it don't change. Borders now use `edge` instead.

local palettes = {
  dark = {
    bg = "#101010", fg = "#b0b0b0", dim = "#474747",
    line = "#272727", keyword = "#777777", type = "#777777",
    operator = "#777777", comment = "#50585d",
    border = "#ffffff", emphasis = "#ffffff",
    func = "#ffffff", string = "#ffffff",
    char = "#ffffff", special = "#ffffff",
    const = "#d9ba73", highlight = "#458ee6",
    info = "#8ebeec", success = "#86cd82",
    warning = "#d9ba73", danger = "#ff7676",
    green = "#14ba19", orange = "#ff5733",
    red = "#701516", pink = "#f2a4db", cyan = "#5abfb5",
    edge = "#363636", edge_focus = "#777777",
  },

  light = {
    bg = "#faf9f5", fg = "#101010", dim = "#cccccc",
    line = "#ebebeb", keyword = "#666666", type = "#666666",
    operator = "#3d3d3d", comment = "#969ba5",
    border = "#000000", emphasis = "#000000",
    func = "#000000", string = "#407f00",
    char = "#407f00", special = "#b07700",
    const = "#b07700", highlight = "#0253be",
    info = "#0253be", success = "#407f00",
    warning = "#b07700", danger = "#ca0043",
    green = "#019833", orange = "#f54d27",
    red = "#701516", pink = "#a200d1", cyan = "#007d7d",
    edge = "#d4d3cd", edge_focus = "#8a8a8a",
  },

  moss = {
    bg = "#0e1415", fg = "#cecece", dim = "#30464a",
    line = "#182325", keyword = "#999999",
    type = "#708b8d", operator = "#708b8d",
    comment = "#707070", border = "#cecece",
    emphasis = "#71ade7", func = "#71ade7",
    string = "#95cb82", char = "#dfdf8e",
    special = "#dfdf8e", const = "#dfdf8e",
    highlight = "#cd974b", info = "#8ebeec",
    success = "#6abf40", warning = "#ec8013",
    danger = "#d2322d", green = "#95cb82",
    orange = "#ec8013", red = "#c33c33",
    pink = "#cc8bc9", cyan = "#47bea9",
    edge = "#26393c", edge_focus = "#708b8d",
  },

  glade = {
    bg = "#f7f7f7", fg = "#000000", dim = "#bfd9d9",
    line = "#e2eeee", keyword = "#525252",
    type = "#708b8d", operator = "#708b8d",
    comment = "#696969", border = "#999999",
    emphasis = "#325cc0", func = "#325cc0",
    string = "#448c27", char = "#7a3e9d",
    special = "#7a3e9d", const = "#7a3e9d",
    highlight = "#BC7500", info = "#007acc",
    success = "#448c27", warning = "#BC7500",
    danger = "#d13e23", green = "#448c27",
    orange = "#ec8013", red = "#aa3731",
    pink = "#7a3e9d", cyan = "#0083b2",
    edge = "#cfe0e0", edge_focus = "#708b8d",
  },
}

local function build(name)
  local c = palettes[name]
  assert(c, "Unknown Koda variant: " .. name)

  local M = {}

  M.base_30 = {
    white = c.border,
    black = c.bg,
    darker_black = c.bg,
    black2 = c.line,
    one_bg = c.line,
    one_bg2 = c.dim,
    one_bg3 = c.dim,
    grey = c.comment,
    grey_fg = c.keyword,
    grey_fg2 = c.keyword,
    light_grey = c.fg,

    red = c.danger,
    baby_pink = c.pink,
    pink = c.pink,

    -- base46 uses `line` for WinSeparator / NvimTree separator / statusline
    -- dividers, so point it at the edge color.
    line = c.edge,

    green = c.green,
    vibrant_green = c.success,
    nord_blue = c.info,
    blue = c.highlight,
    seablue = c.cyan,
    yellow = c.warning,
    sun = c.const,
    purple = c.pink,
    dark_purple = c.red,
    teal = c.cyan,
    orange = c.orange,
    cyan = c.cyan,

    statusline_bg = c.line,
    lightbg = c.line,
    pmenu_bg = c.highlight,
    folder_bg = c.info,
  }

  M.base_16 = {
    base00 = c.bg,
    base01 = c.line,
    base02 = c.dim,
    base03 = c.comment,
    base04 = c.keyword,
    base05 = c.fg,
    base06 = c.emphasis,
    base07 = c.border,

    base08 = c.danger,
    base09 = c.orange,
    base0A = c.const,
    base0B = c.string,
    base0C = c.cyan,
    base0D = c.highlight,
    base0E = c.pink,
    base0F = c.red,
  }

  M.type = (name == "light" or name == "glade")
      and "light" or "dark"

  -- Shared helpers so every border is defined in exactly one place.
  local edge = { fg = c.edge, bg = c.bg }
  local focus = { fg = c.edge_focus, bg = c.bg }

  M.polish_hl = {
    defaults = {
      Normal = { fg = c.fg, bg = c.bg },
      NormalFloat = { fg = c.fg, bg = c.bg },

      -- Borders / edges
      FloatBorder = edge,
      FloatTitle = { fg = c.edge_focus, bg = c.bg, bold = true },
      WinSeparator = { fg = c.edge, bg = c.bg },
      VertSplit = { fg = c.edge, bg = c.bg },
      PmenuBorder = edge,
      LspInfoBorder = edge,
      ColorColumn = { bg = c.line },

      Comment = { fg = c.comment },
      Function = { fg = c.func },
      Keyword = { fg = c.keyword },
      Type = { fg = c.type },
      String = { fg = c.string },
      Character = { fg = c.char },
      Constant = { fg = c.const },
      Operator = { fg = c.operator },
      Special = { fg = c.special },
    },

    -- Integration-specific groups. These are keyed by base46 integration name
    -- so they are applied after that integration's own defaults.
    telescope = {
      TelescopeBorder = edge,
      TelescopePromptBorder = focus,
      TelescopeResultsBorder = edge,
      TelescopePreviewBorder = edge,
      TelescopePromptTitle = { fg = c.edge_focus, bg = c.bg, bold = true },
      TelescopeResultsTitle = { fg = c.edge, bg = c.bg },
      TelescopePreviewTitle = { fg = c.edge, bg = c.bg },
    },

    nvimtree = {
      NvimTreeWinSeparator = { fg = c.edge, bg = c.bg },
      NvimTreeNormal = { fg = c.fg, bg = c.bg },
    },

    cmp = {
      CmpBorder = edge,
      CmpDocBorder = edge,
    },

    blink = {
      BlinkCmpMenuBorder = edge,
      BlinkCmpDocBorder = edge,
      BlinkCmpSignatureHelpBorder = edge,
    },

    whichkey = {
      WhichKeyBorder = edge,
    },

    mason = {
      MasonBorder = edge,
    },

    notify = {
      NotifyINFOBorder = { fg = c.edge, bg = c.bg },
      NotifyWARNBorder = { fg = c.edge, bg = c.bg },
      NotifyERRORBorder = { fg = c.edge, bg = c.bg },
      NotifyDEBUGBorder = { fg = c.edge, bg = c.bg },
      NotifyTRACEBorder = { fg = c.edge, bg = c.bg },
    },

    -- Indent guides are the "edge" of code blocks; keep them subtle, and
    -- make the active scope slightly stronger.
    blankline = {
      IblIndent = { fg = c.line },
      IblScope = { fg = c.edge_focus },
    },
  }

  return require("base46").override_theme(M, "koda_" .. name)
end

return { build = build }
