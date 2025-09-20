#!/bin/bash
# Simple test runner for Bazel that runs a subset of tests

# In Bazel test environment, find the testsuite binary
# It should be in the same directory or in the runfiles
if [[ -f "test/testsuite" ]]; then
    TESTSUITE="test/testsuite"
elif [[ -f "./testsuite" ]]; then
    TESTSUITE="./testsuite"  
elif [[ -f "${RUNFILES_DIR}/_main/test/testsuite" ]]; then
    TESTSUITE="${RUNFILES_DIR}/_main/test/testsuite"
else
    echo "ERROR: Cannot find testsuite binary"
    echo "Searched in:"
    echo "  - test/testsuite"
    echo "  - ./testsuite"
    echo "  - \${RUNFILES_DIR}/_main/test/testsuite"
    echo "Current directory: $(pwd)"
    echo "Directory contents:"
    ls -la
    exit 1
fi

# Run a selection of unit tests that don't require a server
UNIT_TESTS=(
    "Version"
    "Inbox"
    "natsMsg"
    "natsBuffer" 
    "natsHash"
    "natsOptions"
    "natsNowAndSleep"
    "ServersRandomize"
    "SelectNextServer"
    "ParserPing"
    "ParserOK"
)

PASSED=0
FAILED=0

echo "Running unit tests..."
echo "===================="

for test in "${UNIT_TESTS[@]}"; do
    printf "%-30s ... " "$test"
    if $TESTSUITE "$test" >/dev/null 2>&1; then
        echo "PASSED"
        ((PASSED++))
    else
        echo "FAILED"
        ((FAILED++))
    fi
done

echo "===================="
echo "Summary:"
echo "  Passed: $PASSED"
echo "  Failed: $FAILED"

exit $FAILED