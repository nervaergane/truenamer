# truenamer
Truenamer is a simple tool to save time when you need to systematically rewrite fragments of file names that are expected and consistent.
My original use case was tweaking language ISO in bulk to have the relevant language names instead, e.g. to get monolingual .srt files from a CAT tool ready to use.

------------------------------

USING THE TOOL
Truenamer consists of two files, a PowerShell .ps1 script which carries the logic and a .bat file which triggers the script, for simplicity.
1. Copy the files Truenamer.ps1 and Truenamer.bat into the folder containing the files you want to rename.
2. Double click on Truenamer.bat

------------------------------

NOTE: The tool is exclusively checking for text that follows a hyphen (-) or an underscore (_) and it won't rename the mapped text otherwise. To change this, you'll need to edit the condition in Truenamer.ps1:

    if ($_.BaseName -match "[-_]$code$") {[…]}

You will also need to change the contents of this condition if you don't want an underscore preceding the new name by default!
