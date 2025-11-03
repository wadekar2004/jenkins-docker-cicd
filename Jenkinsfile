pipeline {
    agent any

    environment {
        IMAGE_NAME = "webapp-cicd"
    }

    stages {
        stage('Clone Repository') {
            steps {
                echo "Cloning repository..."
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                echo "Building Docker image..."
                sh 'docker build -t ${IMAGE_NAME}:latest .'
            }
        }

        stage('Run Container') {
            steps {
                echo "Running Docker container..."
                // Stop old container if exists, then run new one
                sh '''
                docker ps -q --filter "name=webapp-container" | grep -q . && docker stop webapp-container || true
                docker run -d -p 8080:80 --name webapp-container ${IMAGE_NAME}:latest
                '''
            }
        }
    }

    post {
        success {
            echo "✅ Deployment Successful!"
        }
        failure {
            echo "❌ Build Failed!"
        }
    }
}
