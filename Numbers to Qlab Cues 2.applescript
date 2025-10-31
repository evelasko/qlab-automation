global wasRecursive
global cueCount
global cueListCount
set cueCount to 0
set cueListCount to 0
set wasRecursive to false

-- limpia/elimina todas las cues de todas las listas del workspace que estŽ activo:
tell application id "com.figure53.QLab.5" to tell front workspace to delete every cue of every cue list
tell application id "com.figure53.QLab.5" to tell front workspace to delete every cue list

tell application "Numbers" to tell front document
	repeat with theSheet in sheets
		set theSheetName to name of theSheet
		-- crea una cuelist en qlab por cada tabla que te encuentres,
		-- asigna el nombre de la hoja al nombre de la cuelist,
		-- y selecciona la cuelist reciŽn creada para a–adir cues
		my createCueListAndSelect(theSheetName)
		
		-- si la hoja no tiene tablas muestra una alerta y salta a la siguiente hoja
		if (count of tables of theSheet) is 0 then
			exit repeat
		end if
		
		repeat with theTable in tables of theSheet
			tell theTable
				-- recorre todas las filas de la tabla
				set allRows to every row
				repeat with r from 1 to count of allRows
					-- el siguiente repeat se ejecutar‡ 1 vez solo si la fila NO es la primera
					repeat 1 times
						-- salta la primera fila:
						if r is 1 then exit repeat
						
						-- recorre todas las celdas de la fila
						set allCells to every cell in (item r of allRows)
						
						-- asigna valores a las variables
						set cueNumber to (value of (item 1 of allCells) as string) & "-" & theSheetName
						set cueType to value of (item 7 of allCells) as string
						set cueName to value of (item 2 of allCells) as string
						set cueTriggerData to value of (item 3 of allCells) as string
						set cueAction to value of (item 4 of allCells) as string
						set cueInfo to value of (item 6 of allCells) as string
						
						-- duraci—n de la cue, si no hay nada se pone a 0
						try
							set cueDuration to value of (item 5 of allCells) as number
						on error
							set cueDuration to 0
						end try
						
						-- si el valor del pie es numŽrico se asigna a cueWait
						-- try
						-- 	set cueWait to value of (item 4 of allCells) as number
						-- on error
						-- 	set cueWait to missing value
						-- end try
						
						-- combina varios valores para introducir en las notas de las cues,
						-- si el valor del wait no existe, asumimos que es texto por tanto
						-- se a–ade a las notas de la cue
-- 						if cueWait is not missing value then
-- 							set cueNote to cueTriggerData & " Ñ> " & cueAction & "

-- " & cueInfo
						-- else
							set cueNote to cueTriggerData & " Ñ> " & cueAction & "

" & cueInfo
						-- end if
						
						-- crea las cues segœn el tipo de cue
						if cueType is "a" then
							my createAudioCue(cueNumber, cueName, 0, cueNote)
						else if cueType is "l" then
							my createLightCue(cueNumber, cueName, cueDuration, 0, cueNote)
						else if cueType is "G" then
							my createGroupCue(cueName)
						else
							my createMemoCue(cueName, cueNote)
						end if
					end repeat
				end repeat
			end tell
		end repeat
	end repeat
	display dialog "Se han creado " & cueCount & " cues y " & cueListCount & " listas." buttons {"OK"} default button 1
end tell

-- ============================================================
--                 CUSTOM FUNCTIONS
-- ============================================================

on createMemoCue(theName, theNote)
	tell application id "com.figure53.QLab.5" to tell front workspace
		make type "Memo"
		set thecue to last item of (selected as list)
		set the q name of thecue to theName
		set the notes of thecue to theNote
	end tell
	set cueCount to cueCount + 1
end createMemoCue

-- ============================================================

on createCueListAndSelect(theName)
	tell application id "com.figure53.QLab.5" to tell front workspace
		make type "cue list"
		set theCueList to last item of cue lists
		set the q name of theCueList to theName
		set selected to theCueList
	end tell
	set cueListCount to cueListCount + 1
end createCueListAndSelect

