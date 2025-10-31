
tell application id "com.figure53.QLab.5" to tell front workspace
	repeat with i from 1 to 5
	set the duration of cue "R" & i to my getRandomInteger()
    end repeat
end tell

-- Custom function to generate a random integer between 2 and 5
on getRandomInteger()
    set minValue to 2
    set maxValue to 5
    set randomValue to (random number from minValue to maxValue) as integer
    return randomValue
end getRandomInteger
