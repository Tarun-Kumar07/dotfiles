return {
  settings = {
    texlab = {
      build = {
        args = { "-pdf", "-interaction=nonstopmode", "-synctex=1", "%f", "-pvc" },
        onSave = true,
      },
      chktex = {
        onOpenAndSave = true,
        onEdit = false,
      },
      latexFormatter = "tex-fmt",
    },
  },
}
