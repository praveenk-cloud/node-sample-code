
pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                retry(2) {
                    script {
                        echo 'Running build...'
                        sh 'docker build -t nodeimage .'
                    }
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

                echo 'Build failed twice. Jenkins job disabled!'
            }
        }
    }
}
