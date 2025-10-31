-- ==================================
-- ADD LIGHT COMMAND TO EVERY SELECTED CUES
-- ==================================

tell application id "com.figure53.QLab.5" to tell front workspace
	set selectedCues to every item of (selected as list)
	repeat with q from 1 to count of selectedCues
		set aCue to item q of selectedCues
		setLight aCue selector "Y" value "0"
	end repeat
end tellqLab add light command to selected cues