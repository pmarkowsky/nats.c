# Building nats.c with Bazel

This guide explains how to build the nats.c library using Bazel.

## Prerequisites

- Bazel 7.0 or higher
- C compiler (GCC, Clang, or MSVC)
- OpenSSL or BoringSSL (for TLS support)

## Basic Build Commands

### Build the library

```bash
# Build shared library
bazel build //src:nats

# Build static library
bazel build //src:nats_static
```

### Build and run tests

```bash
# Run all tests
bazel test //test:nats_test

# Build test suite binary
bazel build //test:testsuite
```

### Build examples

```bash
# Build all examples
bazel build //examples/...

# Build specific example
bazel build //examples:nats-publisher
bazel build //examples:nats-subscriber
```

## Configuration Options

### Enable/Disable Features

```bash
# Build without TLS support
bazel build --define=nats_tls=false //src:nats

# Build with NATS Streaming support (requires protobuf-c)
bazel build --define=nats_streaming=true //src:nats //src:stan

# Build with libsodium support
bazel build --define=nats_sodium=true //src:nats
```

### Platform-specific builds

```bash
# Explicitly build for Linux
bazel build --config=linux //src:nats

# Build for macOS
bazel build --config=macos //src:nats

# Build for Windows
bazel build --config=windows //src:nats
```

### Build modes

```bash
# Optimized build (default)
bazel build --config=opt //src:nats

# Debug build
bazel build --config=dbg //src:nats

# Build with Address Sanitizer
bazel build --config=asan //src:nats
```

## Integration with Your Project

### As a Bazel Module (Bzlmod)

Add to your `MODULE.bazel`:

```python
bazel_dep(name = "nats_c", version = "3.11.0-beta")

# If building from local source
local_path_override(
    module_name = "nats_c",
    path = "/path/to/nats.c",
)
```

### In your BUILD file

```python
cc_binary(
    name = "my_app",
    srcs = ["my_app.c"],
    deps = ["@nats_c//src:nats"],
)
```

## Advanced Usage

### Using Event Loop Adapters

```python
cc_binary(
    name = "libuv_app",
    srcs = ["app.c"],
    deps = [
        "@nats_c//src:nats",
        "@nats_c//src:libuv_adapter",
        "@libuv//:libuv",
    ],
)
```

### Static Linking

```python
cc_binary(
    name = "static_app",
    srcs = ["app.c"],
    linkstatic = True,
    deps = ["@nats_c//src:nats_static"],
)
```

## Differences from CMake Build

1. **TLS Support**: Uses BoringSSL by default instead of OpenSSL
2. **Streaming Support**: Requires manual setup of protobuf-c dependency
3. **Version Generation**: Currently uses pre-generated version.h
4. **Install Target**: Use Bazel's deployment rules or copy artifacts manually

## Troubleshooting

### Missing protobuf-c for Streaming

If building with streaming support, you'll need to add protobuf-c as a dependency in your MODULE.bazel and ensure the generated protobuf files are available.

### Platform Detection

Bazel automatically detects the platform. If you need to override:

```bash
bazel build --platforms=@platforms//os:linux //src:nats
```

### TLS/SSL Issues

If you encounter SSL issues, ensure BoringSSL is properly configured in your workspace. You can also use system OpenSSL by creating a custom cc_library target.