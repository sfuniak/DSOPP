from pathlib import Path

from pydsopp.storage import TrackStorage


def main() -> int:
    storage_path = Path(__file__).resolve().parent

    track_storage = TrackStorage()
    track_storage.read(str(storage_path / "track.bin"))
    track_storage.save(str(storage_path / "track_python.bin"))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
