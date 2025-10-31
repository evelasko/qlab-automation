tell application "Numbers"
	-- Get the active document
	set currentDoc to document 1
	
	-- Process each sheet
	tell currentDoc
		repeat with currentSheet in sheets
			-- Get the first table in the sheet
			set currentTable to table 1 of currentSheet
			
			-- Get the table title
			set tableTitle to title of currentTable
			
			-- Rename the sheet to match the table title
			set name of currentSheet to tableTitle
		end repeat
	end tell
end tell
