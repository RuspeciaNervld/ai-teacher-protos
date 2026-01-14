# AI Teacher Protos

This repository contains protobuf definitions for AI Teacher services.

## Overview

This repo provides the gRPC service definitions used across AI Teacher microservices:
- **talkrtc-gateway**: WebRTC gateway that connects to agent services
- **agent-server**: AI agent backend service

## Structure

```
ai-teacher-protos/
├── protos/
│   └── agent.proto        # Agent service definitions
├── python/                # Generated Python code (auto-generated)
└── README.md
```

## Usage

### As a Git Submodule (Recommended)

Add this repo as a submodule in your service repository:

```bash
git submodule add https://github.com/your-org/ai-teacher-protos.git
git submodule update --init --recursive
```

### Generate Python Code

From the root of your service repository:

```bash
# Install dependencies
pip install grpcio grpcio-tools

# Generate Python code from proto files
python -m grpc_tools.protoc \
  --python_out=./ \
  --grpc_python_out=./ \
  --proto_path=./ai-teacher-protos \
  ./ai-teacher-protos/protos/agent.proto
```

This will generate:
- `agent_pb2.py` - Message classes
- `agent_pb2_grpc.py` - Service stubs

### Example Usage

**Client (talkrtc-gateway):**
```python
import grpc
from agent_pb2_grpc import AgentServiceStub
from agent_pb2 import StreamRequest

channel = grpc.insecure_channel('localhost:50051')
client = AgentServiceStub(channel)

for response in client.StreamResponse(
    StreamRequest(
        user_input="Hello",
        session_id="user123",
        profile_id="profile456"
    )
):
    print(response.text_chunk)
```

**Server (agent-server):**
```python
from concurrent import futures
import grpc
from agent_pb2_grpc import AgentServiceServicer, add_AgentServiceServicer_to_server
from agent_pb2 import StreamResponse

class AgentServiceImpl(AgentServiceServicer):
    def StreamResponse(self, request, context):
        # Your implementation here
        yield StreamResponse(text_chunk="Hello!")
```

## Versioning

- Use semantic versioning
- Tag releases when breaking changes are made
- Update CHANGELOG.md with each release

## License

[Your License Here]

