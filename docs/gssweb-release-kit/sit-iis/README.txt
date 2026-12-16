SIT IIS deployment package (separate Artifactory folder from the website zip).

Website zip (GSSWebBuild):
  eir-1369-release/gov/usps/eir1369/application/gssweb/<RELEASE>/gssweb-<RELEASE>.zip

This package:
  eir-1369-release/gov/usps/eir1369/application/sit-iis/<RELEASE>/SIT-IIS-Deployment-Package-<RELEASE>.zip

Do not mix this zip into application/gssweb. Scripts and JSON inside the zip
are NIT/IIS helpers (stop, backup, copy, start, validate, rollback).
