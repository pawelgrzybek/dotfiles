return {
	cmd = { "css-variables-language-server", "--stdio" },
	filetypes = { "css", "scss" },
	root_markers = { "package.json", ".git" },
	settings = {
		cssVariables = {
			lookupFiles = { "**/*.scss", "**/*.sass", "**/*.css" },
			blacklistFolders = {
				"**/.cache",
				"**/.git",
				"**/.hg",
				"**/.next",
				"**/.svn",
				"**/build",
				"**/dist",
				"**/node_modules",
				"**/tmp",
			},
		},
	},
}
