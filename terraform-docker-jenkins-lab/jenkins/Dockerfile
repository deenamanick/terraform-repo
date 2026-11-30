FROM jenkins/jenkins:lts-jdk17

# Keep the setup wizard enabled so initialAdminPassword is generated
# at /var/jenkins_home/secrets/initialAdminPassword
ENV JAVA_OPTS="-Djenkins.install.runSetupWizard=true"

EXPOSE 8080 50000

