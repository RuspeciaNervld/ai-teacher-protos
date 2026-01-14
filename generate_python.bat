@echo off
REM Generate Python gRPC code from proto files (Windows)

echo Generating Python gRPC code...

REM Create python directory if it doesn't exist
if not exist python mkdir python

REM Generate Python code
python -m grpc_tools.protoc ^
  --python_out=./python ^
  --grpc_python_out=./python ^
  --proto_path=./protos ^
  ./protos/agent.proto

REM Create __init__.py for python package
type nul > python\__init__.py

echo Generated Python files in .\python\
dir python\
