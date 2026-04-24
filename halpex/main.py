r"""
+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+
HaLPEx: Hal's Linux Path Exporter
+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+~+

A lightweight Windows utility that converts Windows file paths to Unix-style paths
and copies them to the clipboard.

This program is designed to be used via the Windows context menu. When a file or
folder is right-clicked, its path is passed to this program, converted to Unix
format, and copied to the clipboard.

Example:
    Input:  C:\Users\Hal\Desktop\file.txt
    Output: C:/Users/Hal/Desktop/file.txt

Usage:
    HaLPEx.exe "<path>"

Dependencies:
    - pyperclip (for clipboard access)
"""

import sys
import pyperclip
from pathlib import Path

__author__ = "Hal Forbis"
__version__ = "1.0.0"

def clean_path(path: str) -> str:
    """Remove surrounding quotes and whitespace from a path string."""
    return path.strip().strip('"').strip("'")


def to_unix_path(path: str) -> str:
    """Convert a Windows path to Unix-style format (backslashes → forward slashes)."""
    return clean_path(path).replace("\\", "/")


def copy_unix_path(path: str) -> str:
    """Convert a path to Unix format and copy it to the clipboard."""
    unix_path = to_unix_path(path)
    pyperclip.copy(unix_path)
    return unix_path


def main() -> None:
    if len(sys.argv) < 2:
        print("HaLPEx: No path provided.")
        return

    original_path = clean_path(sys.argv[1])
    copied_path = copy_unix_path(original_path)

    if not Path(original_path).exists():
        # Warn if the path passed from the context menu does not exist
        print(f"Warning: path does not exist: {original_path}")

    print(f"Copied to clipboard: {copied_path}")


if __name__ == "__main__":
    main()