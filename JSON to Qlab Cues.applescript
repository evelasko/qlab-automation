-- Global variables for tracking progress
global cueCount
global cueListCount
global errorCount
global errorMessages

-- Main script
on run
	-- Initialize global variables
	set cueCount to 0
	set cueListCount to 0
	set errorCount to 0
	set errorMessages to {}
	
	-- Ask user to select folder containing JSON files
	set theFolder to choose folder with prompt "Select folder containing JSON files"
	
	-- Get list of JSON files in the selected folder
	set jsonFiles to {}
	tell application "Finder"
		set folderRef to theFolder as alias
		set jsonFiles to every file of folder folderRef whose name ends with ".json"
	end tell
	
	if (count of jsonFiles) is 0 then
		display dialog "No JSON files found in selected folder." buttons {"OK"} default button 1
		return
	end if
	
	log "Found " & (count of jsonFiles) & " JSON files to process"
	
	-- Process each JSON file
	repeat with jsonFile in jsonFiles
		log "Processing file: " & (name of jsonFile)
		processJSONFile(jsonFile)
	end repeat
	
	-- Show concise summary
	display dialog "Processing complete:" & return & return & Â
		"Created " & cueListCount & " cue lists" & return & Â
		"Created " & cueCount & " cues" & return & Â
		"Encountered " & errorCount & " errors" & return & return & Â
		"Check the Script Editor log for error details." buttons {"OK"} default button 1
end run

-- Process a single JSON file
on processJSONFile(jsonFile)
	try
		-- Get file name without extension for cue list name
		set fileName to name of jsonFile
		set cueListName to text 1 thru ((length of fileName) - 5) of fileName
		log "Creating cue list: " & cueListName
		
		-- Read and parse JSON file
		log("Reading file: " & name of jsonFile)
		set theFile to jsonFile as string
		set fileRef to open for access file theFile
		log("File opened: " & fileRef)
		set jsonContent to read fileRef
		log("File read: " & jsonContent)
		close access fileRef
		set cueData to my parseJSON(jsonContent)
		log("Parsed JSON: " & cueData)
		
		if (count of cueData) is 0 then
			error "No valid cue data found in file"
		end if
		
		log "Found " & (count of cueData) & " cues in file"
		
		-- Create cue list
		my createCueListAndSelect(cueListName)
		
		-- Skip first item (header) and process remaining items
		repeat with i from 2 to (count of cueData)
			set currentCue to item i of cueData
			log "Processing cue " & i & " of " & (count of cueData)
			my createCueFromData(currentCue)
		end repeat
		
	on error errMsg
		set errorCount to errorCount + 1
		set end of errorMessages to "Error in file " & fileName & ": " & errMsg
		log "Error processing file " & fileName & ": " & errMsg
	end try
end processJSONFile

