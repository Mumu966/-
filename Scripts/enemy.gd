extends Area2D

@export var slime_speed: float = -100

func _ready():
	print("✅ 史莱姆脚本加载成功！")  # 确认脚本被挂载了

func _physics_process(delta: float) -> void:
	position += Vector2(slime_speed, 0) * delta

func _on_body_entered(body: Node2D) -> void:
	print("🔥 碰撞信号触发了！碰到的物体：", body.name)
	if body is CharacterBody2D:
		print("💀 碰到玩家！调用game_over()")
		body.game_over()
