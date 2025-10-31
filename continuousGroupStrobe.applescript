on strobeSingleGroup(groupName, val)
	tell application id "com.figure53.QLab.5" to tell front workspace
		set DashboardA to current light dashboard
		setLight DashboardA selector groupName value val
	end tell
end strobeSingleGroup

set start_value to (time of (current date))

repeat while true
	my strobeSingleGroup("0 X gloriaPares", 100)
	delay (1) -- delay (random number from 0.5 to 1)
	my strobeSingleGroup("0 X gloriaPares", 0)
	delay (1) --delay (random number from 0.5 to 1)
	set end_value to (time of (current date))
	if end_value - start_value ³ 13 then -- ³ duration 
		exit repeat
	end if
end repeat