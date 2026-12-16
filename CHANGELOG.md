# Changelog

## 1.2.4 - Dec 16th 2026

Upgrade to v4.22.0 of sqlcipher, which includes SQLite 3.55.0.

go-sqlite3 is unchanged from v1.2.3, still at v1.14.55.

[libtomcrypt](https://github.com/libtom/libtomcrypt) is unchanged from v1.2.3, still at digest ed2117ddac95aea97dba1070aacc0a51108d9d37.

## 1.2.3 - Dec 13th 2026

Upgrade to v1.14.55 of go-sqlite3.

sqlcipher is unchanged from v1.2.2, still at v4.21.0.

Upgrade [libtomcrypt](https://github.com/libtom/libtomcrypt) to digest ed2117ddac95aea97dba1070aacc0a51108d9d37. This includes the [fix for 64 bit Windows builds with `LTC_NO_ASM`](https://github.com/libtom/libtomcrypt/pull/805).

## 1.2.2 - Dec 4th 2026

Upgrade to v4.21.0 of sqlcipher.

go-sqlite3 is unchanged from v1.2.1, still at v1.14.53.

[libtomcrypt](https://github.com/libtom/libtomcrypt) is unchanged from v1.2.1, still at digest 2a1b284677a51f587ab7cd9d97395e0c0c93a447.

## 1.2.1 - Nov 14th 2026

Upgrade to v1.14.53 of go-sqlite3.

sqlcipher is unchanged from v1.2.0, still at v4.20.0.

[libtomcrypt](https://github.com/libtom/libtomcrypt) is unchanged from v1.2.0, still at digest 2a1b284677a51f587ab7cd9d97395e0c0c93a447.

## 1.2.0 - Nov 1st 2026

Upgrade to v4.20.0 of sqlcipher.

go-sqlite3 is unchanged from v1.1.2, still at v1.14.52.

[libtomcrypt](https://github.com/libtom/libtomcrypt) is unchanged from v1.1.2, still at digest 2a1b284677a51f587ab7cd9d97395e0c0c93a447.

## 1.1.2 - Sep 13th 2026

Upgrade to v4.19.0 of sqlcipher and v1.14.52 of go-sqlite3.

[libtomcrypt](https://github.com/libtom/libtomcrypt) is unchanged from v1.1.1, still at digest 2a1b284677a51f587ab7cd9d97395e0c0c93a447.

## 1.1.1 - Sep 3rd 2026

Revert [libtomcrypt](https://github.com/libtom/libtomcrypt) to digest 2a1b284677a51f587ab7cd9d97395e0c0c93a447, the digest used up to v1.0.3. Its develop branch does not compile for 64 bit Windows when `LTC_NO_ASM` is set, which this package always sets.

sqlcipher and go-sqlite3 are unchanged from v1.1.0.

## 1.1.0 - Sep 2nd 2026

Upgrade to v4.18.0 of sqlcipher and v1.14.50 of go-sqlite3, and update [libtomcrypt](https://github.com/libtom/libtomcrypt) to digest 6c6d5104de66f3ca0dfd7b68540ef86869982b07.

This raises the minimum Go version to 1.21, as go-sqlite3 now uses `any`, `unsafe.Slice` and `unsafe.StringData`.

## 1.0.3 - Sep 1st 2023

Upgrade to v4.5.5 of sqlcipher and v1.14.17 of go-sqlite3.

## 1.0.2 - Jul 6th 2023

Upgrade to v4.5.4 of sqlcipher.

## 1.0.1 - Jun 16th 2023

Transfers ownership of package to meow-io.

## 1.0.0 - Jun 11th 2023

Initial release. This is based on v1.14.16 of [mattn/go-sqlite3](https://github.com/mattn/go-sqlite3) and v4.5.3 of [sqlcipher](https://www.zetetic.net/sqlcipher/). As well this uses [libtomcrypt](https://github.com/libtom/libtomcrypt) at digest 2a1b284677a51f587ab7cd9d97395e0c0c93a447.
