extends CanvasLayer

func change_scene(target: String) -> void:
	$Animation.play("dissolve")
	await $Animation.animation_finished
	get_tree().change_scene_to_file(target)
	$Animation.play_backwards("dissolve")
