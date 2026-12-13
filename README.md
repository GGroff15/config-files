# Development Environment

Personal development environment configuration for Windows, using Git Bash, WezTerm and Neovim.

## Modular Configuration

### Getting Started

1. Create a folder named `.config` in your user home folder.

   This is where your configuration files will live.

2. Copy `.bashrc.example` to your user home folder, naming it `.bashrc`.

   This makes Git Bash load the configuration from the `.config/bash` folder.

3. Install the font files available in the `fonts` folder.

---

# Terminal Environment

## WezTerm

WezTerm is used as the terminal emulator.

Configuration files should be stored in the appropriate configuration directory:

```text
~/.config/wezterm/
```

### Fonts

Install the fonts available in the `fonts` directory.

The configuration uses MesloLGM Nerd Font.

If WezTerm reports that the font cannot be loaded:

1. Check whether the font is installed in Windows.
2. Restart WezTerm.
3. Verify the font name in the WezTerm configuration.

## Git Bash

Git Bash is the primary shell.

The environment uses the following XDG directories:

```bash
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"
```

Add these exports to `~/.bashrc`.

### Windows shell compatibility

Some Neovim plugins and external processes may have compatibility issues when launched from Git Bash.

The Neovim configuration uses `cmd.exe` as its shell on Windows.

File:

```text
~/.config/nvim/lua/config/options.lua
```

Configuration:

```lua
if vim.fn.has("win32") == 1 then
  vim.opt.shell = "cmd.exe"
end
```

When troubleshooting MSYS path conversion issues, Neovim can also be launched with:

```bash
env -u SHELL nvim
```

---

# Neovim

## Requirements

The environment uses the following tools:

| Tool | Version |
|---|---|
| Windows | Windows 11 |
| Git Bash | MSYS |
| WezTerm | 20240203-110809-5046fc22 |
| Neovim | 0.12.7 |
| Java | Eclipse Temurin 25.0.2 |
| Maven | 3.10.2 |
| Node.js | 24.8 |
| npm | 5.5.0 |

Additional tools:

- WinLibs: C/C++ compiler toolchain.
- LazyGit: Git terminal interface.
- win32yank: Windows clipboard integration.

## Directory Structure

Neovim follows the XDG directory structure.

```text
~/
├── .bashrc
├── .config/
│   ├── nvim/
│   │   ├── init.lua
│   │   ├── lua/
│   │   │   ├── config/
│   │   │   └── plugins/
│   │   └── ftplugin/
│   │       └── java.lua
│   └── wezterm/
│
├── .local/
│   ├── opt/
│   │   └── jdtls/
│   ├── share/
│   │   └── nvim-data/
│   └── state/
│       └── nvim-data/
│
└── .cache/
```

On Windows, Neovim automatically appends `nvim-data` to its data and state directories.

## LazyVim

The Neovim configuration uses LazyVim as its foundation.

LazyVim Starter was installed in:

```text
~/.config/nvim
```

### Plugin management

Open Neovim and use:

```vim
:Lazy
```

This opens the plugin manager.

Useful commands:

| Command | Description |
|---|---|
| `:Lazy` | Open plugin manager |
| `:Lazy sync` | Install/update plugins and clean unused ones |
| `:Lazy update` | Update plugins |
| `:LazyExtras` | Manage LazyVim extras |

### Java extra

Enable the Java extra through:

```vim
:LazyExtras
```

Find and enable:

```text
lang.java
```

Then synchronize the plugins:

```vim
:Lazy sync
```

---

# Java Development

## Java Development Requirements

The Java environment uses:

- Eclipse Temurin JDK 25.
- Maven 3.10.2.
- Eclipse JDT Language Server.
- LazyVim.
- blink.cmp for completion integration.

Make sure `JAVA_HOME` points to the installed JDK.

Example:

```bash
export JAVA_HOME="/c/Program Files/Eclipse Adoptium/jdk-25.0.2.10-hotspot"
export PATH="$JAVA_HOME/bin:$PATH"
```

Verify the installation:

```bash
java -version
javac -version
mvn -version
```

## Eclipse JDT Language Server

JDTLS provides Java language intelligence:

- Code completion.
- Go to definition.
- Find references.
- Hover documentation.
- Code actions.
- Rename refactoring.
- Type and implementation navigation.
- Semantic highlighting.

### Why manual installation?

The Mason JDTLS package installation failed because the configured Eclipse download URL returned HTTP 404.

Instead of relying on Mason for JDTLS, the official Eclipse distribution was installed manually.

### Installation

Create the installation directory:

```bash
mkdir -p ~/.local/opt/jdtls
```

Download the Eclipse JDTLS distribution:

```bash
cd ~/.local/opt/jdtls

curl -L -o jdtls.tar.gz \
  https://download.eclipse.org/jdtls/milestones/1.63.0/jdt-language-server-1.63.0-202610191322.tar.gz
```

Extract the distribution:

```bash
tar -xzf jdtls.tar.gz
```

The expected structure is:

```text
~/.local/opt/jdtls/
├── config_win/
├── plugins/
│   └── org.eclipse.equinox.launcher_*.jar
└── ...
```

The installed distribution was version `1.63.0-SNAPSHOT`.

### JDTLS configuration

The JDTLS configuration is initialized through Neovim's native LSP API.

File:

