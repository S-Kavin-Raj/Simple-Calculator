
pipeline {
    agent any

    environment {
        IMAGE_NAME = 'simple-calculator'
        CONTAINER_NAME = 'calculator-app'
        HOST_PORT = '8081'
    }

    stages {
        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/S-Kavin-Raj/Simple-Calculator.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t simple-calculator:${BUILD_NUMBER} .'
            }
        }

        stage('Deploy Application') {
            steps {
                sh '''
                    docker rm -f calculator-app || true

                    docker run -d \
                    --name calculator-app \
                    -p 8081:80 \
                    --restart unless-stopped \
                    simple-calculator:${BUILD_NUMBER}
                '''
            }
        }

        stage('Verify Deployment') {
            steps {
                sh 'docker ps'
                sh 'curl -fsS http://localhost:8081/'
            }
        }
    }

    post {
        success {
            echo 'Calculator deployed successfully!'
        }

        failure {
            echo 'Deployment failed. Check console output.'
        }
    }
}
