#!/bin/bash

FILES="${INPUT_FILES}"

echo "[" > result.json

FIRST=true

for file in $FILES
do
    verilator --lint-only "$file" > /dev/null 2>&1

    if [ $? -eq 0 ]
    then
        STATUS="PASS"
    else
        STATUS="FAIL"
    fi

    if [ "$FIRST" = false ]
    then
        echo "," >> result.json
    fi

    echo "{\"file\":\"$file\",\"status\":\"$STATUS\"}" >> result.json

    FIRST=false
done

echo "]" >> result.json

JSON=$(tr -d '\n' < result.json)

echo "result=$JSON" >> "$GITHUB_OUTPUT"