-- ============================================================

on createAudioCue(theNumber, theName, theWait, theNote)
	tell application id "com.figure53.QLab.5" to tell front workspace
		make type "Audio"
		set thecue to last item of (selected as list)
		set the q number of thecue to theNumber
		set the q name of thecue to theName
		set the notes of thecue to theNote
		if theWait is not missing value then
			set the pre wait of thecue to theWait
		end if
	end tell
	set cueCount to cueCount + 1
end createAudioCue

-- ============================================================

on createLightCue(theNumber, theName, theDuration, theWait, theNote)
	tell application id "com.figure53.QLab.5" to tell front workspace
		make type "Light"
		set thecue to last item of (selected as list)
		set the q number of thecue to theNumber
		set the q name of thecue to theName
		set the notes of thecue to theNote
		set the duration of thecue to (theDuration as number)
		if theWait is not missing value then
			set the pre wait of thecue to theWait
		end if
	end tell
	set cueCount to cueCount + 1
end createLightCue

-- ============================================================

on createGroupCue(theName)
	tell application id "com.figure53.QLab.5" to tell front workspace
		make type "Group"
		set thecue to last item of (selected as list)
		set the q name of thecue to theName
	end tell
	set cueCount to cueCount + 1
end createGroupCue

-- ############################################################

on createSubtitleText(theSub, theNote, theNumber, theDur, isRecursive)
	tell application id "com.figure53.QLab.5" to tell front workspace
		make type "Text"
		set thecue to last item of (selected as list)
		set the text of thecue to theSub
		set the q number of thecue to "S-" & theNumber
		set the notes of thecue to theNote
		set the fill stage of thecue to false
		if theDur is not "missing value" then
			set the duration of thecue to (theDur as number)
		end if
		if isRecursive is true then
			set the continue mode of thecue to auto_follow
			set the pre wait of thecue to 0.5
		end if
		
		if wasRecursive is true then
			set the pre wait of thecue to 0.5
		end if
		set theFormat to {fontFamily:"SF Pro Display", fontSize:64, fontStyle:"Regular"}
		set the text format of thecue to theFormat
	end tell
end createSubtitleText

--#############################################################

on createTitleText(theTitle, theNote, theNumber, isRecursive)
	tell application id "com.figure53.QLab.5" to tell front workspace
		make type "Text"
		set thecue to last item of (selected as list)
		set the text of thecue to theTitle
		set the q number of thecue to "T-" & theNumber
		set the notes of thecue to theNote
		set the fill stage of thecue to false
		set the duration of thecue to 6
		if isRecursive is true then
			set the continue mode of thecue to auto_follow
		end if
		set theFormat to {fontFamily:"SF Pro Display", fontSize:100, fontStyle:"Black"}
		set the text format of thecue to theFormat
	end tell
end createTitleText

--##############################################################

