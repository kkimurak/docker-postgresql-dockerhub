## major notes

- 2026-12-17: Today's first build set are overwritten as fix for high severity vulnerability [CVE-2026-150246](https://scout.docker.com/vulnerabilities/id/CVE-2026-150246) not installed (fixed version of shadow 1:4.13+dfsg1-4ubuntu3.4, installed `1:4.13+dfsg1-4ubuntu3.2`).  
  Use date-tagged image `:{major}-20261217.1`, re-pull your version-tagged image or specify image hash if needed.  
  Here are image hashes for old images (with tag `{major}-20261217`):
  - 19-20261217, sha256:7ef0c9acf6abfdcc4e09aec92c450272d7610e2395264cd691357a01bcda5920
  - 18-20261217, sha256:186b071daff67f236c9d022dc3b20874bec5ca72b766bdd810c7a598b2c8f2c5
  - 17-20261217, sha256:1592f3658429547db37ea74d72719876dd435f94cde549ef2c42567a09fa3d2c
  - 16-20261217, sha256:cfa953ca66bcc2c04b5d91d523b29ad0876b4304aac7b9c41140fac58b2481a8
  - 15-20261217, sha256:bbf67fb9a5b9f8859a579c4090d1089d0aaac6734d814c0c377913734773bdd5

  And here are image hashes for updated images (with tag `{major}-20261217.1`):
  - 19-20261217.1, sha256:a8ec92050aff19d3098eaba99a6a3d5370ef97dba6f87b2fa780a3e5765b2ac9
  - 18-20261217.1, sha256:f16f7d6c701a9990350281ad69dff35d77e64cf7fc21c83628d13c5f48c52b84
  - 17-20261217.1, sha256:11142508ea2d6a80a4f5e9032d33402d5a6977e743e70be5d644b3c55e52730b
  - 16-20261217.1, sha256:dd477bdb06578db273a74aef01620533c8c9dac7596615db726bd96c67dac6ae
  - 15-20261217.1, sha256:dbccb3fe84498e2b3cb64dda7d6fe077e11b7b9fa676a0339585a92511bc583a
- 2026-10-29: Preparing to update the vesion table to contain full version like `18.6-1.pgdg24.04+2` instead of `18.6-1`. pulling all images...
- 2026-08-17: 18.6, 17.11, 16.15, 15.19 and 14.24 will be released on next regular release (planned: 2026-08-20).  
  Note that 18.5 is not shipped due to regression on upstream. See [release news](https://www.postgresql.org/about/news/postgresql-186-1711-1615-1519-1424-and-19-beta-3-released-3365/)
- 2026-06-04: Introduced following change:
  - Fix typo in README (missing trailing "S" of `PG_ENABLE_CHECKSUMS`) ([kkimurak/docker-postgresql#22](https://github.com/kkimurak/docker-postgresql/pull/22))  
- 2026-04-16: Introduced following change:
  - Redirect output of pg_ctl to file in PG_LOGDIR instead of /dev/null ([kkimurak/docker-postgresql#21](https://github.com/kkimurak/docker-postgresql/pull/21))  
    Logs during user / database / replication / user creation can be seen in /var/log/postgresql/postgresql-{major-version}-internal.log.  
    Since the log directory is not specified as a volume, you will need to persist it manually if necessary. 
    Thank you for report and suggestion [@th-2021](https://github.com/th-2021)  
- 2026-04-09: Introduced following change:
  - Issue/18 support checksum feature ([kkimurak/docker-postgresql#19](https://github.com/kkimurak/docker-postgresql/pull/19))  
    Now you can use env var `PG_ENABLE_CHECKSUMS` (`true` or `false`) to set checksums status.  
    Automatic upgrade also handle checksums status on upgrade source and temporarily updates on destination cluster
- 2026-02-19: Introduced following changes:
  - 12 or later: Replace deprecated recovery.conf by standby.signal ([kkimurak/docker-postgresql#15](https://github.com/kkimurak/docker-postgresql/pull/15))
  - 9.6 or later: some minor changes ([kkimurak/docker-postgresql#16](https://github.com/kkimurak/docker-postgresql/pull/16))
  - 14 or later: Rename wal_keep_segments to wal_keep_size and set greater value ([kkimurak/docker-postgresql#17](https://github.com/kkimurak/docker-postgresql/pull/17))
- 2026-01-22: Introduced following feature:
  - Add unified access to postgresql.conf via prefixed environment variables  
    Now you can set all of parameters in `postgresql.conf` by setting environment variable prefixed with `PG_PARAM_`.  
    See [kkimurak/docker-postgresql#14](https://github.com/kkimurak/docker-postgresql/pull/14)
- 2025-11-18: Support for postgresql 13.x has ended (2025-11-13: See https://www.postgresql.org/about/news/postgresql-181-177-1611-1515-1420-and-1323-released-3171/).   
  Build 20251120 will be the final release that includes 13.x.
- 2025-11-06: Base image is upgraded from ubuntu:jammy (22.04) to ubuntu:noble (24.04)   
- 2025-09-19: The regular release on 2025-09-25 is expected to support major version `:18`, but this will be the release date of postgresql-18 itself and may be delayed for testing purposes.
  - 2025-09-25 18:47:00 +0900 (JST): Regular push excluding major version 18
  - 2025-09-26 00:11:00 +0900 (JST): push 18, 18.0, 18.0-1, 18-20250925
- 2025-07-24: Introduced following changes:
  - Fix IFS parsing ([kkimurak/docker-postgresql#11](https://github.com/kkimurak/docker-postgresql/pull/11))  
    Because functions that modify `IFS` were nested and the variable `IFS_ORG` used to store the original `IFS` was a global variable, the contents of the original IFS were lost. Thank you for report and fix [@Re4zOon](https://github.com/Re4zOon)  
- 2025-07-17: Introduced following changes:
  - Replace `awk -F` based csv iteration by IFS + built-in for loop ([kkimurak/docker-postgresql#9](https://github.com/kkimurak/docker-postgresql/pull/9))  
    Now `DB_NAME` and `DB_EXTENSION` are not splitted whitespace or something unintendently but only by comma. User can include options such as `CASCADE` to `DB_EXTENSION`.
  - Add parameter `DB_USER_IS_DB_OWNER` (boolean) ([kkimurak/docker-postgresql#10](https://github.com/kkimurak/docker-postgresql/pull/10))  
    `DB_USER` can be an owner of database listed in `DB_NAME` by setting `DB_USER_IS_DB_OWNER` to true.
- 2025-05-18: Irregular push 15, 16 and 17 to support sameersbn/gitlab:18
  - Now the DB_USER have ALL grant to public schema in database DB_NAME.  
    See [kkimurak/docker-postgresql#1](https://github.com/kkimurak/docker-postgresql/pull/1), [kkimurak/docker-postgresql#5](https://github.com/kkimurak/docker-postgresql/pull/5) and [sameersbn/docker-gitlab#3107](https://github.com/sameersbn/docker-gitlab/pull/3107)
- 2025-05-01: First regular push, 13, 14, 15, 16 and 17  
- 2025-04-24: First push, 15 and 16  
