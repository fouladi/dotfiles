-- JDTLS (Java LSP) configuration
-- NOTE: Review TODO: points for your current system and set them properly.
--
local home = vim.env.HOME -- Get the home directory
local mason = vim.fn.stdpath("data") .. "/mason" -- Mason install root (~/.local/share/nvim/mason)

local jdtls = require("jdtls")
local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
local workspace_dir = home .. "/jdtls-workspace/" .. project_name

-- jdtls ships one config dir per system: config_win|config_mac|config_linux
local system_os = vim.fn.has("win32") == 1 and "win" or vim.fn.has("mac") == 1 and "mac" or "linux"

-- Needed for debugging
-- (glob with list=true returns {} instead of {""} when java-debug-adapter /
-- java-test are not installed via Mason, so no empty bundle paths are passed)
local bundles = vim.fn.glob(mason .. "/share/java-debug-adapter/com.microsoft.java.debug.plugin.jar", true, true)

-- Needed for running/debugging unit tests
vim.list_extend(bundles, vim.fn.glob(mason .. "/share/java-test/*.jar", true, true))

-- See `:help vim.lsp.start_client` for an overview of the supported `config` options.
local config = {
    -- The command that starts the language server
    -- See: https://github.com/eclipse/eclipse.jdt.ls#running-from-the-command-line
    cmd = {
        "java",
        "-Declipse.application=org.eclipse.jdt.ls.core.id1",
        "-Dosgi.bundles.defaultStartLevel=4",
        "-Declipse.product=org.eclipse.jdt.ls.core.product",
        -- NOTE: for debugging the server add "-Dlog.protocol=true" and
        -- "-Dlog.level=ALL" (very verbose, slows jdtls down noticeably)
        "-javaagent:" .. mason .. "/share/jdtls/lombok.jar",
        "-Xmx4g",
        "--add-modules=ALL-SYSTEM",
        "--add-opens",
        "java.base/java.util=ALL-UNNAMED",
        "--add-opens",
        "java.base/java.lang=ALL-UNNAMED",

        -- Eclipse jdtls location
        "-jar",
        mason .. "/share/jdtls/plugins/org.eclipse.equinox.launcher.jar",
        "-configuration",
        mason .. "/packages/jdtls/config_" .. system_os,
        "-data",
        workspace_dir,
    },

    -- This is the default if not provided, you can remove it. Or adjust as needed.
    -- One dedicated LSP server & client will be started per unique root_dir
    root_dir = vim.fs.root(0, { ".git", "mvnw", "pom.xml", "build.gradle" }),

    -- Here you can configure eclipse.jdt.ls specific settings
    -- See https://github.com/eclipse/eclipse.jdt.ls/wiki/Running-the-JAVA-LS-server-from-the-command-line#initialize-request
    settings = {
        java = {
            -- TODO: Replace this with the absolute path to your main
            -- java version (JDK 17 or higher)
            home = "/usr/lib/jvm/default-java",
            eclipse = {
                downloadSources = true,
            },
            configuration = {
                updateBuildConfiguration = "interactive",
                -- TODO: Update this by adding any runtimes that you
                -- need to support your Java projects and removing any that
                -- you don't have installed
                -- The runtime name parameters need to match specific Java execution environments.  See https://github.com/tamago324/nlsp-settings.nvim/blob/2a52e793d4f293c0e1d61ee5794e3ff62bfbbb5d/schemas/_generated/jdtls.json#L317-L334
                runtimes = {
                    -- Only JDK 21 is installed in /usr/lib/jvm; the name must
                    -- match the JDK version of the path.
                    {
                        name = "JavaSE-21",
                        path = "/usr/lib/jvm/java-21-openjdk-amd64",
                        default = true,
                    },
                },
            },
            maven = {
                downloadSources = true,
            },
            implementationsCodeLens = {
                enabled = true,
            },
            referencesCodeLens = {
                enabled = true,
            },
            references = {
                includeDecompiledSources = true,
            },
            signatureHelp = { enabled = true },
            format = {
                enabled = true,
                -- Formatting works by default, but you can refer to a specific file/URL if you choose
                -- settings = {
                --   url = "https://github.com/google/styleguide/blob/gh-pages/intellij-java-google-style.xml",
                --   profile = "GoogleStyle",
                -- },
            },
            completion = {
                favoriteStaticMembers = {
                    "org.hamcrest.MatcherAssert.assertThat",
                    "org.hamcrest.Matchers.*",
                    "org.hamcrest.CoreMatchers.*",
                    "org.junit.jupiter.api.Assertions.*",
                    "java.util.Objects.requireNonNull",
                    "java.util.Objects.requireNonNullElse",
                    "org.mockito.Mockito.*",
                },
                importOrder = {
                    "java",
                    "javax",
                    "com",
                    "org",
                },
            },
            sources = {
                organizeImports = {
                    starThreshold = 9999,
                    staticStarThreshold = 9999,
                },
            },
            codeGeneration = {
                toString = {
                    template = "${object.className}{${member.name()}=${member.value}, ${otherMembers}}",
                },
                useBlocks = true,
            },
        },
    },
    -- Needed for auto-completion with method signatures and placeholders
    capabilities = require("cmp_nvim_lsp").default_capabilities(),
    flags = {
        allow_incremental_sync = true,
    },
    init_options = {
        -- References the bundles defined above to support Debugging and Unit Testing
        bundles = bundles,
        extendedClientCapabilities = jdtls.extendedClientCapabilities,
    },
}

-- Needed for debugging
config["on_attach"] = function(client, bufnr)
    jdtls.setup_dap({ hotcodereplace = "auto" })
    require("jdtls.dap").setup_dap_main_class_configs()
end

-- This starts a new client & server, or attaches to an existing client & server based on the `root_dir`.
jdtls.start_or_attach(config)