on createVideo(theFile, theNote, theNumber, isRecursive)
	tell application id "com.figure53.QLab.5" to tell front workspace
		if (theNumber as string) is "1740" then
			
			make type "Video"
			set theInitCue to last item of (selected as list)
			set the file target of theInitCue to POSIX file "/Users/potter/Workbench/Montse23/media/whale-init.mp4"
			set the continue mode of theInitCue to auto_follow
			set the q number of theInitCue to "V-" & (theNumber as string) & "-INIT"
			
			make type "Video"
			set theEyeCue to last item of (selected as list)
			set the file target of theEyeCue to POSIX file "/Users/potter/Workbench/Montse23/media/whale-eye.mp4"
			set the slice markers of theEyeCue to {{time:56.999996185303, playCount:1}}
			set the last slice infinite loop of theEyeCue to true
			set the continue mode of theEyeCue to auto_continue
			set the layer of theEyeCue to 0
			set the q number of theEyeCue to "V-" & (theNumber as string) & "-EYE"
			
			make type "Video"
			set theParticleCue to last item of (selected as list)
			set the file target of theParticleCue to POSIX file "/Users/potter/Workbench/Montse23/media/whale-particles.mp4"
			set the layer of theParticleCue to 1
			set the blend mode of theParticleCue to "Screen"
			set the q number of theParticleCue to "V-" & (theNumber as string) & "-PAR"
			
			make type "Fade"
			set theFadeCue to last item of (selected as list)
			set the stop target when done of theFadeCue to true
			set the do opacity of theFadeCue to true
			set the opacity of theFadeCue to 0
			set the cue target of theFadeCue to theEyeCue
			set the q number of theFadeCue to "F-" & (theNumber as string) & "-EYE"
			set the duration of theFadeCue to 3
			set the continue mode of theFadeCue to auto_continue
			
			make type "Fade"
			set theFadeCue to last item of (selected as list)
			set the stop target when done of theFadeCue to true
			set the do opacity of theFadeCue to true
			set the opacity of theFadeCue to 0
			set the cue target of theFadeCue to theParticleCue
			set the duration of theFadeCue to 3
			set the q number of theFadeCue to "F-" & (theNumber as string) & "-PAR"
			
		else if (theNumber as string) is "2780" then
			-- video sastre -------------------------------------------------------------
			make type "Video"
			set thecue to last item of (selected as list)
			set the q number of thecue to "V-" & theNumber
			set the notes of thecue to theNote
			set the file target of thecue to POSIX file theFile
			set the hold at end of thecue to true
			
			make type "Fade"
			set theFadeCue to last item of (selected as list)
			set the stop target when done of theFadeCue to true
			set the do opacity of theFadeCue to true
			set the opacity of theFadeCue to 0
			set the duration of theFadeCue to 3
			
		else if (theNumber as string) is "3070" or (theNumber as string) is "3090" then
			-- video signos -------------------------------------------------------------
		else
			make type "Video"
			set thecue to last item of (selected as list)
			set the q number of thecue to "V-" & theNumber
			set the notes of thecue to theNote
			set the file target of thecue to POSIX file theFile
			if isRecursive is true then
				set the continue mode of thecue to auto_follow
			end if
		end if
	end tell
end createVideo

--#############################################################

on createWhaleText(theSub, theNote, theNumber, theDur, isRecursive)
	tell application id "com.figure53.QLab.5" to tell front workspace
		
		set theTextCueNumber to "TXT-" & theNumber
		set waitToStop to round ((count of theSub) * 0.2 + (theDur / 4)) rounding up
		
		make type "Script"
		set theScriptCue to last item of (selected as list)
		set the q name of theScriptCue to theSub & "------------------------"
		set the q number of theScriptCue to "SRC-" & theNumber
		set the notes of theScriptCue to theNote
		set the script source of theScriptCue to "tell application id \"com.figure53.QLab.5\" to tell front workspace
	set theTextCue to cue \"" & theTextCueNumber & "\"
	set thetext to \"" & theSub & "\"
	set the live text of theTextCue to \" \"
	repeat with i from 1 to number of characters in thetext
		set the live text of theTextCue to text 1 thru i of thetext
		delay (random number from 0.0 to 0.25)
	end repeat
end tell"
		
		set the continue mode of theScriptCue to auto_continue
		
		make type "Text"
		set theTextCue to last item of (selected as list)
		set the text of theTextCue to " "
		set the q number of theTextCue to theTextCueNumber
		set the fill stage of theTextCue to false
		set the continue mode of theTextCue to auto_continue
		
		make type "Stop"
		set theStopCue to last item of (selected as list)
		set the q number of theStopCue to "X-" & theNumber
		set the cue target of theStopCue to theTextCue
		set the pre wait of theStopCue to waitToStop
		if isRecursive is true then
			set the continue mode of theStopCue to auto_follow
			set the post wait of theStopCue to 0.2
		end if
		
		set theFormat to {fontFamily:"SF Pro Display", fontSize:64, fontStyle:"Regular", rgbaColor:{red:100, green:100, blue:0, alpha:100}}
		set the live text alignment of theTextCue to "left"
		set the text format of theTextCue to theFormat
		set the translation y of theTextCue to 300
		
	end tell
end createWhaleText

