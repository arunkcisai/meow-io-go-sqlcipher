#!/bin/sh -e

if [ $# -ne 1 ]
then
  echo "Usage: $0 go-sqlite3_dir" >&2
  echo "Copy tracked source files from go-sqlite3 to current directory." >&2
  exit 1
fi

ltd=$1

# copy C files
cp -f $ltd/sqlite3_opt_unlock_notify.c .
cp -f $ltd/sqlite3_opt_vec1_*.c .
sed 's/"sqlite3-binding.h"/"sqlite3.h"/' "$ltd/sqlite3-vec1.h" > sqlite3-vec1.h

# copy Go files
cp -f $ltd/*.go .
# External tests must register this driver, not upstream SQLite.
sed 's|"github.com/mattn/go-sqlite3"|"github.com/meow-io/go-sqlcipher"|' \
  "$ltd/sqlite3_exec_trailing_test.go" > sqlite3_exec_trailing_test.go
rm -rf _example
cp -r $ltd/_example .
rm -rf upgrade
cp -r $ltd/upgrade .

echo "make sure to adjust sqlite3.go with sqlcipher pragmas!"
echo "make sure to adjust import paths in _example directory!"
