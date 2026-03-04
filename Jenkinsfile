pipeline {
    agent any

    environment {
        DOCKER_IMAGE = "ci-cd-node-app"
    }

    stages {

        stage('Clone Repository') {
            steps {
                git 'https://github.com/YOUR_USERNAME/YOUR_REPO.git'
            }
        }

        stage('Install Dependencies') {
            steps {
                sh 'npm install'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t $DOCKER_IMAGE .'
            }
        }

        stage('Run Container') {
            steps {
                sh '''
                docker stop node-container || true
                docker rm node-container || true
                docker run -d -p 3000:3000 --name node-container $DOCKER_IMAGE
                '''
            }
        }
    }
}
