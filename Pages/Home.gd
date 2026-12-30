extends Control

@onready var tab_container = $"Home Tabs/Tab Container"

func _ready():
	if OS.has_feature("web"):
		var page = JavaScriptBridge.eval("window.location.pathname")

		match page:
			"/GodotRTX":
				tab_container.current_tab = 0

			"/NextGenSettings":
				tab_container.current_tab = 1

			"/Surfaces":
				tab_container.current_tab = 2

			_:
				tab_container.current_tab = 2
