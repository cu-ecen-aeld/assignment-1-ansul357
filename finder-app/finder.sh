#!/bin/sh
# finder.sh - Search for a string within a directory and its subdirectories

# Check if both arguments are provided
if [ $# -ne 2 ]; then
    echo "Error: Missing required arguments."
    echo "Usage: $0 <filesdir> <searchstr>"
    exit 1
fi

filesdir=$1
searchstr=$2

# Check if filesdir represents a valid directory
if [ ! -d "$filesdir" ]; then
    echo "Error: Directory '$filesdir' does not exist on the filesystem."
    exit 1
fi

# Count the total number of files in the directory and all subdirectories
# -type f ensures we only count regular files
X=$(find "$filesdir" -type f | wc -l)

# Count the total number of matching lines across all files
# grep -r searches recursively, and wc -l counts the matching lines
Y=$(grep -r "$searchstr" "$filesdir" 2>/dev/null | wc -l)

# Print the final result
echo "The number of files are $X and the number of matching lines are $Y"

exit 0
