pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build and Deploy') {
            steps {
                retry(2) {
                    sh 'docker build -t nodeimage .'
                    sh 'docker rm -f node-container || true'
                    sh 'docker run -d -p 3000:3000 --name node-container nodeimage'
                }
            }
        }
    }

    post {
        failure {
            withCredentials([usernamePassword(
                credentialsId: 'jenkins-api',
                usernameVariable: 'JENKINS_USER',
                passwordVariable: 'JENKINS_TOKEN'
            )]) {
                sh '''
                    curl -X POST \
                    -u "$JENKINS_USER:$JENKINS_TOKEN" \
                    "$JENKINS_URL/job/$JOB_NAME/disable"
                '''
            }
        }
    }
}
