#!/bin/bash
# Script to run all NATS.C tests with Bazel

set -e

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Build the test suite first
echo "Building test suite..."
bazel build //test:testsuite

# Extract test names from list files
echo "Extracting test names..."
TESTS=$(cat test/list_test.txt | grep "_test(" | sed 's/_test(//' | sed 's/)//')

# If you want to include benchmark tests, uncomment:
# BENCH_TESTS=$(cat test/list_bench.txt | grep "_test(" | sed 's/_test(//' | sed 's/)//')
# TESTS="$TESTS $BENCH_TESTS"

# Run each test
PASSED=0
FAILED=0
FAILED_TESTS=""
TOTAL=$(echo "$TESTS" | wc -w)

echo "Running $TOTAL tests..."
echo "================================"

for test in $TESTS; do
    printf "Running %-40s ... " "$test"
    if bazel run //test:testsuite -- $test > /tmp/test_$test.log 2>&1; then
        echo -e "${GREEN}PASSED${NC}"
        ((PASSED++))
    else
        echo -e "${RED}FAILED${NC}"
        ((FAILED++))
        FAILED_TESTS="$FAILED_TESTS\n  - $test"
    fi
done

# Summary
echo "================================"
echo "Test Summary:"
echo "  Total:  $TOTAL"
echo -e "  Passed: ${GREEN}$PASSED${NC}"
echo -e "  Failed: ${RED}$FAILED${NC}"

if [ $FAILED -gt 0 ]; then
    echo -e "\nFailed tests:$FAILED_TESTS"
    echo -e "\nLogs are available in /tmp/test_*.log"
    exit 1
else
    echo -e "\n${GREEN}All tests passed!${NC}"
fi