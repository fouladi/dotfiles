-- nvim-jdtls: Java LSP client for eclipse.jdt.ls (extra features like
-- organize imports, extract method, debugging/test support).
-- The server itself is configured and started in ftplugin/java.lua.
return {
    -- https://github.com/mfussenegger/nvim-jdtls
    "mfussenegger/nvim-jdtls",
    ft = "java", -- Enable only on .java file extensions
}
