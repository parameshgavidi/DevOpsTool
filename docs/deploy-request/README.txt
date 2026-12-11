================================================================================
DEPLOY REQUEST — THIS FOLDER
File: docs/deploy-request/README.txt

FY26 Deploy Manifest and Deploy Request files live here.
Do not look in docs/fixes or docs/samples for these.

Open in this order:

  1. DEPLOY-MANIFEST-AND-REQUEST-BEGINNER.txt
       Who / where / how. Kitchen picture. Q4 field table.

  2. DEPLOY-REQUEST-OFFICIAL-SAMPLE.txt
       Mahmoud email: Sample deploy request for windows batch.
       Field by field. What to copy, what NOT to copy.

  3. JSON (official keys — copy these, do not invent names)
       deploy-request-official-windows-batch.json
         jpetstore EIR 9999, CAT, Windows batch (their sample)
       deploy-request-dev.json
       deploy-request-sit.json
       deploy-request-cat.json
       deploy-request-prd.json
         GSS EIR 1369. Same keys. REPLACE_* until NIT answers.
       deploy-manifest-gssweb.json
         Recipe draft. Request shape is official; this is not.

NIT Job Templates (Eric Honaker) — use these names in Jenkins:

  docs/deploy-request/NIT-GSS-BATCH-TEMPLATES.txt
  DEV paste: docs/fixes/JENKINS-ANSIBLE-GSS-BATCH-PASTE.txt
    devops_deploy_batch_gss_dev_win
    Jenkins towerServer Name: A00M1DNP
    (hostname Eric named is AWWXINNP — do not put that in Jenkins)

GSSWeb IIS Copy Files was what we asked for. NIT sent Windows
batch *_win templates. Do not invent GSSWeb-IIS-Deploy.
The official request sample is also Windows batch
(stop_server / deploy_cmp1) — do not paste those cmp names
as GSS unless NIT says they are yours.
CAT/PRD still need a Change Request.
No passwords in these files.

Collect-from-team list (what to ask NIT/GSS to deploy):

  docs/fixes/COLLECT-FROM-TEAM-TO-DEPLOY.txt
================================================================================
