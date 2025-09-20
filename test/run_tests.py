#!/usr/bin/env python3
"""Test runner for nats.c tests with Bazel"""

import subprocess
import sys
import os
import re

def get_test_names():
    """Extract test names from list_test.txt"""
    tests = []
    with open('test/list_test.txt', 'r') as f:
        content = f.read()
        # Extract test names from _test(name) patterns
        matches = re.findall(r'_test\((\w+)\)', content)
        tests.extend(matches)
    return tests

def run_test(test_name, test_binary):
    """Run a single test and return True if passed"""
    try:
        result = subprocess.run(
            [test_binary, test_name],
            capture_output=True,
            text=True,
            timeout=30
        )
        return result.returncode == 0
    except subprocess.TimeoutExpired:
        return False
    except Exception as e:
        print(f"Error running {test_name}: {e}")
        return False

def main():
    # Find the test binary
    if 'TEST_BINARY' in os.environ:
        test_binary = os.environ['TEST_BINARY']
    else:
        # Try to find it in bazel-bin
        test_binary = 'bazel-bin/test/testsuite'
    
    if not os.path.exists(test_binary):
        print(f"Test binary not found at {test_binary}")
        print("Please build with: bazel build //test:testsuite")
        return 1
    
    # Get all test names
    tests = get_test_names()
    total = len(tests)
    
    print(f"Running {total} tests...")
    print("=" * 50)
    
    passed = 0
    failed = 0
    failed_tests = []
    
    for i, test in enumerate(tests, 1):
        print(f"[{i}/{total}] {test:<40} ... ", end='', flush=True)
        
        if run_test(test, test_binary):
            print("PASSED")
            passed += 1
        else:
            print("FAILED")
            failed += 1
            failed_tests.append(test)
    
    print("=" * 50)
    print(f"Test Summary:")
    print(f"  Total:  {total}")
    print(f"  Passed: {passed}")
    print(f"  Failed: {failed}")
    
    if failed_tests:
        print(f"\nFailed tests:")
        for test in failed_tests:
            print(f"  - {test}")
        return 1
    else:
        print("\nAll tests passed!")
        return 0

if __name__ == '__main__':
    sys.exit(main())