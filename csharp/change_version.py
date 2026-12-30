#!/usr/bin/env python3
import re
import sys
from pathlib import Path

if len(sys.argv) != 2 or not sys.argv[1].isdigit():
    raise IndexError(f"Usage: {sys.argv[0]} MAJOR_VERSION")

major = int(sys.argv[1])
if major not in range(2, 12):
    raise ValueError("Supported versions: 2 through 11")

tfm = f"netcoreapp{major}.0" if major in (2, 3) else f"net{major}.0"
files = [
    Path("csharp/Euler.Test/Euler.Test.csproj"),
    Path("csharp/Euler/Euler.csproj"),
]

for path in files:
    text = path.read_text()
    updated, count = re.subn(
        r"<TargetFramework>[^<]+</TargetFramework>",
        f"<TargetFramework>{tfm}</TargetFramework>",
        text,
    )
    if count != 1:
        raise IndexError(f"{path}: expected one TargetFramework element, found {count}")
    path.write_text(updated)
    print(f"{path}: set TargetFramework to {tfm}")