```text
~/.config/nvim/ftplugin/java.lua
```

Configuration:

```lua
local root_markers = {
  "mvnw",
  "gradlew",
  "pom.xml",
  "build.gradle",
  "build.gradle.kts",
  "settings.gradle",
  "settings.gradle.kts",
  "build.xml",
  ".git",
}

local root_dir = vim.fs.root(0, root_markers)

if not root_dir then
  vim.notify("JDTLS: raiz do projeto Java não encontrada", vim.log.levels.WARN)
  return
end

local jdtls_dir = vim.fn.expand("~/.local/opt/jdtls")

local launchers = vim.fn.glob(
  jdtls_dir .. "/plugins/org.eclipse.equinox.launcher_*.jar",
  false,
  true
)

local launcher = launchers[1]

if not launcher then
  vim.notify("JDTLS: launcher JAR não encontrado", vim.log.levels.ERROR)
  return
end

local workspace_dir = vim.fn.stdpath("cache")
  .. "/jdtls/"
  .. vim.fn.sha256(root_dir)

vim.fn.mkdir(workspace_dir, "p")

local capabilities = vim.lsp.protocol.make_client_capabilities()

local blink_ok, blink = pcall(require, "blink.cmp")

if blink_ok then
  capabilities = blink.get_lsp_capabilities(capabilities)
end

vim.lsp.start({
  name = "jdtls",

  cmd = {
    "java",
    "-Declipse.application=org.eclipse.jdt.ls.core.id1",
    "-Dosgi.bundles.defaultStartLevel=4",
    "-Declipse.product=org.eclipse.jdt.ls.core.product",
    "-Dlog.level=ALL",
    "-Xmx1G",
    "--add-modules=ALL-SYSTEM",
    "--add-opens=java.base/java.util=ALL-UNNAMED",
    "--add-opens=java.base/java.lang=ALL-UNNAMED",
    "-jar",
    launcher,
    "-configuration",
    jdtls_dir .. "/config_win",
    "-data",
    workspace_dir,
  },

  root_dir = root_dir,
  capabilities = capabilities,

  init_options = {
    bundles = {},
  },

  settings = {
    java = {
      eclipse = {
        downloadSources = true,
      },
      configuration = {
        updateBuildConfiguration = "interactive",
      },
    },
  },
})
```

### Disable conflicting JDTLS configuration

Because JDTLS is started manually, the automatic JDTLS configuration from other plugins must be disabled.

File:

```text
~/.config/nvim/lua/plugins/java.lua
```

Configuration:

```lua
return {
  {
    "mfussenegger/nvim-jdtls",
    enabled = false,
  },
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers = opts.servers or {}
      opts.servers.jdtls = nil
    end,
  },
}
```

This avoids multiple plugins attempting to initialize the same language server.

---

# Java LSP Shortcuts

LazyVim provides useful default LSP mappings.

The default leader key is `Space`.

| Shortcut | Description |
|---|---|
| `K` | Show documentation / Hover |
| `gd` | Go to definition |
| `gr` | Find references |
| `gI` | Go to implementation |
| `<leader>ca` | Code actions |
| `<leader>cr` | Rename symbol |
| `<leader>cl` | LSP information |

## Verify JDTLS

Open a Java file inside a Maven or Gradle project.

Run:

```vim
:lua print(vim.inspect(vim.lsp.get_clients({ bufnr = 0 })))
```

The output should contain a client named:

```text
jdtls
```

The client should report:

```text
initialized = true
```

You can also inspect the attached clients using the LazyVim LSP shortcut:

```text
<leader>cl
```

---

# Troubleshooting

## JDTLS does not start

Check whether Java is available:

```bash
java -version
```

Check whether the launcher exists:

```bash
find ~/.local/opt/jdtls/plugins \
  -name 'org.eclipse.equinox.launcher*.jar'
```

Check whether the Windows configuration directory exists:

```bash
ls ~/.local/opt/jdtls/config_win
```

Check the attached LSP clients:

```vim
:lua print(vim.inspect(vim.lsp.get_clients({ bufnr = 0 })))
```

## Snacks health check

Some plugin health checks may fail when external processes are launched through Git Bash.

The Windows shell configuration should use:

```lua
vim.opt.shell = "cmd.exe"
```

## Clipboard

The environment uses `win32yank` for Windows clipboard integration.

Verify that it is available:

```bash
which win32yank.exe
```

---

# Pending Improvements

The Java language server is installed and initialized, but the following integrations are still pending:

- [ ] Verify completion and navigation in real Java projects.
- [ ] Integrate Java Debug Adapter.
- [ ] Configure Java debugging and breakpoints.
- [ ] Integrate Java Test.
- [ ] Configure JUnit test execution from Neovim.
- [ ] Review Maven integration.
- [ ] Review formatting and import organization.
- [ ] Review Java-specific code actions.

---

# Useful References

- [Neovim](https://neovim.io/)
- [LazyVim](https://www.lazyvim.org/)
- [Lazy.nvim](https://github.com/folke/lazy.nvim)
- [WezTerm](https://wezfurlong.org/wezterm/)
- [Eclipse JDT Language Server](https://github.com/eclipse-jdtls/eclipse.jdt.ls)
- [blink.cmp](https://github.com/Saghen/blink.cmp)
- [Mason.nvim](https://github.com/mason-org/mason.nvim)
