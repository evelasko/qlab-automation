on quadEasing(t)
	return t * t
end quadEasing

on strobeSingleGroup(groupName, val)
	tell application id "com.figure53.QLab.5" to tell front workspace
		set DashboardA to current light dashboard
		setLight DashboardA selector groupName value val
	end tell
end strobeSingleGroup

my strobeSingleGroup("0 X gloriaPares", 100)
delay (1)

my strobeSingleGroup("0 X gloriaPares", 0)

