#!/bin/sh
# writer.sh - Write a string to a file, creating directories if needed

# Check if both arguments are provided
if [ $# -ne 2 ]; then
    echo "Error: Missing required arguments."
    echo "Usage: $0 <writefile> <writestr>"
    exit 1
fi

writefile=$1
writestr=$2

# Extract the directory path from the full file path
# (e.g., /tmp/aesd/assignment1/sample.txt -> /tmp/aesd/assignment1)
writedir=$(dirname "$writefile")

# Create the directory path if it doesn't exist
# -p ensures parents are created and no error is thrown if it already exists
mkdir -p "$writedir"

# Write the string to the file, overwriting any existing content
echo "$writestr" > "$writefile"

# Check if the file creation/writing was successful
if [ $? -ne 0 ]; then
    echo "Error: File '$writefile' could not be created or written to."
    exit 1
fi

exit 0
