return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    opts = {
        ensure_installed = { 
            "lua",
            
            "c",
            "cpp",
            "c_sharp",
            "html",
            "css",
            "javascript",
            "typescript",
            "json",
            "python",
            "haskell",
            "markdown",
            "vue"
        },
        highlight = { 
            enable = true 
        },
    },
    config = function(_, opts)
        require("nvim-treesitter.configs").setup(opts)
    end,
}
