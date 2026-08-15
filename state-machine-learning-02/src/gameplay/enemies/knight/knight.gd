class_name Knight
extends BaseEnemy


func _ready() -> void:
	super()
	detector.body_entered.connect(_on_body_entered)
	detector.body_exited.connect(_on_body_exited)
	
func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		target = body
		enter_state_by_name(&"SPOT")
		
	
func _on_body_exited(body: Node2D) -> void:
	if body is Player:
		target = null
		enter_state_by_name(&"IDLE")
	
