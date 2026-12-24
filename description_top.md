# kkimurak/sameersbn-postgresql

## overview

This is a fork of [sameersbn/postgresql](https://hub.docker.com/r/sameersbn/postgresql) aiming to provide regular builds and to support [sameersbn/gitlab](https://github.com/sameersbn/docker-gitlab) as upstream repository is not updated since last release of 15-20230628.  
Changes should be kept to a minimum and pull requests should be sent to upstream whenever appropriate.

Feel free to submit feedback to [github issue](https://github.com/kkimurak/docker-postgresql/issues). Make sure that you have check to see if there is any implementation work already underway in [pull request](https://github.com/kkimurak/docker-postgresql/pulls).

Repository: [kkimurak/docker-postgresql on GitHub](https://github.com/kkimurak/docker-postgresql)  
(forked from [sameersbn/docker-postgresql](https://github.com/sameersbn/docker-postgresql))

Build / push around 17:30 ~ 19:00 on every Friday (JST: UTC+0900).  
Build schedule has been changed from Thursday (build 20250501 - 20261224) to Friday (build 20270101 - now)

Initially, I created merge requests to merge changes into each major version branch, but this became tedious.  
So I created a build script that [automatically merges develop branch](https://github.com/kkimurak/docker-postgresql/blob/4dee11a33eba51f39b5243caa149fbc6d4a2a04c/build-multiple.sh#L8-L9) before building each version. Unless explicitly stated otherwise, changes made to develop are automatically applied to each image.

## team

maintainer: [@kkimurak](https://github.com/kkimurak)
