extends AnimatedSprite2D


#region JUMP ANIMATION
func squash():
	var tween =create_tween()
	tween.tween_property(self,"scale",Vector2(1.5,0.5),0.07)
	tween.tween_property(self,"scale",Vector2(1,1),0.07)
	tween.finished.connect(func(): tween.kill())

func stretch():
	var tween =create_tween()
	tween.tween_property(self,"scale",Vector2(0.5,1.5),0.07)
	tween.tween_property(self,"scale",Vector2(1,1),0.07)
	tween.finished.connect(func(): tween.kill())
#endregion
