
pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                echo 'Checking out source code'
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                retry(2) {
                    sh 'docker build -t nodeimage .'
                }
            }
        }

        stage('Run Docker Container') {
            steps {
                sh 'docker rm -f node-container || true'
                sh 'docker run -d -p 3000:3000 --name node-container nodeimage'
            }
        }
    }
}
