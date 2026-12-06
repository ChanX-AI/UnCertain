extends Control

func _on_button_pressed() -> void:
	if OS.has_feature("web"):
		JavaScriptBridge.eval("""
            const canvas = document.querySelector('canvas');

            if (canvas && canvas.requestFullscreen) {
                canvas.requestFullscreen().then(() => {
                    if (screen.orientation &&
                        screen.orientation.lock) {
                        screen.orientation.lock("landscape")
                            .catch(() => {});
                    }
                }).catch(() => {});
            }
		""")
	GameManager.load_game()
