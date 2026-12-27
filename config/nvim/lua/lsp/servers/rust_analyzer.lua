return {
  cmd = { "rust-analyzer" },
  filetypes = { "rust" },
  root_markers = { "Cargo.toml", "rust-project.json", ".git" },
  settings = {
    ["rust-analyzer"] = {
      cachePriming = {
        enable = false,
      },
      lru = {
        capacity = 40,
      },
      files = {
        excludeDirs = { ".git", "target", "node_modules" },
      },
      cargo = {
        allFeatures = true,
        extraEnv = {
          CARGO_BUILD_JOBS = "4",
        },
      },
      check = {
        command = "clippy",
      },
      procMacro = {
        enable = true,
      },
    },
  },
}
