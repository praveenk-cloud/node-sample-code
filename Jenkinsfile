stage('Build Docker Image') {
    steps {
        retry(2) {
            sh 'docker build -t nodeimage .'
            sh 'exit 1'
        }
    }
}
