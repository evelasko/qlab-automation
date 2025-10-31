tell application "Numbers"
	activate
	
	-- Create a new document
	make new document
	
	-- Get the first document
	set theDoc to the first document
	
	-- Get the CSV folder path
	set csvFolder to (path to home folder as text) & "Developer:Scripts:Qlab:csv:"
	
	-- Get all CSV files in the folder
	set csvFiles to list folder csvFolder with invisible items
	
	-- Process each CSV file
	repeat with csvFile in csvFiles
		if csvFile ends with ".csv" then
			-- Get the file name without extension for the sheet name
			set sheetName to text 1 through ((length of csvFile) - 4) of csvFile
			
			-- Create a new sheet with the file name
			make new sheet at the end of sheets of theDoc with properties {name:sheetName}
			
			-- Get the newly created sheet
			set theSheet to the last sheet of theDoc
			
			-- Get the first table of the sheet
			set theTable to the first table of theSheet
			
			-- Read the CSV file
			set csvPath to csvFolder & csvFile
			set csvContent to read file csvPath
			
			-- Split the content into rows
			set AppleScript's text item delimiters to return
			set rows to text items of csvContent
			
			-- Process each row
			repeat with i from 1 to count of rows
				set currentRow to item i of rows
				
				-- Split the row into cells
				set AppleScript's text item delimiters to ","
				set cells to text items of currentRow
				
				-- Add cells to the table
				repeat with j from 1 to count of cells
					set cellValue to item j of cells
					-- Remove quotes if present
					if cellValue starts with "\"" and cellValue ends with "\"" then
						set cellValue to text 2 through ((length of cellValue) - 1) of cellValue
					end if
					set value of cell j of row i of theTable to cellValue
				end repeat
			end repeat
			
			-- Auto-fit the columns
			autofit column width of theTable
		end if
	end repeat
	
	-- Save the document
	set docName to "CSV_Data_" & (current date)
	set savePath to (path to desktop folder as text) & docName & ".numbers"
	save theDoc as file savePath
end tell
