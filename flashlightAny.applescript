my flashAnyItem({"A", "1", "Dos"}, 10, 0.5, 0)

on flashAnyItem(itemList, duration, waitOn, waitOff)
	set start_value to (time of (current date))
	set n to 1
	
	set len to the length of itemList
	set n to 1
	repeat while true
		repeat while true
			set v to random number from 1 to len
			if v is not equal to n then
				set n to v
				exit repeat
			end if
		end repeat
		my flashLight(item n of itemList, waitOn)
		delay waitOff
		set end_value to (time of (current date))
		if end_value - start_value ³ duration then
			exit repeat
		end if
	end repeat
end flashAnyItem

on flashLight(fixture, del)
	tell application id "com.figure53.QLab.5" to tell front workspace
		set DashboardA to current light dashboard
		setLight DashboardA selector fixture value 100
		delay del
		setLight DashboardA selector fixture value 0
	end tell
end flashLight