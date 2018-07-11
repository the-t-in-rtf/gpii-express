pipeline {
    agent { dockerfile true }

    stages {
        stage('Test') {
            steps {
                sh 'cd /app && npm test'
            }
        }
    }
}
