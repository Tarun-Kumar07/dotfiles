return {
  settings = {
    texlab = {
      build = {
        args = { "-pdf", "-interaction=nonstopmode", "-synctex=1", "%f", "-pvc" },
        onSave = true,
      },
      latexFormatter = "latexindent",
      latexindent = {
        ["local"] = ".latexindent.yaml",
        modifyLineBreaks = true,
      },
    },
  },
}
