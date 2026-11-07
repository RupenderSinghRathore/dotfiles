function initUi()
	-- Pen
	-- app.registerUi({ ["menu"] = "Select Pen", ["callback"] = "setPen", ["accelerator"] = "<Primary><Shift>p" })
	app.registerUi({ ["menu"] = "Select Pen", ["callback"] = "setPen", ["accelerator"] = "F1" })

	-- Eraser
	app.registerUi({ ["menu"] = "Select Eraser", ["callback"] = "setEraser", ["accelerator"] = "F2" })
end

function setPen()
	app.uiAction({ ["action"] = "ACTION_TOOL_PEN" })
end

function setEraser()
	app.uiAction({ ["action"] = "ACTION_TOOL_ERASER" })
end
