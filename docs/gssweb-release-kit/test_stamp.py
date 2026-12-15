#!/usr/bin/env python3
"""Stamp @RELEASE@ the way the GSS Web Jenkinsfile does. No Artifactory."""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
RELEASE_RE = re.compile(r"^A(\d+)\.(\d+)\.([1-9])([1-9])0(\d)$")
STAGE_NAMES = [
    "Check credentials",
    "SCM",
    "Check repo layout",
    "Check RELEASE",
    "Build",
    "Package GSS Web artifact + manifest",
    "Upload to Artifactory (release repo)",
    "Create Release Bundle",
]


def stamp(text: str, release: str) -> str:
    return text.replace("@RELEASE@", release)


def main() -> int:
    release = sys.argv[1] if len(sys.argv) > 1 else "A9.3.1100"
    m = RELEASE_RE.match(release)
    if not m:
        print(f"FAIL: RELEASE {release!r} does not match A9.3.1100 rule")
        return 1
    print(
        f"RELEASE_LINE={m.group(1)}.{m.group(2)} Sprint={m.group(3)} "
        f"Build={m.group(4)} Seq={m.group(5)}"
    )

    man_path = ROOT / "DeployManifest.json"
    man = json.loads(stamp(man_path.read_text(encoding="utf-8"), release))
    if man["application_version"] != release:
        print("FAIL: application_version")
        return 1
    path = man["deployment_components"][0]["artifact_path"]
    expect = f"gov/usps/eir1369/gssweb/{release}/gssweb-{release}.zip"
    if path != expect:
        print(f"FAIL: artifact_path {path}")
        return 1
    print(f"manifest OK {expect}")

    for req in sorted((ROOT / "Deploy_Requests").glob("Deploy_Request_*.json")):
        body = json.loads(stamp(req.read_text(encoding="utf-8"), release))
        if body["rb_name"] != "1369-gssweb":
            print(f"FAIL: {req.name} rb_name")
            return 1
        if body["rb_version"] != release:
            print(f"FAIL: {req.name} rb_version={body['rb_version']}")
            return 1
        loc = body["rb_manifest_location"]
        want = f"gov/usps/eir1369/deploy_manifest/{release}/deploy_manifest-{release}.json"
        if loc != want:
            print(f"FAIL: {req.name} location {loc}")
            return 1
        print(f"{req.name} OK rb_version={release} env={body['target_env']}")

    jf = (ROOT.parents[1] / "jenkins" / "Jenkinsfile.gss-web-release").read_text(
        encoding="utf-8"
    )
    missing = [s for s in STAGE_NAMES if f"stage('{s}')" not in jf]
    if missing:
        print(f"FAIL: Jenkinsfile missing stages {missing}")
        return 1
    for needle in (
        "eir-1369-release",
        "1369-gssweb",
        "jf rbc",
        "jf rbdell",
        "gss-web-1",
        "ART_BASE               = 'gov/usps/eir1369'",
        "gssweb/${env.RELEASE}",
    ):
        if needle not in jf:
            print(f"FAIL: Jenkinsfile missing {needle!r}")
            return 1
    if "STRICT_RERUNNABLE" in jf or "Check scripts are re-runnable" in jf:
        print("FAIL: SQL/re-runnable DB stages leaked into GSS Web Jenkinsfile")
        return 1
    print("Jenkinsfile stages + Artifactory paths OK")
    print("PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
