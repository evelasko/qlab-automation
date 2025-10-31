# QLab Automation Toolkit

A comprehensive collection of AppleScript and TypeScript utilities for automating show control workflows in **QLab 5**, a professional show control application for live performances. This toolkit provides scripts for cue creation, data format conversion, lighting automation, and various show operation utilities.

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Project Structure](#project-structure)
- [Usage](#usage)
- [Scripts Reference](#scripts-reference)
- [Data Formats](#data-formats)
- [Contributing](#contributing)

## 🎯 Overview

This project streamlines the process of creating and managing show cues in QLab 5 through automation. It supports multiple data formats (CSV, JSON, Numbers) and provides utilities for:

- **Bulk cue creation** from structured data files
- **Format conversion** between CSV, JSON, and Numbers formats
- **Lighting automation** with strobe effects, easing functions, and group controls
- **Cue management** with automated numbering, notes, and metadata

The toolkit is particularly useful for theatrical productions, live performances, and any show requiring precise cue timing and lighting control.

## ✨ Features

### Core Functionality

- **Multi-format Support**: Import cues from CSV, JSON, or Numbers spreadsheets
- **Bulk Cue Creation**: Automatically generate hundreds of cues from structured data
- **Cue Type Support**: Creates Audio, Light, Video, Memo, Group, Fade, Text, and Script cues
- **Automated Metadata**: Populates cue numbers, names, notes, durations, and pre-waits
- **Cue List Organization**: Automatically creates and organizes cue lists from data files

### Lighting Automation

- **Strobe Effects**: Control single groups or multiple fixture groups with configurable patterns
- **Easing Functions**: Smooth transitions using quadratic easing algorithms
- **Random Flash Patterns**: Generate randomized lighting sequences with duration control
- **Group Controls**: Apply commands to selected cues or specific fixture groups

### Data Management

- **Format Conversion**: Seamlessly convert between CSV, JSON, and Numbers formats
- **Batch Processing**: Process multiple files in a single operation
- **Error Handling**: Comprehensive error tracking and logging
- **Data Validation**: Validates cue data before creation

## 🔧 Prerequisites

- **macOS** (required for AppleScript execution)
- **QLab 5** ([Figure 53](https://figure53.com/qlab/)) installed and licensed
- **Numbers.app** (for Numbers-based workflows)
- **Node.js** (for TypeScript/JavaScript scripts)
  - Node.js v14 or higher
- **npm** or **yarn** package manager

## 📦 Installation

1. **Clone the repository**:

   ```bash
   git clone <repository-url>
   cd Qlab
   ```

2. **Install Node.js dependencies**:

   ```bash
   npm install
   ```

3. **Ensure QLab 5 is installed**:
   - Download from [Figure 53](https://figure53.com/qlab/)
   - Ensure it's properly licensed and configured

4. **Grant necessary permissions**:
   - AppleScript scripts require accessibility permissions
   - Go to System Preferences → Security & Privacy → Privacy → Accessibility
   - Add Script Editor and Terminal/your IDE to the allowed list

## 📁 Project Structure

```tree
Qlab/
├── data/                          # Data files directory
│   ├── csv/                      # CSV cue data files
│   ├── json/                     # JSON cue data files
│   └── numbers/                  # Numbers spreadsheet files
├── playground/                   # QLab workspace playground files
├── scripts/                      # Additional utility scripts
├── node_modules/                 # Node.js dependencies
│
├── Core Scripts
│   ├── Numbers to Qlab Cues 2.applescript    # Main Numbers → QLab converter
│   ├── Numbers to Qlab Cues.applescript      # Alternative Numbers converter
│   ├── JSON to Qlab Cues.applescript          # JSON → QLab converter
│   ├── csv_to_numbers.applescript            # CSV → Numbers converter
│   └── create_cue.mts                        # TypeScript cue creator
│
├── Utility Scripts
│   ├── addLightCommandToSelectedCues.applescript
│   ├── continuousGroupStrobe.applescript
│   ├── easeToTop.applescript
│   ├── flashlightAny.applescript
│   ├── strobeSingleGroup.applescript
│   ├── strobeFixtureGroups.applescript
│   ├── randomLocGroup.applescript
│   └── argumentor.applescript
│
├── Configuration
│   ├── package.json              # Node.js dependencies
│   └── tsconfig.json             # TypeScript configuration
│
└── README.md                     # This file
```

## 🚀 Usage

### Creating Cues from Numbers

1. **Prepare your Numbers spreadsheet** with the following column structure:
   - Column 1: Cue Number
   - Column 2: Cue Name
   - Column 3: Trigger Data (Pie)
   - Column 4: Action
   - Column 5: Duration (numeric)
   - Column 6: Details/Info
   - Column 7: Cue Type (`a` = Audio, `l` = Light, `G` = Group, blank = Memo)

2. **Open the Numbers document** in Numbers.app

3. **Open QLab 5** and ensure a workspace is active

4. **Run the script**:

   ```bash
   osascript "Numbers to Qlab Cues 2.applescript"
   ```

   Or open in Script Editor and click Run

5. The script will:
   - Clear existing cues in the workspace
   - Create cue lists based on sheet names
   - Generate cues from each table row (skipping headers)
   - Display a summary dialog with cue and list counts

### Creating Cues from JSON

1. **Prepare JSON files** in the `data/json/` directory with the following structure:

   ```json
   [
     {
       "numero": "1.1",
       "nombre": "cue name",
       "pie": "trigger data",
       "accion": "action description",
       "duracion": 3,
       "detalles": "additional details",
       "tipo": "l"
     }
   ]
   ```

2. **Run the script**:

   ```bash
   osascript "JSON to Qlab Cues.applescript"
   ```

3. **Select the folder** containing your JSON files when prompted

4. The script processes all JSON files and creates:
   - One cue list per JSON file (named after the file)
   - All cues from the JSON data with proper metadata

### Converting CSV to Numbers

1. **Place CSV files** in the `data/csv/` directory

2. **Run the converter**:

   ```bash
   osascript csv_to_numbers.applescript
   ```

3. A new Numbers document will be created with:
   - One sheet per CSV file
   - All data properly imported and formatted
   - Auto-fitted column widths

### TypeScript Cue Creation

Use the TypeScript interface for programmatic cue creation:

```typescript
import { runAppleScript } from "run-applescript";

// Create a memo cue
await runAppleScript(`
  tell application id "com.figure53.QLab.5" to tell front workspace
    make type "Memo"
    set thecue to last item of (selected as list)
    set the q name of thecue to "Cue Name"
    set the notes of thecue to "Cue Notes"
  end tell
`);
```

## 📚 Scripts Reference

### Core Conversion Scripts

#### `Numbers to Qlab Cues 2.applescript`

**Purpose**: Primary script for converting Numbers spreadsheets to QLab cues.

**Features**:

- Creates cue lists from spreadsheet sheets
- Supports multiple tables per sheet
- Creates Audio, Light, Group, and Memo cues
- Generates formatted notes combining trigger data, action, and details
- Handles duration values with error checking
- Provides comprehensive cue creation functions

**Cue Types Supported**:

- `a` - Audio cue
- `l` - Light cue (with duration)
- `G` - Group cue
- (blank/other) - Memo cue

#### `JSON to Qlab Cues.applescript`

**Purpose**: Batch processes JSON files to create QLab cues.

**Features**:

- Processes multiple JSON files in a folder
- Creates one cue list per JSON file
- Error handling with detailed logging
- Progress tracking and summary reporting
- Validates JSON structure before processing

#### `csv_to_numbers.applescript`

**Purpose**: Converts CSV files to Numbers spreadsheets.

**Features**:

- Batch processes all CSV files in a directory
- Creates one sheet per CSV file
- Auto-fits column widths
- Handles quoted values properly
- Saves output to desktop

### Lighting Control Scripts

#### `strobeSingleGroup.applescript`

**Purpose**: Strobes a single lighting group with configurable on/off timing.

**Usage**: Modify the group name and duration in the script before running.

#### `strobeFixtureGroups.applescript`

**Purpose**: Strobes multiple fixture groups in a cycling pattern.

**Features**:

- Alternates between two fixture groups (A and B)
- Random delay between flashes (0.3-0.5 seconds)
- Duration-controlled execution

#### `continuousGroupStrobe.applescript`

**Purpose**: Continuous strobing of a single group for a specified duration.

**Features**:

- Configurable strobe on/off intervals
- Time-based duration control (13 seconds default)

#### `flashlightAny.applescript`

**Purpose**: Random flash pattern generator for any list of fixtures.

**Functions**:

- `flashAnyItem(itemList, duration, waitOn, waitOff)`: Flashes random fixtures from a list
- `flashLight(fixture, delay)`: Flashes a single fixture

#### `addLightCommandToSelectedCues.applescript`

**Purpose**: Adds light commands to all selected cues.

**Features**:

- Applies setLight command to multiple cues at once
- Configured for Y-axis value of 0 (can be modified)

### Utility Scripts

#### `easeToTop.applescript`

**Purpose**: Smooth easing transition to maximum brightness using quadratic easing.

**Functions**:

- `easeToMax(fixture, duration)`: Eases a fixture to 100% over specified duration
- `quadEase(x)`: Quadratic easing function

#### `create_cue.mts`

**Purpose**: TypeScript module for programmatic cue creation via Node.js.

**Usage**:

```bash
npx tsx create_cue.mts
```

#### `argumentor.applescript`

**Purpose**: Utility for passing arguments to AppleScript handlers.

## 📊 Data Formats

### Numbers Spreadsheet Format

Required columns (in order):

1. **Cue Number**: Identifier for the cue (e.g., "1.1", "2.3")
2. **Cue Name**: Display name for the cue
3. **Trigger Data (Pie)**: Timing or trigger information
4. **Action**: Description of the action performed
5. **Duration**: Numeric duration value (in seconds)
6. **Details**: Additional information or notes
7. **Cue Type**: Single character (`a`, `l`, `G`, or blank)

### JSON Format

```json
{
  "numero": "string",      // Cue number
  "nombre": "string",      // Cue name
  "pie": "string",         // Trigger data
  "accion": "string",       // Action description
  "duracion": number,      // Duration in seconds
  "detalles": "string",     // Additional details
  "tipo": "string"          // Cue type: "a", "l", "f", or other
}
```

### CSV Format

Standard comma-separated values matching the Numbers column structure. Files should be UTF-8 encoded.

## 🛠️ Development

### TypeScript Setup

The project uses TypeScript with the following configuration:

- Target: ES2017
- Module: ESNext
- Strict mode enabled
- Supports `.mts` files for modern TypeScript modules

### Dependencies

- **csv-writer**: For CSV file generation
- **run-applescript**: For executing AppleScript from Node.js/TypeScript
- **@types/node**: TypeScript definitions for Node.js

### Adding New Scripts

1. Create your AppleScript file with `.applescript` extension
2. For TypeScript utilities, use `.mts` extension
3. Document your script's purpose and usage in this README
4. Test with QLab 5 before committing

## ⚠️ Important Notes

- **QLab Version**: Scripts are designed for QLab 5. Compatibility with QLab 4 may require modifications.
- **Permissions**: AppleScript execution requires accessibility permissions on macOS.
- **Workspace**: Always ensure a QLab workspace is open before running conversion scripts.
- **Backup**: Conversion scripts may clear existing cues. Always backup your QLab workspace before running.
- **Data Format**: Ensure your source data matches the expected format exactly to avoid errors.

## 🐛 Troubleshooting

### Scripts Not Running

- Check System Preferences → Security & Privacy → Accessibility permissions
- Ensure QLab 5 is running and a workspace is open
- Verify script syntax in Script Editor

### Cues Not Creating

- Verify data format matches expected structure
- Check Script Editor Event Log for error messages
- Ensure QLab workspace is not locked or read-only

### Format Conversion Issues

- Verify source file encoding (should be UTF-8)
- Check for special characters that might break parsing
- Ensure CSV files use standard comma delimiters

## 📝 License

ISC License

## 👤 Author

Created for theatrical and live performance show control automation.

---

**Note**: This toolkit is designed for use with QLab 5 by Figure 53. For QLab support and licensing, visit [figure53.com](https://figure53.com/).
