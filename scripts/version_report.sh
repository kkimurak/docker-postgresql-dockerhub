#!/usr/bin/env bash

BUILD_DATE=$(date +%Y%m%d)
# report versions
{
    # show build date, base image, then each actual versions
    printf "%s\t%s\t" "${BUILD_DATE}" "$(head -n1 Dockerfile | cut -d " " -f 2)"
    docker images --format "{{.Repository}}:{{.Tag}}" | grep -e "kkimurak/sameersbn-postgresql" | grep -e "${BUILD_DATE}" | sort -r | while read -r image; do
        # ${image} is like kkimurak/sameersbn-postgresql:15-yyyymmdd
        # get major version by shell substr
        tag=${image#*:}
        major="${tag:0:2}"
        printf "%s\t" "$(docker run --rm "${image}" apt show "postgresql-${major}" 2>/dev/null | grep "Version:" | cut -d " " -f 2 | tr --delete "\n")"
    done
    printf "\n"
} | column -t -o " | "