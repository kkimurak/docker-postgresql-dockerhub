#!/bin/bash

set -Cu

# cut -f 1 < versions.txt | while read -r tag_date; do
#     for major in {15..19}; do
#         echo "== ${major}-${tag_date}"
#         docker pull "${major}-${tag_date}" # sometimes fail e.g. irregular update on 20250518 only provides v15.x, v16.x and 17.x
#     done
# done

# docker images \
#     | grep kkimurak/sameersbn-postgresql \
#     | cut -d " "  -f 1 \
#     | while read -r image_name; \
#     do
#         { printf "%s,%s\n" "${image_name#*:}" "$(docker run --rm ${image_name} ldd --version | head -n 1)"; } \
#         | tee -a glibc_versions.txt; \
#     done
# can get ldd version string like below :
#   18-20260709,ldd (Ubuntu GLIBC 2.39-0ubuntu8.7) 2.39
#   {kkimurak/sameersbn-postgresql image_tag},ldd (Ubuntu GLIBC {GLIBC_DISTRO_VERSION}) {GLIBC_VERSION}

{
echo "tag 14 15 16 17 18"
echo "--- -- -- -- -- --"
cut -f 1 < versions.txt | while read -r tag_date;
do
    printf "%s " "${tag_date}"
    versions=$(grep "$tag_date" glibc_versions.txt);
    pre_version=
    for major in {15..19};
    do
        line=$(echo "${versions}" | grep "${major}")
        if [ "${line}" = "" ]; then
            printf " (N/A)"
        else
            glibc_version_in_line=${line/*GLIBC /"("}
            if [ "${pre_version}" = "${glibc_version_in_line}" ]; then
                printf "<- "
            else
                printf "%s " "${glibc_version_in_line}"
            fi
            pre_version="${glibc_version_in_line}"
        fi
    done
    printf "\n"
done
} | column -t -o " | "