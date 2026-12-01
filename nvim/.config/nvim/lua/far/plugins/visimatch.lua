-- visimatch.nvim: highlights all other occurrences of the visually selected
-- text. Highlights are updated whenever the visual selection changes, it
-- matches even if whitespace differs.
return {
    "wurli/visimatch.nvim",
    event = "VeryLazy",
    opts = {},
}
