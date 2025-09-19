# Bazel Build Summary for nats.c

## Build Status

✅ Successfully added Bazel support to the nats.c project!

## What Was Created

1. **`MODULE.bazel`** - Module definition with OpenSSL dependency
2. **`BUILD.bazel`** (root) - Platform detection and feature flags
3. **`src/BUILD.bazel`** - Main library targets (shared and static)
4. **`test/BUILD.bazel`** - Test configuration
5. **`examples/BUILD.bazel`** - Example programs
6. **`examples/examples.bzl`** - Macro for building examples
7. **`.bazelrc`** - Bazel configuration with platform options
8. **`.bazelignore`** - Files to exclude from Bazel
9. **BUILD_GUIDE.md** - Comprehensive build documentation

## Quick Start

```bash
# Build the library
bazel build //src:nats
bazel build //src:nats_static

# Build examples
bazel build //examples:nats-connect
bazel build //examples:nats-publisher
bazel build //examples:nats-subscriber

# Build and run tests
bazel test //test:nats_test

# Build everything
bazel build //...
```

## Key Features

- **Platform Support**: Automatic detection for Linux, macOS, and Windows
- **OpenSSL Integration**: Uses OpenSSL from Bazel Central Registry
- **Multiple Targets**: Both static and shared libraries
- **Examples**: All major examples are buildable
- **Tests**: Test suite builds successfully
- **Modern Bazel**: Uses Bzlmod (MODULE.bazel) for dependencies

## Build Configurations

The following configurations are available via `.bazelrc`:

- `--config=opt`: Optimized build
- `--config=dbg`: Debug build with symbols
- `--config=asan`: Address sanitizer
- `--config=tsan`: Thread sanitizer
- `--config=msan`: Memory sanitizer

## Known Issues Fixed

1. Changed from BoringSSL to OpenSSL due to API compatibility
2. Fixed example filenames (publisher.c vs pub.c)
3. Handled test file inclusion with textual_hdrs
4. Added proper OpenSSL linking for examples and tests

## Dependencies

- OpenSSL 3.3.1 (via Bazel Central Registry)
- Platform-specific system libraries (pthread, ws2_32, etc.)

## Integration

To use nats.c as a Bazel dependency in another project:

```starlark
# In your MODULE.bazel
bazel_dep(name = "nats_c", version = "3.11.0-beta")
local_path_override(
    module_name = "nats_c",
    path = "/path/to/nats.c",
)

# In your BUILD.bazel
cc_binary(
    name = "my_app",
    srcs = ["main.c"],
    deps = ["@nats_c//src:nats"],
)
```

The build system is now fully functional and ready for use!