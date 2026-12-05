## 19-4.0.0pre 2026-12-22 <code at nfrastack dot com>

   ### Added
      - NFX
      - Replication support (primary, standby, snapshot)


## 19-3.4.1 2026-11-28 <code at nfrastack dot com>

   ### Added
      - Add pg_hots file for 19
      - Cleanup container build to not include plugins if base does not support


## 19-3.4.0 2026-11-22 <code at nfrastack dot com>

   ### Added
      - Postgresql 19.0.0
      - Build with architectur optimization o3


## 18-3.3.5 2026-11-11 <code at nfrastack dot com>

   ### Added
      - Postgresql 18.7

## 18-3.3.4 2026-08-11 <code at nfrastack dot com>

   ### Added
      - Postgresql 18.6
      - Alpine 3.24


## 18-3.3.3 2026-05-12 <code at nfrastack dot com>

   ### Added
      - Postgresql 18.4


## 18-3.3.2 2026-05-06 <code at nfrastack dot com>

   ### Added
      - Bump to Alpine 3.23

   ### Changed
      - Remove dependency on gnu.org when building


## 18-3.3.1 2026-03-16 <code at nfastack dot com>

   ### Added
      - Postgresql 18.3


## 18-3.3.0 2025-12-19 <code at nfrastack dot com>

   ### Added
      - Postgres 18.1
      - Switch base image to nfrastack/base
      - Alpine 3.22
      - Clang 20
      - LLVM 20
      - Zabbix Postgres plugin 7.4.6

## 17-3.2.99 2025-10-06 <dave at tiredofit dot ca>

Add EOL Notice and deprecate image


## 17-3.2.25 2025-08-14 <dave at tiredofit dot ca>

   ### Added
      - Postgres 17.6


## 17-3.2.24 2025-08-12 <dave at tiredofit dot ca>

   ### Added
      - Postgres 17.5


## 17-3.2.23 2025-02-21 <dave at tiredofit dot ca>

   ### Added
      - PostgreSQL 17.4


## 17-3.2.22 2025-02-14 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 17.3


## 17-3.2.21 2025-02-04 <dave at tiredofit dot ca>

   ### Added
      - Pin to tiredofit/alpine:7.10.28
      - Zabbix Postgres Plugin 7.0.8


## 17-3.2.20 2024-12-07 <dave at tiredofit dot ca>

   ### Added
      - Clang and LLVM 18

   ### Changed
      - Fix Build


## 17-3.2.19 2024-12-05 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 17.2
      - Postgres Zabbix Agent 7.0.5


## 17-3.2.18 2024-09-26 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 17.0.0
      - Pin to tiredofit/alpine:7.10.4

## 16-3.2.17 2024-09-25 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 16.4
      - Zabbix Postgresql Module 7.0.4

## 16-3.2.16 2024-07-29 <dave at tiredofit dot ca>

   ### Added
      - Zabbix Postgres plugin 7.0.2
      - Alpine 3.20.0 base


## 16-3.2.15 2024-07-22 <dave at tiredofit dot ca>

   ### Added
      - Add Zabbix Postgresql Agent 7.0.1


## 16-3.2.14 2024-07-05 <dave at tiredofit dot ca>

   ### Changed
      - Rebuild to support tiredofit/alpine:7.10.0


## 16-3.2.13 2024-05-09 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 16.3
      - Postgresql Zabbix Plugin 6.4.13


## 16-3.2.12 2024-02-06 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 16.2
      - Zabbix Postgresql plugin 6.4.11


## 16-3.2.11 2023-12-08 <dave at tiredofit dot ca>

   ### Added
      - Change base image to tiredofit/alpine:3.19
      - Zabbix Plugin 6.4.9


## 16-3.2.10 2023-11-15 <dave at tiredofit dot ca>

   ### Changed
      - Change INITDB_LOCALE=en


## 16-3.2.9 2023-11-15 <dave at tiredofit dot ca>

   ### Changed
      - Fix issue with image name not reporting correct version
      - Fix INITDB_LOCALE not being registered properly on database startup


## 16-3.2.8 2023-11-09 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 16.1


## 16-3.2.7 2023-09-14 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 16.0


## 15-3.2.5 2023-08-14 <dave at tiredofit dot ca>

   ### Added
      - Postgres 15.4


## 15-3.2.4 2023-07-15 <dave at tiredofit dot ca>

   ### Added
      - Zabbix Agent 6.4.4
      - Reintroduce building with Clang 15


## 15-3.2.2 2023-06-19 <dave at tiredofit dot ca>

   ### Changed
      - Fix Zabbix Agent2 compilation resulting in breaking rest of build
      - Strip debug symbols from Zabbix Agent 2


## 15-3.2.1 2023-06-16 <dave at tiredofit dot ca>

   ### Reverted
      - Stop including llvm dependencies


## 15-3.2.0 2023-05-10 <dave at tiredofit dot ca>

   ### Added
      - PostgreSQL 15.3
      - Alpine 3.18 base


## 15-3.1.1 2023-05-09 <dave at tiredofit dot ca>

   ### Added
      - Update Zabbix Postgresql Plugin to 6.4.2


## 15-3.1.0 2023-04-26 <dave at tiredofit dot ca>

   ### Added
      - Add support for _FILE environment variables


## 15-3.0.2 2023-02-08 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 15.2
      - Zabbix Postgresql plugin 6.2.7


## 3.0.1 2023-01-04 <dave at tiredofit dot ca>

   ### Changed
      - Build and insert Zabbix Agent 2 Postgresql plugin in this image
      - Cleanup build directories for smaller image size


