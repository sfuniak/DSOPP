import sys
from pathlib import Path

# Protobuf's Python generator emits absolute sibling imports like
# `import camera_settings_pb2`. Add this package directory to sys.path so the
# generated modules remain importable when installed under pydsopp.storage.proto.
_PROTO_DIR = str(Path(__file__).resolve().parent)
if _PROTO_DIR not in sys.path:
    sys.path.insert(0, _PROTO_DIR)
