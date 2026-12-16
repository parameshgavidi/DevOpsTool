GSS Web release kit (same stamping as the DB Jenkinsfile).

Jenkins writeFile copies these into the GSSWebBuild workspace because
that job checks out gss-web-1, not DevOpsTool.

Placeholder: @RELEASE@  (whatever you type on the Jenkins RELEASE parameter)
Do not upload the templates. The job stamps them to
web-deploy-kit/target/ then jf rt upload to eir-1369-release.
