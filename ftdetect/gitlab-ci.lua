vim.filetype.add({
	pattern = {
		["template%.ya?ml"] = "yaml.gitlab",
		["%.gitlab%-ci%.ya?ml"] = "yaml.gitlab",
		["%.pre%-commit%-config%.ya?ml"] = "yaml.gitlab",
	},
})
