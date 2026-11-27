#!/bin/bash

# {
while read -r line; do
    # line: major_version and image_date_yyyymmdd
    # tag = {major_version}-{image_date_yyyymmdd}
    # tag_name major_version tag_date detailed_version
    index=0
    version_date=$(echo "${line}" | cut -f 1)
    major=13
    echo "${line}" 1>&2
    for e in $line; do
        if [ "${index}" -lt 2 ]; then
            printf "%s\t" "${e}"
        else
            if [[ "${e:0:3}" == "N/A"  ]]; then
                printf "N/A"
            else
                # get version info from docker image removing newline
                printf "%s" "$(docker run --rm "kkimurak/sameersbn-postgresql:${major}-${version_date}" apt show "postgresql-${major}" 2>/dev/null | grep "Version:" | cut -d " " -f 2 | tr --delete "\n")"
            fi
            if [[ "${major}" -ne 18 ]]; then
                printf "\t"
            fi
            major=$((major+1))
        fi
        index=$((index+1))
    done
    printf "\n"
done < versions_downloaded.tsv

# Test script to process output from docker images into a table
# I realized it would be better to iterate through the existing version table and perform replacements; I can also identify when "N/A" occurs.
# I found using `--format`—which I hadn't really made use of until now - to be quite interesting, so I’m noting it down here.
## docker images --format : golang format string
### {{split .Tag "-"}} : Split .Tag (e.g. 14-20261029) by specified character
### It will be a array-like string surrounded with [] (e.g. "[14 20261029]"), so remove parentheses using tr --delete
## sort -k2,2nr -k1
### descending sort by column 2, ascending by 1 column
### "docker images" command does not have sort option
### By printing major version and date by --format option,
### I can sort by date (desc) and major version in same date (asc)
# < <(docker images --format '{{.Repository}} {{split .Tag "-"}}' | grep "kkimurak/sameersbn-postgresql" | grep -v "latest" | tr --delete '[]' | cut -d " " -f 2,3 | sort -k2,2nr -k1)
# } | tee versions_detailed.tsv