import sys as _sys

from . import _pydsopp as _core

features = _core.features
_sys.modules[__name__ + ".features"] = features

__doc__ = _core.__doc__
__all__ = ["features"]
