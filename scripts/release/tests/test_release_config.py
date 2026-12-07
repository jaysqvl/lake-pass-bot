"""Release metadata checks validate TOML versions and their structured updaters."""

from __future__ import annotations

import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from scripts import check_release_config


class ReleaseConfigTests(unittest.TestCase):
    def check_metadata(
        self,
        *,
        project_version="0.6.2",
        lock_version="0.6.2",
        lock_updaters=None,
        duplicate=False,
    ):
        if lock_updaters is None:
            lock_updaters = [
                {
                    "type": "toml",
                    "path": "actions/uv.lock",
                    "jsonpath": "$.package[?(@.name.value == 'lake-pass-actions')].version",
                }
            ]

        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "actions").mkdir()
            (root / ".release-please-manifest.json").write_text(
                json.dumps({".": "0.6.2"})
            )
            (root / "release-please-config.json").write_text(
                json.dumps(
                    {
                        "packages": {
                            ".": {
                                "package-name": "lake-pass-bot",
                                "component": "lake-pass-bot",
                                "extra-files": [
                                    {
                                        "type": "toml",
                                        "path": "actions/pyproject.toml",
                                        "jsonpath": "$.project.version",
                                    },
                                    *lock_updaters,
                                ],
                            }
                        },
                    }
                )
            )
            (root / "actions/pyproject.toml").write_text(
                f"[project] # worker metadata\nversion='{project_version}'\nname='lake-pass-actions'\n"
            )
            blocks = [
                '[[package]]\nname = "unrelated-dependency"\nversion = "4.1.0"\n',
                f'[[package]]\nname = "lake-pass-actions"\nversion = "{lock_version}"\n',
            ]
            if duplicate:
                blocks.append(
                    f'[[package]]\nname = "lake-pass-actions"\nversion = "{lock_version}"\n'
                )
            (root / "actions/uv.lock").write_text("\n".join(blocks))
            with patch.object(check_release_config, "ROOT", root):
                return check_release_config.main()

    def test_toml_formatting_does_not_change_the_release_contract(self):
        self.assertEqual(self.check_metadata(), 0)

    def test_mismatched_project_and_lock_versions_are_rejected(self):
        for options in ({"project_version": "0.6.1"}, {"lock_version": "0.6.1"}):
            with (
                self.subTest(options=options),
                self.assertRaisesRegex(SystemExit, "versions do not match"),
            ):
                self.check_metadata(**options)

    def test_lockfile_requires_the_exact_structured_updater(self):
        expected = {
            "type": "toml",
            "path": "actions/uv.lock",
            "jsonpath": "$.package[?(@.name.value == 'lake-pass-actions')].version",
        }
        for updaters in (
            [],
            [{**expected, "jsonpath": "$.package[*].version"}],
            [{**expected, "type": "generic"}],
            [expected, "actions/uv.lock"],
        ):
            with (
                self.subTest(updaters=updaters),
                self.assertRaisesRegex(SystemExit, "matching TOML updater"),
            ):
                self.check_metadata(lock_updaters=updaters)

    def test_duplicate_application_packages_are_rejected(self):
        with self.assertRaisesRegex(SystemExit, "exactly one"):
            self.check_metadata(duplicate=True)


if __name__ == "__main__":
    unittest.main()
