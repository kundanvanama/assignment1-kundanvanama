#! /bin/bash

#exit if number of arguments are not 2
if [ $# -ne 2 ]; then
    echo "Error: Two arguments required.";
    echo "Usage: $0 <writefile> <writestr>";
    exit 1;
fi

writefile=$1;
writestr=$2;

dirname=$(dirname "$writefile");

if [ ! -d ${dirname} ]; then
    echo "Directory doesn't exist, creating it now"
    mkdir -p ${dirname};
    echo "Directory '${dirname}' created";
else
    echo "Directory '${dirname} already exists'"
fi

echo $writestr > $writefile;

# Check if the file was written successfully
if [ $? -ne 0 ]; then
    echo "Error: Could not write to file $writefile" >&2;
    exit 1;
fi

exit 0;