## 3.0.0 2022-12-31 <dave at tiredofit dot ca>

This image rewrite contains many breaking changes, yet tries to keep compatibility with older installations specifically with paths. It would be recommended to take a backup of your existing database and restore to a fresh installation to take advantage of the new features.

   ### Added
      - Rewrote entire image
      - Independent Superuser User and Password for controlling all aspects of server
      - Multiple Database and User support
      - Extensions Support per database
      - Replication Support (Main, Secondary (Read Only), Snapshot)
      - Customizable paths for logs, config, data, seperate path for transaction logs
      - Log formatting, Log type options
      - Customizable Locales
      - Monitoring Support using Zabbix 2 Agent
      - Customizable Listening Ports

   ### Reverted
      - Deprecation of POSTGRES_USER, POSTGRES_PASSWORD, POSTGRES_DB environment variables. See README for information


## 2.5.12 2022-11-23 <dave at tiredofit dot ca>

   ### Added
      - Alpine 3.17 base


## 2.5.11 2022-11-18 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 15.1


## 2.5.10 2022-10-13 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 15.0


## 2.5.9 2022-09-14 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 14.5


## 2.5.8 2022-06-09 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 14.4


## 2.5.7 2022-05-24 <dave at tiredofit dot ca>

   ### Added
      - Alpine 3.16 base


## 2.5.6 2022-05-15 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 14.3


## 2.5.5 2022-03-14 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 14.2


## 2.5.4 2022-02-09 <dave at tiredofit dot ca>

   ### Changed
      - Rework to support new base image


## 2.5.3 2022-02-09 <dave at tiredofit dot ca>

   ### Changed
      - Update base image


## 2.5.2 2021-12-07 <dave at tiredofit dot ca>

   ### Added
      - Add Zabbix Auto Agent registration support for templates


## 2.5.1 2021-12-01 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 14.1


## 2.5.0 2021-10-13 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 14.0


## 2.4.5 2021-09-17 <dave at tiredofit dot ca>

   ### Added
      - Pin Zabbix Agent Classic


## 2.4.4 2021-08-18 <dave at tiredofit dot ca>

   ### Added
      - Postgres 13.4


## 2.4.3 2021-07-26 <dave at tiredofit dot ca>

   ### Added
      - Alpine 3.14
      - Postgresql 13.3


## 2.4.2 2021-05-09 <dave at tiredofit dot ca>

   ### Changed
      - Cleanup of Docker image


## 2.4.1 2021-03-10 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 13.2


## 2.4.0 2020-11-14 <dave at tiredofit dot ca>

   ### Added
      - Postgres 13.1

## 2.3.1 2020-09-12 <dave at tiredofit dot ca>

   ### Added
      - Alpine 3.12
      - Postgres 12.4


## 2.3.0 2020-06-09 <dave at tiredofit dot ca>

   ### Added
      - Update to support tiredofit/alpine 5.0.0 base image


## 2.2.3 2020-06-05 <dave at tiredofit dot ca>

   ### Changed
      - Move /etc/s6/services to /etc/services.d


## 2.2.2 2020-05-20 <dave at tiredofit dot ca>

   ### Added
      - Postgres 12.3


## 2.2.1 2020-02-15 <dave at tiredofit dot ca>

   ### Added
      - Postgres 12.2


## 2.2.0 2020-01-02 <dave at tiredofit dot ca>

   ### Added
      - Update to support new tiredofit/alpine base image


## 2.1.16 2019-12-20 <dave at tiredofit dot ca>

   ### Added
      - Alpine 3.11 Base Image


## 2.1.15 2019-11-25 <dave at tiredofit dot ca>

   ### Added
      - Postgresql 12.1


## 2.1.14 2019-11-04 <dave at tiredofit dot ca>

* Bugfix

## 2.1.13 2019-11-04 <dave at tiredofit dot ca>

* Postgres 12.0

## 2.1.12 2019-11-04 <dave at tiredofit dot ca>

* Postgres 11.5

## 2.1.11 2019-11-04 <dave at tiredofit dot ca>

* Postgres 11.4

## 2.1.10 2019-11-04 <dave at tiredofit dot ca>

* Postgres 11.3

## 2.1.9 2019-11-04 <dave at tiredofit dot ca>

* Postgres 11.2

## 2.1.8 2019-11-04 <dave at tiredofit dot ca>

* Postgres 11.1

## 2.1.7 2019-11-04 <dave at tiredofit dot ca>

* Postgres 11.0

## 2.1.6 2019-11-04 <dave at tiredofit dot ca>

* Postgres 10.10

## 2.1.5 2019-11-04 <dave at tiredofit dot ca>

* Postgres 10.9

## 2.1.4 2019-11-04 <dave at tiredofit dot ca>

* Postgres 10.8

## 2.1.3 2019-11-04 <dave at tiredofit dot ca>

* Postgres 10.7

## 2.1.2 2018-12-10 <dave at tiredofit dot ca>

* Postgres 10.6

## 2.1.1 2018-09-26 <dave at tiredofit dot ca>

* Postgres 10.5

## 2.1 2018-01-31 <dave at tiredofit dot ca>

* Update to Alpine 3.7
* Update Postgres 9.5.10
* Fix Zabbix Checks

## 2.0 2017-10-27 <dave at tiredofit dot ca>

* Update to Postgres 10

## 2.0 2017-08-28 <dave at tiredofit dot ca>

* Rebase with s6 overlay
* Postgres 9.5.8

## 1.0 2017-05-14 <dave at tiredofit dot ca>

* Initial Release
* Postgres 9.5.6
* Zabbix Enabled
* Alpine 3.5

