GSS Web release kit (same stamping as the DB Jenkinsfile).

Jenkins writeFile copies these into the GSSWebBuild workspace because
that job checks out gss-web-1, not DevOpsTool.

Placeholder: @RELEASE@  (example A9.3.0001)
Do not upload the templates. The job stamps them to
web-deploy-kit/target/ then jf rt upload to eir-1369-release.
