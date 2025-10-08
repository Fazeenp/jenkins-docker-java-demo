pipeline {
  agent any

  environment {
    DOCKERHUB_USER = "your_dockerhub_username" // Replace this!
    IMAGE_NAME = "${DOCKERHUB_USER}/jenkins-docker-java-demo:${GIT_COMMIT}"
  }

  stages {
    stage('Checkout') {
      steps {
        checkout scm
      }
    }

    stage('Build Jar') {
      steps {
        sh 'mvn clean package'
      }
    }

    stage('Build Docker Image') {
      steps {
        sh 'docker build -t $IMAGE_NAME .'
      }
    }

    stage('Login and Push to Docker Hub') {
      steps {
        withCredentials([usernamePassword(credentialsId: 'dockerhub', usernameVariable: 'USER', passwordVariable: 'PASS')]) {
          sh 'echo $PASS | docker login -u $USER --password-stdin'
          sh 'docker push $IMAGE_NAME'
        }
      }
    }
  }

  post {
    always {
      cleanWs()
    }
  }
}
