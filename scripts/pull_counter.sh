#!/usr/bin/bash

# fetch dockerhub pull count via api and append to result tsv file

case "$(uname)" in
    "Linux")
        ## linux, WSL on windows. (May work but) not tested on macos 
        pull_count=$(curl -s https://hub.docker.com/v2/repositories/kkimurak/sameersbn-postgresql | jq '.pull_count')
        ;;
    *)
        printf "not supported" >&2
        exit 1
        ;;
esac

# print as tab-separated string 
## field 1: original datetime string
## field 2: formula for MS-Office Excel, LibreOffice Calc and so on - convert iso-8601 sec-precision datetime string to internal timestamp
## field 3: pull count
printf "%s\t=DATEVALUE(LEFT(OFFSET(INDIRECT(ADDRESS(ROW(), COLUMN())), 0, -1),10))+TIMEVALUE(MID(OFFSET(INDIRECT(ADDRESS(ROW(), COLUMN())), 0, -1),12,8))\t%s\n" "$(date --iso-8601=seconds)" "${pull_count}" | tee -a pull_counts.tsv
