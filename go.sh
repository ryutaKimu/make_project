#!/bin/bash
targetDir="../"
projectName=$1
input=$2
projectRoot="${targetDir}${projectName}"
mainGoPath="${projectRoot}/cmd/myapp"
internal="${projectRoot}/internal/"

mkdir -p  "$mainGoPath" "$internal" "${internal}/handler/" "${internal}/service/" "${internal}/repository/"
mainGoFile="${mainGoPath}/main.${input}"
echo "package main" >${mainGoFile}
mkdir -p "${projectRoot}/pkg" "${projectRoot}/config"
touch "${projectRoot}/go.mod"
touch "${projectRoot}/go.sum"
touch "${projectRoot}/.gitignore"

