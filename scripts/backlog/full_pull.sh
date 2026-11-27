#!/bin/bash
downloads=0
while read -r line; do
    echo "= ${line}"
    rev_date="$(echo "${line}" | cut -f 1)"
    pull_targets=
    for e in ${line}; do
        if [ "${e:0:3}" = "N/A" ]; then
            # echo "non available. skipping..."
            :
        elif [ "${#e}" = 8 ]; then
            # echo "this is date. skipping..."
            :
        else
            major=${e%.*}
            pull_targets="${pull_targets} kkimurak/sameersbn-postgresql:${major}-${rev_date}"
            docker pull "kkimurak/sameersbn-postgresql:${major}-${rev_date}"
            downloads=$((downloads+1))
        fi
    done
    echo "pulled ${pull_targets}"
    if [ "${downloads}" -gt 80 ]; then
        echo "downloads > 80. quitting.."
        break;
    fi
done < <(cat versions.tsv | cut --complement -f 2)
echo "downloaded ${downloads} images in total"