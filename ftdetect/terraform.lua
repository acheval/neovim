vim.filetype.add({
	pattern = {
		["terraform.tfstate"] = "json",
		["terraform.tfstate.*"] = "json",
	},
})
