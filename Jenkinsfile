
pipeline {
    agent any

    stages {
        stage('Test Retry') {
            steps {
                retry(2) {
                    echo 'Testing build failure...'

                    // Intentionally fail the build
                    sh 'exit 1'
                }
            }
        }
    }

    post {
        failure {
            script {
                def job = currentBuild.rawBuild.parent

                job.setDisabled(true)
                job.save()

                echo 'Build failed twice. Job disabled!'
            }
        }
    }
}
