import { runAppleScript } from "run-applescript";

const args = process.argv;
console.log(args);

async function main () {
	console.log("running")
  const result = await runAppleScript(`
    tell application id "com.figure53.QLab.5" to tell front workspace
		make type "Memo"
		set thecue to last item of (selected as list)
		set the q name of thecue to "theName"
		set the notes of thecue to "theNote"
		log "created a cue"
	end tell
  `);
  console.log(result);
}

main();