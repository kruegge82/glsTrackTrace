cd /usr/local/bin
# download Jar from https://oss.sonatype.org/content/repositories/snapshots/org/openapitools/openapi-generator-cli/7.12.0-SNAPSHOT/

#mvn install:install-file -DgroupId=org.openapitools -DartifactId=openapi-generator-cli -Dversion=7.13.0-SNAPSHOT -Dpackaging=jar -Dfile=/Users/jahn/Documents/Downloads/openapi-generator-cli-7.12.0-20250227.103744-70.jar
#echo "export OPENAPI_GENERATOR_VERSION=7.12.0-SNAPSHOT" >> ~/.bashrc
#source ~/.bashrc
openapi-generator-cli.sh version
# davor swagger genutzt
./openapi-generator-cli.sh generate -i /Users/jahn/PhpstormProjects/glsTrackTrace/ecitrackandtrace.yaml -g php -o /Users/jahn/PhpstormProjects/glsTrackTrace --additional-properties=composerPackageName=kruegge82/glsTrackTrace,invokerPackage=kruegge82\\\glsTrackTrace --skip-validate-spec
rm -rf /Users/jahn/PhpstormProjects/glsTrackTrace/test


# anspassungen Article longtext "maxLength": 255, entfernen