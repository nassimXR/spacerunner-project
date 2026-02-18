extends ParallaxBackground

@onready var space_layer: ParallaxLayer = $SpaceLayer
@onready var stars_layer: ParallaxLayer = $StarsLayer
@onready var near_layer: ParallaxLayer = $nearLayer

func _process(delta: float) -> void:
	stars_layer.motion_offset.y +=  20 * delta
	near_layer.motion_offset.y += 50 * delta
