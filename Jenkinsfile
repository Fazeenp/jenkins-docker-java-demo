pipeline {
  agent any

  environment {
    DOCKERHUB_USER = "fazeenp"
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
        bat 'mvn clean package'
      }
    }

    stage('Build Docker Image') {
      steps {
        bat 'docker build -t %IMAGE_NAME% .'
      }
    }

    stage('Login and Push to Docker Hub') {
      steps {
        withCredentials([usernamePassword(credentialsId: 'dockerhub', usernameVariable: 'USER', passwordVariable: 'PASS')]) {
          bat 'echo %PASS% | docker login -u %USER% --password-stdin'
          bat 'docker push %IMAGE_NAME%'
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
