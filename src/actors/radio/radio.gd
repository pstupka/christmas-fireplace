extends Node3D

const TUNE_UP: int = 1
const TUNE_DOWN: int = -1
const KNOB_STEP: float = 0.1

@export var noise_factor: float = 0.1
@export var static_player: AudioStreamPlayer
@export var station_players: Array[AudioStreamPlayer]
@export var station_frequencies: Array[float] = [0.3, 0.7]
@export var bandwidth: float = 0.04
@export_range(0.0, 1.0) var min_signal: float = 0.0
var current_frequency: float = 0.0:
	set(value):
		current_frequency = clampf(value, 0.0, 1.0)
		_update_radio_mix()
		noise.pitch_scale = randf_range(1.0,2.1)

@onready var noise: AudioStreamPlayer = $Noise
@onready var label_3d: Label3D = $Knob/Label3D # TEST

var _bus_idx: int
var _bandpass: AudioEffectBandPassFilter
var _distortion: AudioEffectDistortion
var _is_auto_tuning: bool = false
var _knob_position: float = 0.0:
	set(value):
		_knob_position = clampf(value, 0.0, 1.0)
		label_3d.text = str(_knob_position) + " %"

func _ready() -> void:
	_setup_audio_bus()

	# Ensure all loops are playing at startup so they stay in sync
	if static_player and not static_player.playing:
		static_player.play()
	for player in station_players:
		if player and not player.playing:
			player.play()

	_update_radio_mix()


func _setup_audio_bus() -> void:
	_bus_idx = AudioServer.get_bus_index(&"RadioSignal")
	# Create the bus programmatically if you haven't added it in the editor
	if _bus_idx == -1:
		AudioServer.add_bus()
		_bus_idx = AudioServer.get_bus_count() - 1
		AudioServer.set_bus_name(_bus_idx, &"RadioSignal")

		_bandpass = AudioEffectBandPassFilter.new()
		_distortion = AudioEffectDistortion.new()
		_distortion.mode = AudioEffectDistortion.MODE_OVERDRIVE

		AudioServer.add_bus_effect(_bus_idx, _bandpass, 0)
		AudioServer.add_bus_effect(_bus_idx, _distortion, 1)
	else:
		_bandpass = AudioServer.get_bus_effect(_bus_idx, 0) as AudioEffectBandPassFilter
		_distortion = AudioServer.get_bus_effect(_bus_idx, 1) as AudioEffectDistortion


func _process(delta: float) -> void:
	if _is_auto_tuning:
		return

	if Input.is_action_just_pressed("ui_up"):
		auto_tune(TUNE_UP)
	if Input.is_action_just_pressed("ui_down"):
		auto_tune(TUNE_DOWN)

	if Input.is_action_pressed("ui_right"):
		_knob_position += KNOB_STEP * delta

	if Input.is_action_pressed("ui_left"):
		_knob_position -= KNOB_STEP * delta

	if abs(_knob_position - current_frequency) > 0.005:
		current_frequency = _knob_position


func _update_radio_mix() -> void:
	var strongest_signal: float = 0.0
	var closest_offset: float = 0.0

	for i in range(station_players.size()):
		var player: AudioStreamPlayer = station_players[i]
		if player == null or i >= station_frequencies.size():
			continue

		var raw_offset: float = current_frequency - station_frequencies[i]
		var distance: float = absf(raw_offset)

		var pause_player: bool = distance > 0.1
		if pause_player:
			player.stream_paused = pause_player
			continue

		player.stream_paused = false
		# Gaussian reception curve [0.0 .. 1.0]
		var signal_strength: float = exp(-pow(distance / bandwidth, 2.0))
		player.volume_db = linear_to_db(maxf(signal_strength, 0.0001))

		if signal_strength > strongest_signal:
			strongest_signal = signal_strength
			closest_offset = raw_offset

	# Static fills the gap between stations (0.0 when locked on a station, 1.0 between them)
	if static_player:
		var static_strength: float = clampf(1.0 - strongest_signal, 0.0, 1.0) * noise_factor
		static_player.volume_db = linear_to_db(maxf(static_strength, 0.0001))

	var detune_amount: float = 1.0 - strongest_signal
	_apply_signal_degradation(detune_amount, closest_offset)


func _apply_signal_degradation(detune: float, signed_offset: float) -> void:
	if _bandpass == null or _distortion == null:
		return

	# Bypass effects completely when dead-on a station for clean audio
	var is_detuned: bool = detune > 0.1
	AudioServer.set_bus_effect_enabled(_bus_idx, 0, is_detuned)
	AudioServer.set_bus_effect_enabled(_bus_idx, 1, is_detuned)

	if not is_detuned:
		return

	# BandPass: Wide & warm (1800 Hz, low resonance) when tuned -> Narrow & tinny when off-tune
	# Shifting cutoff slightly by signed_offset mimics tuning above/below carrier frequency
	var freq_shift: float = clampf(signed_offset / bandwidth, -1.0, 1.0) * 600.0
	_bandpass.cutoff_hz = lerpf(2000.0, 1100.0, detune) + freq_shift
	_bandpass.resonance = lerpf(0.5, 2.8, detune)  # Higher resonance = thinner/more nasal band

	# Distortion: Clean when locked on -> Gritty overdrive as signal drops into static
	_distortion.drive = lerpf(0.0, 0.25, detune)
	_distortion.post_gain = lerpf(0.0, -4.0, detune)  # Compensate for distortion volume boost


func auto_tune(direction: int) -> void:
	var target: float = get_auto_tune_target(direction)

	if target == 0.0:
		return

	_is_auto_tuning = true
	var tween: Tween = create_tween()
	tween.tween_property(self, "current_frequency", target, 2.0)
	tween.parallel().tween_property(self, "_knob_position", target, 2.0)
	tween.tween_callback(func(): _is_auto_tuning = false)


func get_auto_tune_target(direction: int) -> float:
	if direction > 0:
		for freq in station_frequencies:
			if freq > current_frequency:
				return freq
	else:
		for i in range(station_frequencies.size() - 1, -1, -1):
			if station_frequencies[i] < current_frequency:
				return station_frequencies[i]
	return 0.0
