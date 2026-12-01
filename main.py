# -*- coding: utf-8 -*-
"""Cyber AI — запуск программы."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))


def main():
    try:  # чёткий текст на экранах с масштабированием (Windows)
        import ctypes
        ctypes.windll.shcore.SetProcessDpiAwareness(1)
    except Exception:
        pass
    from ui.app import run
    run()


if __name__ == "__main__":
    main()
