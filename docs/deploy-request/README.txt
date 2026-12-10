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

GSSWeb is IIS Copy Files. The official sample is Windows batch
(stop_server / deploy_cmp1). Do not mix them.
CAT/PRD still need a Change Request.
No passwords in these files.
================================================================================
