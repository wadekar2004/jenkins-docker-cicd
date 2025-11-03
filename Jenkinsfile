pipeline {
  agent any

  environment {
    IMAGE_NAME = "aditya-ci-cd-webapp"
    IMAGE_TAG  = "latest"
    FULL_IMAGE = "${IMAGE_NAME}:${IMAGE_TAG}"
    # If you plan to push to DockerHub, set DOCKERHUB_USERNAME & DOCKERHUB_PASSWORD in Jenkins credentials
  }

  stages {

    stage('Checkout') {
      steps {
        checkout scm
      }
    }

    stage('Build Docker Image') {
      steps {
        script {
          // Build Docker image
          sh "docker build -t ${FULL_IMAGE} ."
        }
      }
    }

    stage('Run Container (stop old, run new)') {
      steps {
        script {
          // Stop and remove any previous container with same name
          sh '''
            if [ "$(docker ps -aq -f name=ci-cd-demo)" ]; then
              docker rm -f ci-cd-demo || true
            fi
            docker run -d --name ci-cd-demo -p 8080:80 ${FULL_IMAGE}
          '''
        }
      }
    }

    // Optional: push to DockerHub (commented out). To enable, add credentials in Jenkins and uncomment.
    /*
    stage('Push to DockerHub') {
      steps {
        withCredentials([usernamePassword(credentialsId: 'dockerhub-creds', usernameVariable: 'DH_USER', passwordVariable: 'DH_PASS')]) {
          sh 'echo $DH_PASS | docker login -u $DH_USER --password-stdin'
          sh "docker tag ${FULL_IMAGE} ${DH_USER}/${IMAGE_NAME}:${IMAGE_TAG}"
          sh "docker push ${DH_USER}/${IMAGE_NAME}:${IMAGE_TAG}"
        }
      }
    }
    */

  }

  post {
    always {
      echo "Pipeline finished. Check http://<your-host-ip>:8080"
    }
  }
}
