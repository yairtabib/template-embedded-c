// Standard Jenkinsfile — securingsam embedded C projects
// Stages: lint -> build -> unit tests -> integration -> E2E gate
// All credentials must come from Jenkins credential store — NEVER hardcode

@Library('securingsam-shared-pipeline') _

pipeline {
    agent any

    options {
        buildDiscarder(logRotator(numToKeepStr: '20'))
        timeout(time: 45, unit: 'MINUTES')
        timestamps()
        disableConcurrentBuilds()
    }

    environment {
        BUILD_TYPE = 'Debug'
        ASAN_OPTIONS = 'abort_on_error=1:detect_leaks=1'
        UBSAN_OPTIONS = 'abort_on_error=1:print_stacktrace=1'
    }

    stages {
        stage('Lint') {
            steps {
                sh '''
                    cppcheck --enable=all --error-exitcode=1 \
                        --suppress=missingIncludeSystem \
                        src/
                    run-clang-tidy -p build/ src/ || true
                '''
            }
        }

        stage('Build') {
            parallel {
                stage('Build (Debug + ASan)') {
                    steps {
                        sh '''
                            cmake -B build -S . \
                                -DCMAKE_BUILD_TYPE=Debug \
                                -DENABLE_SANITIZERS=ON \
                                -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
                            cmake --build build --parallel "$(nproc)"
                        '''
                    }
                }
                stage('Build (Release)') {
                    steps {
                        sh '''
                            cmake -B build-release -S . \
                                -DCMAKE_BUILD_TYPE=Release
                            cmake --build build-release --parallel "$(nproc)"
                        '''
                    }
                }
            }
        }

        stage('Unit Tests') {
            steps {
                sh '''
                    cd build
                    ctest -L unit --output-on-failure -j "$(nproc)"
                '''
            }
            post {
                always {
                    junit 'build/test-results/unit/*.xml'
                }
            }
        }

        stage('Integration Tests') {
            steps {
                sh '''
                    cd build
                    ctest -L integration --output-on-failure -j 4
                '''
            }
            post {
                always {
                    junit 'build/test-results/integration/*.xml'
                }
            }
        }

        stage('E2E Gate') {
            when {
                anyOf {
                    branch 'main'
                    branch 'release/*'
                }
            }
            steps {
                /* E2E tests run against real hardware via Koala lab.
                 * Credentials injected from Jenkins credential store. */
                withCredentials([
                    string(credentialsId: 'koala-token', variable: 'KOALA_TOKEN'),
                    string(credentialsId: 'koala-username', variable: 'KOALA_USERNAME')
                ]) {
                    sh '''
                        cd build
                        ctest -L e2e --output-on-failure
                    '''
                }
            }
        }
    }

    post {
        always {
            archiveArtifacts artifacts: 'build/**/*.log', allowEmptyArchive: true
            cleanWs()
        }
        failure {
            /* Notify via Slack once Slack MCP is integrated */
            echo "Build failed — check logs above"
        }
    }
}
