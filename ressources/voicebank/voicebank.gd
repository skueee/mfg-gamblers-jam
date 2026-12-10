## This is a class that olds a voicebank, which are audi files used for the characters speechs
class_name Voicebank
extends Resource

@export_dir var folder: String:
	set(value):
		folder = value
		_load_sounds()

var sounds: Dictionary[String, AudioStream] = {}

enum sounds_type {yes, uuuh, of_course, uh, disgust, nah, oh_yeah, sigh}

func _init(p_folder: String = "") -> void:
	if p_folder != "":
		folder = p_folder
	elif folder != "":
		_load_sounds()

func _load_sounds() -> void:
	sounds.clear()

	if folder.is_empty():
		return

	var dir := DirAccess.open(folder)
	if dir == null:
		push_error("Could not open Voicebank folder: %s" % folder)
		return

	for file: String in dir.get_files():
		var clean_name := file.trim_suffix(".remap")
		var ext := clean_name.get_extension().to_lower()
		if ext != "wav" and ext != "mp3":
			continue

		var path := folder.path_join(clean_name)
		var stream := load(path) as AudioStream
		if stream != null:
			var sound_key := clean_name.get_basename()
			sounds[sound_key] = stream

func get_sound(sound: sounds_type) -> AudioStream:
	match sound:
		sounds_type.yes:
			return sounds["1"]
		sounds_type.uuuh:
			return sounds["2"]
		sounds_type.of_course:
			return sounds["3"]
		sounds_type.uh:
			return sounds["4"]
		sounds_type.disgust:
			return sounds["5"]
		sounds_type.nah:
			return sounds["6"]
		sounds_type.oh_yeah:
			return sounds["7"]
		sounds_type.sigh:
			return sounds["8"]
	return null
