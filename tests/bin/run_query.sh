#!/bin/bash
set -e

echo "Initializing test databases...";
rm -rf tests/run_dbs;
mkdir -p tests/run_dbs;
cp -r tests/dbs/* tests/run_dbs/;
echo "Databases initialized.";

echo "Testing Query:";
python3 tests/query_tester.py $1;
