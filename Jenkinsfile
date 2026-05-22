pipeline {
    agent any

    environment {
        CONTAINER_NAME = "nest-app"    
        IMAGE_NAME = "nest-image"
        EMAIL = "dk6589010@gmail.com"
        PORT = "3000"
    }

    stages {
        stage('Clone Repo'){
            steps{
                git branch: 'main', url: 'https://github.com/dkwebdev/nest-js-api'
            }
        }

        stage('Build Docker Image') {
            steps {
               sh "docker build -t ${IMAGE_NAME} ."
            }
        }

        stage('Stop & Remove Previous Container') {
            steps {
                sh "docker stop ${CONTAINER_NAME} || true"
                sh "docker rm ${CONTAINER_NAME} || true"
            }
        }

        stage('Docker COntainer Run') {
            steps {
                sh '''
                docker run -d -p ${PORT}:${PORT} --name ${CONTAINER_NAME} ${IMAGE_NAME} 
                ''' 
            }
        }  

        stage('Send Email Notification') {
            steps {
               emailext  (
                subject: 'Deployment Successful', 
                body: "The NestJS application has been successfully deployed and is running on port ${PORT}. http://43.205.140.222:${PORT}/", 
                to: "${EMAIL}"   
               ) 
            }
        }  
    }
}