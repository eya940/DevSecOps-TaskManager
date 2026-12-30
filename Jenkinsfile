pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                echo 'Recuperation du projet depuis GitHub'
                checkout scm
            }
        }

        stage('Build') {
            steps {
                echo 'Compilation du projet avec Maven'
                sh 'chmod +x mvnw'
                sh './mvnw clean compile'
            }
        }

        stage('Test') {
            steps {
                echo 'Execution des tests unitaires avec H2'
                sh './mvnw test'
            }
        }

        stage('SonarQube Analysis') {
            steps {
                echo 'Analyse de la qualite du code avec SonarQube'
                withCredentials([string(credentialsId: 'sonarqube-token', variable: 'SONAR_TOKEN')]) {
                    sh '''
                        ./mvnw org.sonarsource.scanner.maven:sonar-maven-plugin:3.11.0.3922:sonar \
                        -Dsonar.projectKey=TaskManager \
                        -Dsonar.host.url=http://localhost:9000 \
                        -Dsonar.token=$SONAR_TOKEN
                    '''
                }
            }
        }

        stage('OWASP Dependency-Check') {
            steps {
                echo 'Analyse des dependances avec OWASP Dependency-Check'
                sh '''
                    ./mvnw org.owasp:dependency-check-maven:12.2.2:check \
                    -DautoUpdate=false \
                    -Dformat=HTML \
                    -DfailBuildOnCVSS=7
                '''
            }
            post {
                always {
                    archiveArtifacts artifacts: 'target/dependency-check-report.html',
                                     allowEmptyArchive: true
                }
            }
        }

        stage('Docker Build') {
            steps {
                echo 'Construction de l image Docker'
                sh 'docker build -t taskmanager:1.0 .'
            }
        }

        stage('Trivy Image Scan') {
            steps {
                echo 'Analyse des vulnerabilites de l image avec Trivy'
                sh '''
                    trivy image \
                        --cache-dir /home/eya/.cache/trivy \
                        --skip-db-update \
                        --skip-java-db-update \
                        --skip-version-check \
                        --scanners vuln \
                        --pkg-types os \
                        --severity HIGH,CRITICAL \
                        --format table \
                        --output target/trivy-report.txt \
                        taskmanager:1.0

                    cat target/trivy-report.txt
                '''
            }
            post {
                always {
                    archiveArtifacts artifacts: 'target/trivy-report.txt',
                                     allowEmptyArchive: true
                }
            }
        }

        stage('Docker Hub Push') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-credentials',
                    usernameVariable: 'DOCKERHUB_USERNAME',
                    passwordVariable: 'DOCKERHUB_TOKEN'
                )]) {
                    sh '''
                        set -eu
                        export DOCKER_CONFIG="$(mktemp -d)"
                        trap 'docker logout >/dev/null 2>&1 || true; rm -rf "$DOCKER_CONFIG"' EXIT

                        printf '%s' "$DOCKERHUB_TOKEN" | docker login                             --username "$DOCKERHUB_USERNAME" --password-stdin

                        docker tag taskmanager:1.0                             eyacharfi/taskmanager:build-${BUILD_NUMBER}

                        docker tag taskmanager:1.0                             eyacharfi/taskmanager:latest

                        docker push eyacharfi/taskmanager:build-${BUILD_NUMBER}
                        docker push eyacharfi/taskmanager:latest
                    '''
                }
            }
        }

    }

    post {
        success {
            echo 'Pipeline termine avec succes !'
        }
        failure {
            echo 'Echec du pipeline. Consultez les logs.'
        }
    }
}
