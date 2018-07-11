pipeline {
    agent {
        label "docker"
    }

    environment {
        TEMP_ID = "${env.JOB_NAME}-${env.GIT_COMMIT}"
    }

    stages {
        stage("Build") {
            steps {
                sh "docker build -t ${env.TEMP_ID} ."
            }
        }

        stage("Test") {
            steps {
                sh "docker run --rm -ti ${env.TEMP_ID} npm test"
            }
        }
    }

    post {
        always {
            sh "docker image rm ${env.TEMP_ID}"
        }
    }
}
