pipeline {
    agent {
        dockerfile true
        label "docker"
    }

    stages {
        stage('Test') {
            steps {
                sh 'cd /app && npm test'
            }
        }
    }
}
