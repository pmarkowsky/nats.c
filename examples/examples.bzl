"""Macro for building NATS examples."""

load("@rules_cc//cc:defs.bzl", "cc_binary")

def nats_example(name, srcs, deps = [], **kwargs):
    """Build a NATS example executable.
    
    Args:
        name: The name of the example
        srcs: Source files for the example
        deps: Additional dependencies beyond the basic nats library
        **kwargs: Additional arguments to pass to cc_binary
    """
    cc_binary(
        name = name,
        srcs = srcs + ["examples.h"],
        deps = ["//src:nats_static", "@openssl//:ssl", "@openssl//:crypto"] + deps,
        copts = ["-std=c99"],
        **kwargs
    )