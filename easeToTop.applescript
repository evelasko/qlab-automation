my easeToMax("foco", 2)

on easeToMax(fixture, duration)
	set t to 0
	repeat while t < 1
		delay (2 / 10)
		val = (round ((quadEase(t) * 100)))
		tell application id "com.figure53.QLab.4" to tell front workspace
			set DashboardA to current light dashboard
			setLight DashboardA selector fixture value val
		end tell
		set t to t + 0.1
	end repeat
end easeToMax

on quadEase(x)
	return x * x
end quadEase

