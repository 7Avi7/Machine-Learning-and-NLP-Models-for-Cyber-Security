from pathlib import Path


def find_csv(filename: str) -> Path:
    """Find a CSV beside this module or in one of its immediate subfolders."""
    root = Path(__file__).resolve().parent
    direct = root / filename
    if direct.is_file():
        return direct

    matches = sorted(path for path in root.glob("*/" + filename) if path.is_file())
    if len(matches) == 1:
        return matches[0]
    if not matches:
        raise FileNotFoundError(
            f"Could not find {filename!r} in {root} or its immediate subfolders."
        )
    locations = ", ".join(str(path.relative_to(root)) for path in matches)
    raise ValueError(f"Multiple copies of {filename!r} found: {locations}")
