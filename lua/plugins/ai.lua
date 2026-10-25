-- Agentes de IA (claude, codex, opencode, pi...) en un split de terminal.
-- Las herramientas soportadas vienen predefinidas en sidekick; para una
-- nueva basta con agregar `cli.tools.<nombre> = { cmd = { "<binario>" } }`.
local function cli()
  return require("sidekick.cli")
end

return {
  {
    "folke/sidekick.nvim",
    cmd = "Sidekick",
    opts = {
      -- Next Edit Suggestions requiere Copilot LSP (no instalado)
      nes = { enabled = false },
      copilot = { status = { enabled = false } },
      cli = {
        -- Sin tmux/zellij: la sesión vive dentro de Neovim (herdr lo persiste)
        mux = { enabled = false },
        picker = "telescope",
        win = { layout = "right" },
      },
    },
    keys = {
      {
        "<c-.>",
        function()
          cli().focus()
        end,
        mode = { "n", "t", "i", "x" },
        desc = "AI: focus agent",
      },
      {
        "<leader>aa",
        function()
          cli().toggle()
        end,
        desc = "AI: toggle agent",
      },
      {
        "<leader>as",
        function()
          cli().select({ filter = { installed = true } })
        end,
        desc = "AI: select agent",
      },
      {
        "<leader>ac",
        function()
          cli().toggle({ name = "claude", focus = true })
        end,
        desc = "AI: toggle Claude",
      },
      {
        "<leader>ax",
        function()
          cli().toggle({ name = "codex", focus = true })
        end,
        desc = "AI: toggle Codex",
      },
      {
        "<leader>ad",
        function()
          cli().close()
        end,
        desc = "AI: close agent session",
      },
      {
        "<leader>at",
        function()
          cli().send({ msg = "{this}" })
        end,
        mode = { "n", "x" },
        desc = "AI: send this",
      },
      {
        "<leader>af",
        function()
          cli().send({ msg = "{file}" })
        end,
        desc = "AI: send file",
      },
      {
        "<leader>av",
        function()
          cli().send({ msg = "{selection}" })
        end,
        mode = "x",
        desc = "AI: send selection",
      },
      {
        "<leader>ap",
        function()
          cli().prompt()
        end,
        mode = { "n", "x" },
        desc = "AI: select prompt",
      },
    },
  },
}
