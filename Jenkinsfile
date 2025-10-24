pipeline {
    agent any
    environment {
        REGISTRY = 'docker.io/yourdockerhubusername/autoflix'
    }
    stages {
        stage('Checkout') {
            steps {
                git 'https://github.com/yourusername/autoflix-devops-pipeline.git'
            }
        }
        stage('Build') {
            steps {
                sh 'mvn clean package -DskipTests'
            }
        }
        stage('Docker Build & Push') {
            steps {
                sh 'docker build -t $REGISTRY:latest .'
                sh 'docker push $REGISTRY:latest'
            }
        }
        stage('Deploy to Kubernetes') {
            steps {
                sh 'kubectl apply -f k8s/'
            }
        }
    }
    post {
        always {
            echo 'Build & Deployment complete!'
        }
    }
}
