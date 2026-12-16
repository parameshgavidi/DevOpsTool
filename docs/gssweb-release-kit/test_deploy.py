#!/usr/bin/env python3
"""Sanity-check the GSS Web deploy Jenkinsfile against the DB Deploy_DEV_SIT shape."""
from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
JF = ROOT.parent / "jenkins" / "Jenkinsfile.gss-web-deploy"

STAGE_NAMES = [
    "Get Deploy Request",
    "Validate DEPLOY_REQUEST",
    "Deploy GSS Web",
]

NEEDLES = [
    "name: 'ENVIRONMENT'",
    "'DEV', 'SIT'",
    "RELEASE_OVERRIDE",
    "BYPASS_PLAYBOOKS",
    "runDeployPipeline",
    "1369-gssweb",
    "app_gssweb",
    "Deploy_Request_${params.ENVIRONMENT}.json",
    "ucd_1369_ebs",
    "devops_deploy_batch_gss_sit_win",
]

FORBIDDEN = [
    "SKIP_REFRESH",
    "db_refresh",
    "gss-DevSecOps-Database",
    "choice(name: 'TARGET_ENV'",
    "Check scripts are re-runnable",
]


def main() -> int:
    jf = JF.read_text(encoding="utf-8")
    missing = [s for s in STAGE_NAMES if f"stage('{s}')" not in jf]
    if missing:
        print(f"FAIL: missing stages {missing}")
        return 1
    for n in NEEDLES:
        if n not in jf:
            print(f"FAIL: missing {n!r}")
            return 1
    for n in FORBIDDEN:
        if n in jf:
            print(f"FAIL: DB-only token leaked: {n!r}")
            return 1
    paste = ROOT / "fixes" / "JENKINS-GSSWEB-PASTE-DEPLOY.txt"
    if not paste.is_file():
        print("FAIL: missing paste notepad")
        return 1
    body = paste.read_text(encoding="utf-8")
    if "jenkins/Jenkinsfile.gss-web-deploy" not in body:
        print("FAIL: paste notepad does not point at Jenkinsfile")
        return 1
    print("Jenkinsfile.gss-web-deploy stages + DB-like deploy call OK")
    print("PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
