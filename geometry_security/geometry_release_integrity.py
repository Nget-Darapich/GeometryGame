#!/usr/bin/env python3
# python3 geometry_security/geometry_release_integrity.py path/to/app-release.apk

from __future__ import annotations
import argparse
import hashlib
import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
if str(_HERE) not in sys.path:
    sys.path.insert(0, str(_HERE))

from geometry_crypto_math import summarize_hash_strength, toy_rsa_digest_binding


def sha256_file(path: Path, chunk_size: int = 1 << 20) -> str:
    hasher = hashlib.sha256()
    with path.open("rb") as fh:
        while chunk := fh.read(chunk_size):
            hasher.update(chunk)
    return hasher.hexdigest()


def describe_release(path: Path) -> None:
    if not path.is_file():
        print(f"Not a file: {path}", file=sys.stderr)
        sys.exit(1)

    digest = sha256_file(path)
    size = path.stat().st_size
    stats = summarize_hash_strength(digest, size)
    toy = toy_rsa_digest_binding(int(digest[:16], 16), (1019, 1031))

    print(f"{path.name}  ({size:,} bytes)")
    print(digest)
    print(f"bits={stats['digest_bits']}  collision~{stats['collision_if_we_tracked_1e6_builds']:.2e}  rsa_toy_ok={bool(toy['verified'])}")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("artifact", type=Path)
    args = parser.parse_args()
    describe_release(args.artifact.resolve())


if __name__ == "__main__":
    main()