extends CanvasLayer

func _ready():
	configurar(%SliderMaster, "Master")
	configurar(%SliderMusica, "Musica")
	configurar(%SliderSFX, "SFX")
	%BotaoVoltar.pressed.connect(queue_free)

func configurar(slider: HSlider, nome_canal: String):
	var indice = AudioServer.get_bus_index(nome_canal)
	slider.value = db_to_linear(AudioServer.get_bus_volume_db(indice))
	slider.value_changed.connect(mudar_volume.bind(indice))

func mudar_volume(valor: float, indice: int):
	AudioServer.set_bus_volume_db(indice, linear_to_db(valor))
	AudioServer.set_bus_mute(indice, valor <= 0.0)
