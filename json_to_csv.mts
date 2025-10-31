import { createObjectCsvWriter } from 'csv-writer';
import fs from 'fs';
import path from 'path';

// Ensure the csv directory exists
const csvDir = './csv';
if (!fs.existsSync(csvDir)) {
    fs.mkdirSync(csvDir);
}

// Get all JSON files from the data directory
const dataDir = './data';
const jsonFiles = fs.readdirSync(dataDir).filter(file => file.endsWith('.json'));

// Process each JSON file
for (const jsonFile of jsonFiles) {
    try {
        // Read JSON file
        const jsonData = JSON.parse(fs.readFileSync(path.join(dataDir, jsonFile), 'utf8'));
        
        // Skip if the data is not an array
        if (!Array.isArray(jsonData)) {
            console.log(`Skipping ${jsonFile}: Data is not an array`);
            continue;
        }

        // If array is empty, skip
        if (jsonData.length === 0) {
            console.log(`Skipping ${jsonFile}: Array is empty`);
            continue;
        }

        // Get headers from the first object
        const headers = Object.keys(jsonData[0]).map(key => ({
            id: key,
            title: key
        }));

        // Create CSV writer
        const csvWriter = createObjectCsvWriter({
            path: path.join(csvDir, jsonFile.replace('.json', '.csv')),
            header: headers
        });

        // Write the CSV file
        await csvWriter.writeRecords(jsonData);
        console.log(`Successfully converted ${jsonFile} to CSV`);

    } catch (error) {
        console.error(`Error processing ${jsonFile}:`, error as Error);
    }
}

console.log('Conversion process completed!');
