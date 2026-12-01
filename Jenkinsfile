
pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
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

    post {
        failure {
            script {
                def job = currentBuild.rawBuild.parent
                job.setDisabled(true)
                job.save()
                echo 'Two attempts failed. Pipeline job disabled.'
            }
        }
    }
}
stage('Build Docker Image') {
    steps {
        retry(2) {
            sh 'docker build -t nodeimage .'
            sh 'exit 1'
        }
    }
}
