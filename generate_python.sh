#!/bin/bash

# Generate Python gRPC code from proto files

echo "Generating Python gRPC code..."

# Create python directory if it doesn't exist
mkdir -p python

# Generate Python code
python -m grpc_tools.protoc \
  --python_out=./python \
  --grpc_python_out=./python \
  --proto_path=./protos \
  ./protos/agent.proto

# Create __init__.py for python package
touch python/__init__.py

echo "✓ Generated Python files in ./python/"
ls -la python/
