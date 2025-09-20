# NATS.C Bazel Build Status Report

## Summary

The nats.c project has rudimentary Bazel support that was recently added. The basic build functionality works, but it lacks many features compared to the mature CMake build system.

## Current State

### ✅ What Works

1. **Core Library Build**
   - Building static library: `bazel build //src:nats_static`
   - Building shared library: `bazel build //src:nats`
   - TLS support via OpenSSL from Bazel Central Registry
   - Platform detection (Linux, macOS, Windows)

2. **Examples**
   - Many examples build successfully
   - Custom macro `nats_example` simplifies example definitions
   - Includes JetStream and microservices examples

3. **Basic Test Infrastructure**
   - Test suite builds: `bazel build //test:testsuite`
   - Basic test target exists but requires manual test name specification

4. **Module Support**
   - Uses modern Bazel with Bzlmod (MODULE.bazel)
   - Can be integrated into other Bazel projects as a dependency

### ❌ Missing Features Compared to CMake

1. **Build Options**
   - No coverage support
   - No version file generation from template
   - No documentation generation
   - Missing `NATS_BUILD_NO_SPIN` option
   - No compiler hardening flags
   - No experimental API support toggle

2. **Dependencies**
   - libsodium support is configured but not implemented
   - protobuf-c dependency commented out (needed for streaming)
   - No proper libuv/libevent integration for adapter examples

3. **Testing**
   - No automatic test discovery from list files
   - No individual test targets (CMake creates one per test)
   - No Valgrind/memcheck integration
   - Test requires manual specification of test names

4. **Installation & Packaging**
   - No install targets
   - No pkg-config file generation
   - No CMake config file generation for downstream projects
   - No proper header installation structure

5. **Platform Support**
   - Missing 32-bit build configurations
   - No architecture-specific options (like NATS_NO_SPIN)
   - Some platform-specific compiler flags missing

## How to Use the Current Bazel Build

### Basic Commands

```bash
# Build the library
bazel build //src:nats
bazel build //src:nats_static

# Build examples
bazel build //examples:nats-publisher
bazel build //examples:nats-subscriber

# Build test suite
bazel build //test:testsuite

# Run a specific test manually
./bazel-bin/test/testsuite TestName
```

### Configuration Options

```bash
# Debug build
bazel build --config=dbg //src:nats

# With sanitizers
bazel build --config=asan //src:nats
bazel build --config=tsan //src:nats

# Feature flags (limited support)
bazel build --define=nats_tls=false //src:nats
```

## Recommendations for Full Bazel Support

To achieve feature parity with CMake, consider:

1. **Enhanced Test Support**
   - Parse test list files to generate individual test targets
   - Add Valgrind support via custom test rules
   - Create proper test runner that executes all tests

2. **Dependency Management**
   - Implement libsodium support properly
   - Add protobuf-c for streaming support
   - Create proper libuv/libevent rules for adapters

3. **Build Configuration**
   - Add all CMake build options as Bazel config settings
   - Implement version generation from template
   - Add coverage support with proper toolchain configuration

4. **Installation Support**
   - Create install rules for headers and libraries
   - Generate pkg-config files
   - Provide CMake config files for hybrid builds

5. **Documentation**
   - Expand BUILD_GUIDE.md with all options
   - Document differences from CMake build
   - Add migration guide for CMake users

## Conclusion

The current Bazel support provides basic build functionality suitable for development and simple integration scenarios. However, it needs significant enhancements to match the CMake build's feature set, particularly in testing, installation, and configuration flexibility.

For production use, the CMake build remains the more complete option, while Bazel can be used for projects already using Bazel that need basic nats.c integration.