"""Process fixtures for the practical GF pipeline tests."""

from collections.abc import Callable, Mapping, Sequence
from pathlib import Path
import sys
from typing import BinaryIO

import pytest

from gf_wordbench.infrastructure.process import runner
from gf_wordbench.infrastructure.process.launcher import ProcessHandle, StandardInput


@pytest.fixture
def fake_gf(monkeypatch: pytest.MonkeyPatch) -> Callable[[Path, str], Path]:
    """Run registered GF test scripts via the current Python interpreter."""

    launch = runner.launch_without_shell
    scripts: set[Path] = set()
    interpreter = Path(sys.executable)

    def launch_script(
        *,
        executable: Path,
        args: Sequence[str],
        cwd: Path,
        env: Mapping[str, str],
        stdin: StandardInput,
        stdout: BinaryIO,
        stderr: BinaryIO,
    ) -> ProcessHandle:
        if executable in scripts:
            args = (str(executable), *args)
            executable = interpreter
        return launch(
            executable=executable,
            args=args,
            cwd=cwd,
            env=env,
            stdin=stdin,
            stdout=stdout,
            stderr=stderr,
        )

    def write_script(path: Path, source: str) -> Path:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(source, encoding="utf-8", newline="\n")
        path.chmod(0o755)
        executable = path.resolve(strict=True)
        scripts.add(executable)
        return executable

    monkeypatch.setattr(runner, "launch_without_shell", launch_script)
    return write_script
