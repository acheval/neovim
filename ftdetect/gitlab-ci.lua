vim.filetype.add({
pattern = {
    ["template.*%ya?ml"] = "yaml.gitlab",
    ["*.gitlab-ci*.{yml,yaml}"] = "yaml.gitlab",
    ["*.pre-commit-config*.{yml,yaml}"] = "yaml.gitlab",
},
})
