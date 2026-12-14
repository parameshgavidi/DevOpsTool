================================================================================
DEPLOY REQUEST — THIS FOLDER
File: docs/deploy-request/README.txt

FY26 Deploy Manifest and Deploy Request files live here.
Do not look in docs/fixes or docs/samples for these.

Open in this order:

  1. HOW-TO-CREATE-AND-USE-MANIFEST.txt
       Create deploy_manifest.json (recipe) from the FY26 sample.
       GSS first environment: SIT. Upload to Artifactory.
       Write DEPLOY_REQUEST (ticket, target_env sit).
       How the EBS pipeline uses both to launch Ansible.
       How this differs from GSS Ansible Connection Test extraVars.

     HOW-TO-UPLOAD-MANIFEST-TO-ARTIFACTORY.txt
       Stamp deploy_manifest.json from the template (__VERSION__)
       so it matches RELEASE-SNAPSHOT, then jf rt upload.
       Do not upload the SIT request JSON.
       Template: deploy_manifest.json.template
       Stamp:    stamp-deploy-manifest.bat

  2. DEPLOY-MANIFEST-AND-REQUEST-BEGINNER.txt
       Who / where / how. Kitchen picture. Q4 field table.

  3. DEPLOY-REQUEST-OFFICIAL-SAMPLE.txt
       Mahmoud email: Sample deploy request for windows batch.
       Field by field. What to copy, what NOT to copy.

  4. JSON (official keys — copy these, do not invent names)
       deploy-request-official-windows-batch.json
         jpetstore EIR 9999, CAT, Windows batch (their sample)
       deploy-request-sit.json
         GSS 1369. First run. target_env sit. 1.0-SNAPSHOT.
       deploy-request-dev.json
       deploy-request-cat.json
       deploy-request-prd.json
         Same keys. CAT/PRD need a Change Request.
       NIT-PAYLOAD-MANIFEST.json.txt
       payload-manifest.example.json
         NIT zip-root manifest.json (stop_services, files, …).
         NOT the FY26 Artifactory recipe. ExtraVar: manifest_name.

       deploy_manifest.json
         Upload-ready recipe. SIT first. Official filename.
         Maps still list sit/dev/cat/prd. Fill SIT host/DB
         with NIT. Do not invent hostnames.
       deploy-manifest-gss-official-shape.json
         Same JSON plus Git notes. Confirm map key names
         with NIT (batch_windows_template_map is a guess).
       deploy-manifest-gssweb.json
         Older IIS-field draft. Not the FY26 sample shape.
         Keep until NIT confirms; do not upload this as the
         Release Bundle recipe.

NIT Job Templates (Eric Honaker) — use these names in Jenkins:

  docs/deploy-request/NIT-GSS-BATCH-TEMPLATES.txt
  DEV paste: docs/fixes/GSS-ANSIBLE-BATCH-FULL-SCRIPT.txt
    devops_deploy_batch_gss_dev_win
    Jenkins towerServer Name: Tower AWXWINNP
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
