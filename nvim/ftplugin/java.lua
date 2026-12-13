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

local launchers = vim.fn.glob(jdtls_dir .. "/plugins/org.eclipse.equinox.launcher_*.jar", false, true)

local launcher = launchers[1]

if not launcher then
  vim.notify("JDTLS: launcher JAR não encontrado", vim.log.levels.ERROR)
  return
end

local workspace_dir = vim.fn.stdpath("cache") .. "/jdtls/" .. vim.fn.sha256(root_dir)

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
