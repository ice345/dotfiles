require("eza-preview"):setup({
	-- 关闭默认树状预览，这样默认就是普通的列表模式（folder形式）
	default_tree = false,

	-- 设置树状展开时的初始深度
	level = 3,

	-- 其他保持默认即可
	icons = true,
	all = true,
})
