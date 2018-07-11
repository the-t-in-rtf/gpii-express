pipeline {
    agent {
        label "docker"
    }

    stages {
        stage('Build') {
            steps {
                sh 'docker build -t ${BUILD_TAG} .'
            }
        }

        stage('Test') {
            steps {
                sh 'docker run --rm -ti ${BUILD_TAG} npm test'
            }
        }
    }

    post {
        always {
            sh 'docker image rm ${BUILD_TAG}'
        }
    }
}