-- Create a cue from JSON data
on createCueFromData(cueData)
	try
		-- Extract cue properties
		set cueNumber to my getUniqueCueNumber(cueData's numero)
		set cueName to cueData's nombre
		set cueType to cueData's tipo
		set cueDuration to cueData's duracion
		
		log "Creating cue " & cueNumber & " of type " & cueType
		
		-- Create notes from properties
		set cueNotes to "pie: " & cueData's pie & return & Â
			"accion: " & cueData's accion & return & Â
			"detalles: " & cueData's detalles
		
		-- Create appropriate cue type
		if cueType is "l" then
			my createLightCue(cueNumber, cueName, cueDuration, cueNotes)
		else if cueType is "a" then
			my createAudioCue(cueNumber, cueName, cueNotes)
		else if cueType is "f" then
			my createFadeCue(cueNumber, cueName, cueNotes)
		else
			my createMemoCue(cueNumber, cueName, cueNotes)
		end if
		
		set cueCount to cueCount + 1
		log "Successfully created cue " & cueNumber
		
	on error errMsg
		set errorCount to errorCount + 1
		set end of errorMessages to "Error creating cue " & cueNumber & ": " & errMsg
		log "Error creating cue " & cueNumber & ": " & errMsg
	end try
end createCueFromData

-- Create a cue list and select it
on createCueListAndSelect(theName)
	tell application id "com.figure53.QLab.5" to tell front workspace
		make type "cue list"
		set theCueList to last item of cue lists
		set the q name of theCueList to theName
		set selected to theCueList
	end tell
	set cueListCount to cueListCount + 1
end createCueListAndSelect

-- Create a light cue
on createLightCue(theNumber, theName, theDuration, theNote)
	tell application id "com.figure53.QLab.5" to tell front workspace
		make type "Light"
		set thecue to last item of (selected as list)
		set the q number of thecue to theNumber
		set the q name of thecue to theName
		set the notes of thecue to theNote
		set the duration of thecue to (theDuration as number)
	end tell
end createLightCue

-- Create an audio cue
on createAudioCue(theNumber, theName, theNote)
	tell application id "com.figure53.QLab.5" to tell front workspace
		make type "Audio"
		set thecue to last item of (selected as list)
		set the q number of thecue to theNumber
		set the q name of thecue to theName
		set the notes of thecue to theNote
	end tell
end createAudioCue

-- Create a fade cue
on createFadeCue(theNumber, theName, theNote)
	tell application id "com.figure53.QLab.5" to tell front workspace
		make type "Fade"
		set thecue to last item of (selected as list)
		set the q number of thecue to theNumber
		set the q name of thecue to theName
		set the notes of thecue to theNote
	end tell
end createFadeCue

-- Create a memo cue
on createMemoCue(theNumber, theName, theNote)
	tell application id "com.figure53.QLab.5" to tell front workspace
		make type "Memo"
		set thecue to last item of (selected as list)
		set the q number of thecue to theNumber
		set the q name of thecue to theName
		set the notes of thecue to theNote
	end tell
end createMemoCue

-- Parse JSON string into AppleScript record
on parseJSON(jsonString)
	try
		set parsedData to {}
		
		-- Find all objects between curly braces
		set startPos to 1
		set endPos to length of jsonString
		
		repeat while startPos ² endPos
			-- Find start of object
			set objStart to the offset of "{" in text startPos thru endPos of jsonString
			if objStart is 0 then exit repeat
			set objStart to objStart + startPos - 1
			
			-- Find end of object
			set objEnd to offset of "}" in text objStart thru endPos of jsonString
			if objEnd is 0 then exit repeat
			set objEnd to objEnd + objStart - 1
			
			-- Extract object content
			set objContent to text (objStart + 1) thru (objEnd - 1) of jsonString
			
			-- Create record for this object
			set currentObject to {}
			
			-- Extract key-value pairs
			set pairs to my splitString(objContent, ",")
			repeat with pair in pairs
				set pair to my trimWhitespace(pair)
				set colonPos to offset of ":" in pair
				if colonPos > 0 then
					set key to text 1 thru (colonPos - 1) of pair
					set value to text (colonPos + 1) thru -1 of pair
					
					-- Clean up key and value
					set key to my trimWhitespace(key)
					set value to my trimWhitespace(value)
					
					-- Remove quotes if present
					if key starts with "\"" then
						set key to text 2 thru -2 of key
					end if
					if value starts with "\"" then
						set value to text 2 thru -2 of value
					end if
					
					-- Add to record
					set end of currentObject to {key:key, value:value}
				end if
			end repeat
			
			set end of parsedData to currentObject
			set startPos to objEnd + 1
		end repeat
		
		return parsedData
		
	on error errMsg
		error "JSON parsing error: " & errMsg
	end try
end parseJSON

-- Helper function to trim whitespace
on trimWhitespace(theString)
	set startPos to 1
	set endPos to length of theString
	
	repeat while startPos ² endPos and character startPos of theString is " "
		set startPos to startPos + 1
	end repeat
	
	repeat while endPos ³ startPos and character endPos of theString is " "
		set endPos to endPos - 1
	end repeat
	
	return text startPos thru endPos of theString
end trimWhitespace

-- Split string by delimiter
on splitString(theString, theDelimiter)
	set AppleScript's text item delimiters to theDelimiter
	set theArray to every text item of theString
	set AppleScript's text item delimiters to ""
	return theArray
end splitString

-- Generate unique cue number
on getUniqueCueNumber(originalNumber)
	-- If original number is empty or invalid, generate a new one
	if originalNumber is "" or originalNumber is "#" then
		set originalNumber to (cueCount + 1) as string
	end if
	
	-- Check if number already exists
	tell application id "com.figure53.QLab.5" to tell front workspace
		try
			set existingCue to cue originalNumber
			-- If exists, append a suffix
			return originalNumber & "-" & (random number from 1000 to 9999)
		on error
			return originalNumber
		end try
	end tell
end getUniqueCueNumber
