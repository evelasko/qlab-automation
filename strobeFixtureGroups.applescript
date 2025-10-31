on flashLightA(x)
	set lightList to {"6", "13", "19"} as list
	set fixture to item x of lightList
	tell application id "com.figure53.QLab.5" to tell front workspace
		set DashboardA to current light dashboard
		log "item " & fixture & " ON"
		setLight DashboardA selector fixture value 100
		delay 0.5
		log "item " & fixture & " OFF"
		setLight DashboardA selector fixture value 0
	end tell
end flashLightA

on flashLightB(x)
	set lightList to {"55", "60", "68"} as list
	set fixture to item x of lightList
	tell application id "com.figure53.QLab.5" to tell front workspace
		set DashboardA to current light dashboard
		log "item " & fixture & " ON"
		setLight DashboardA selector fixture value 100
		delay 0.5
		log "item " & fixture & " OFF"
		setLight DashboardA selector fixture value 0
	end tell
end flashLightB


set start_value to (time of (current date))
set i to 1

repeat while true
	if i = 4 then
		set i to 1
	else
		set i to i + 1
	end if
	my flashLightB(i)
	delay (random number from 0.3 to 0.5)
	my flashLightA(i)
	set end_value to (time of (current date))
	if end_value - start_value ≥ 13 then
		exit repeat
	end if
end repeat