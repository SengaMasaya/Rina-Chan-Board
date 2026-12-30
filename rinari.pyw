# ダブルクリックで、ウィンドウを出さずに璃奈ちゃんボードを起動する（pythonw.exe で動く）
# uv の Python のように pythonw.exe がスマート アプリ コントロールで止められる環境では python.exe で開かれるので、
# そのときはコンソールのウィンドウを出さない python.exe で起動し直す
import os
import subprocess
import sys
from pathlib import Path


def relaunch_hidden():
    if os.name != "nt" or Path(sys.executable).name.lower().startswith("pythonw") or os.environ.get("RINARI_HIDDEN"):
        return False
    script = Path(__file__).resolve()
    subprocess.Popen(
        [sys.executable, str(script), *sys.argv[1:]],
        cwd=str(script.parent),
        env=dict(os.environ, RINARI_HIDDEN="1"),
        stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
        creationflags=subprocess.CREATE_NO_WINDOW | subprocess.CREATE_NEW_PROCESS_GROUP,
    )
    return True


if not relaunch_hidden():
    from rinari.__main__ import main

    main()
