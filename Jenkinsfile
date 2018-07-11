pipeline {
    agent {
        label "docker"
    }

    environment {
        TEMP_ID = '${JOB_NAME}-${GIT_COMMIT}'
    }

    stages {
        stage('Build') {
            steps {
                sh 'docker build -t ${TEMP_ID} .'
            }
        }

        stage('Test') {
            steps {
                sh 'docker run --rm -ti ${TEMP_ID} npm test'
            }
        }
    }

    post {
        always {
            sh 'docker image rm ${TEMP_ID}'
        }
    }
}
