#!/usr/bin/env bash
set -euo pipefail

mvn -q -DskipTests package

tomcat_dir="/tmp/apache-tomcat-9.0.85"
if [[ ! -x "$tomcat_dir/bin/catalina.sh" ]]; then
  tar -xzf apache-tomcat-9.0.85.tar.gz -C /tmp
fi

cp target/loja-web-sessao.war "$tomcat_dir/webapps/loja-web-sessao.war"
exec "$tomcat_dir/bin/catalina.sh" run
