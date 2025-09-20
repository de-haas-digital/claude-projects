# CI/CD Integration: Enterprise Deployment and Automation

## Overview

The Installation System's CI/CD integration extends the Installation-as-Testing paradigm to enterprise environments, enabling automated deployment, continuous validation, and systematic improvement across development, staging, and production environments.

## Integration Architecture

### Pipeline Integration Philosophy

The Installation-as-Testing paradigm transforms CI/CD pipelines from simple deployment scripts into intelligent, self-improving installation systems that:

- **Validate environments automatically** before deployment
- **Deploy with real-time validation** and gap detection
- **Improve continuously** based on deployment experience
- **Scale seamlessly** across environments and infrastructure types

### Core Integration Components

#### 1. Headless Installation Engine
Automated installation execution without user interaction while maintaining full validation and improvement capabilities.

#### 2. Configuration Management System
Environment-specific deployment configurations that adapt to different infrastructure requirements.

#### 3. Validation and Monitoring Integration
Comprehensive validation that integrates with existing monitoring and alerting systems.

#### 4. Continuous Improvement Pipeline
Automated capture and integration of deployment experience into systematic improvements.

## Platform-Specific Integration

### GitHub Actions Integration

#### Basic Integration Workflow
```yaml
name: Claude Projects Deployment
on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main]

env:
  CLAUDE_PROJECTS_VERSION: "latest"
  INSTALLATION_TIMEOUT: 300

jobs:
  environment-validation:
    runs-on: ubuntu-latest
    outputs:
      environment-ready: ${{ steps.env-check.outputs.ready }}
      config-hash: ${{ steps.config.outputs.hash }}

    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Setup Claude Code
        uses: anthropic/setup-claude@v1
        with:
          version: ${{ env.CLAUDE_PROJECTS_VERSION }}

      - name: Validate environment
        id: env-check
        run: |
          claude /install-headless --validate-environment --config configs/${{ github.ref_name }}.json
          echo "ready=true" >> $GITHUB_OUTPUT

      - name: Generate configuration hash
        id: config
        run: |
          CONFIG_HASH=$(sha256sum configs/${{ github.ref_name }}.json | cut -d' ' -f1)
          echo "hash=$CONFIG_HASH" >> $GITHUB_OUTPUT

  installation-matrix:
    needs: environment-validation
    if: needs.environment-validation.outputs.environment-ready == 'true'
    runs-on: ${{ matrix.os }}
    strategy:
      fail-fast: false
      matrix:
        os: [ubuntu-latest, macos-latest, windows-latest]
        config: [minimal, standard, complete]
        include:
          - os: ubuntu-latest
            config: enterprise
          - os: macos-latest
            config: development

    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Setup Claude Code
        uses: anthropic/setup-claude@v1

      - name: Cache installation components
        uses: actions/cache@v4
        with:
          path: |
            ~/.claude/cache
            ~/.claude/components
          key: claude-projects-${{ matrix.config }}-${{ needs.environment-validation.outputs.config-hash }}
          restore-keys: |
            claude-projects-${{ matrix.config }}-
            claude-projects-

      - name: Install claude-projects
        id: installation
        run: |
          claude /install-headless \
            --config configs/${{ matrix.config }}.json \
            --parallel \
            --timeout ${{ env.INSTALLATION_TIMEOUT }} \
            --output-format json \
            --log-level info > installation-${{ matrix.os }}-${{ matrix.config }}.json

      - name: Validate installation
        run: |
          claude /validate-installation \
            --comprehensive \
            --performance-baseline \
            --output-format json > validation-${{ matrix.os }}-${{ matrix.config }}.json

      - name: Run integration tests
        run: |
          claude /validate-installation \
            --integration-tests \
            --include-performance \
            --output-format junit > tests-${{ matrix.os }}-${{ matrix.config }}.xml

      - name: Upload results
        uses: actions/upload-artifact@v4
        if: always()
        with:
          name: installation-results-${{ matrix.os }}-${{ matrix.config }}
          path: |
            installation-*.json
            validation-*.json
            tests-*.xml

      - name: Publish test results
        uses: dorny/test-reporter@v1
        if: always()
        with:
          name: Installation Tests (${{ matrix.os }}-${{ matrix.config }})
          path: tests-*.xml
          reporter: java-junit
          fail-on-error: false

  deployment-validation:
    needs: [environment-validation, installation-matrix]
    runs-on: ubuntu-latest
    if: github.ref == 'refs/heads/main'

    steps:
      - name: Download all artifacts
        uses: actions/download-artifact@v4

      - name: Aggregate results
        run: |
          python3 scripts/aggregate-installation-results.py \
            --input-dir . \
            --output installation-summary.json \
            --format json

      - name: Validate deployment readiness
        run: |
          python3 scripts/validate-deployment.py \
            --results installation-summary.json \
            --threshold 95 \
            --output deployment-approval.json

      - name: Create deployment report
        run: |
          python3 scripts/create-deployment-report.py \
            --results installation-summary.json \
            --template templates/deployment-report.md \
            --output deployment-report.md

      - name: Comment on PR
        if: github.event_name == 'pull_request'
        uses: actions/github-script@v7
        with:
          script: |
            const fs = require('fs');
            const report = fs.readFileSync('deployment-report.md', 'utf8');
            github.rest.issues.createComment({
              issue_number: context.issue.number,
              owner: context.repo.owner,
              repo: context.repo.repo,
              body: report
            });
```

#### Advanced GitHub Actions with Multi-Environment Deployment
```yaml
name: Multi-Environment Deployment Pipeline
on:
  workflow_dispatch:
    inputs:
      environment:
        description: 'Target environment'
        required: true
        type: choice
        options: [development, staging, production]
      deployment-type:
        description: 'Deployment type'
        required: true
        type: choice
        options: [standard, rollback, hotfix]

jobs:
  environment-preparation:
    runs-on: ubuntu-latest
    environment: ${{ github.event.inputs.environment }}

    steps:
      - name: Prepare environment configuration
        run: |
          echo "Preparing ${{ github.event.inputs.environment }} deployment"

          # Environment-specific preparation
          case "${{ github.event.inputs.environment }}" in
            development)
              echo "INSTALLATION_CONFIG=dev-full.json" >> $GITHUB_ENV
              echo "VALIDATION_LEVEL=comprehensive" >> $GITHUB_ENV
              echo "MONITORING_ENABLED=true" >> $GITHUB_ENV
              ;;
            staging)
              echo "INSTALLATION_CONFIG=staging-standard.json" >> $GITHUB_ENV
              echo "VALIDATION_LEVEL=production" >> $GITHUB_ENV
              echo "MONITORING_ENABLED=true" >> $GITHUB_ENV
              ;;
            production)
              echo "INSTALLATION_CONFIG=prod-minimal.json" >> $GITHUB_ENV
              echo "VALIDATION_LEVEL=production" >> $GITHUB_ENV
              echo "MONITORING_ENABLED=true" >> $GITHUB_ENV
              ;;
          esac

      - name: Validate deployment window
        run: |
          python3 scripts/validate-deployment-window.py \
            --environment ${{ github.event.inputs.environment }} \
            --type ${{ github.event.inputs.deployment-type }}

  deployment-execution:
    needs: environment-preparation
    runs-on: ubuntu-latest
    environment: ${{ github.event.inputs.environment }}

    steps:
      - name: Deploy with monitoring
        run: |
          # Start deployment monitoring
          curl -X POST "$MONITORING_WEBHOOK" \
            -H "Content-Type: application/json" \
            -d '{
              "event": "deployment_started",
              "environment": "${{ github.event.inputs.environment }}",
              "type": "${{ github.event.inputs.deployment-type }}",
              "timestamp": "'$(date -u +%Y-%m-%dT%H:%M:%SZ)'"
            }'

          # Execute deployment
          claude /install-headless \
            --config configs/${{ env.INSTALLATION_CONFIG }} \
            --environment ${{ github.event.inputs.environment }} \
            --parallel \
            --timeout 600 \
            --monitoring-webhook "$MONITORING_WEBHOOK" \
            --output-format json > deployment-result.json

      - name: Post-deployment validation
        run: |
          claude /validate-installation \
            --level ${{ env.VALIDATION_LEVEL }} \
            --environment ${{ github.event.inputs.environment }} \
            --monitoring-integration \
            --output-format json > validation-result.json

      - name: Health check and monitoring setup
        run: |
          # Set up continuous monitoring
          claude /setup-monitoring \
            --environment ${{ github.event.inputs.environment }} \
            --alerts-enabled \
            --performance-tracking \
            --output-format json > monitoring-setup.json

      - name: Notify deployment completion
        run: |
          curl -X POST "$MONITORING_WEBHOOK" \
            -H "Content-Type: application/json" \
            -d '{
              "event": "deployment_completed",
              "environment": "${{ github.event.inputs.environment }}",
              "status": "success",
              "timestamp": "'$(date -u +%Y-%m-%dT%H:%M:%SZ)'"
            }'
```

### Jenkins Integration

#### Declarative Pipeline Integration
```groovy
pipeline {
    agent none

    environment {
        CLAUDE_PROJECTS_VERSION = 'latest'
        INSTALLATION_TIMEOUT = '300'
        MONITORING_ENABLED = 'true'
    }

    parameters {
        choice(
            name: 'ENVIRONMENT',
            choices: ['development', 'staging', 'production'],
            description: 'Target environment for deployment'
        )
        choice(
            name: 'DEPLOYMENT_TYPE',
            choices: ['standard', 'blue-green', 'canary', 'rollback'],
            description: 'Deployment strategy'
        )
        booleanParam(
            name: 'SKIP_TESTS',
            defaultValue: false,
            description: 'Skip integration tests'
        )
    }

    stages {
        stage('Environment Validation') {
            agent any

            steps {
                script {
                    env.CONFIG_FILE = "${params.ENVIRONMENT}-${params.DEPLOYMENT_TYPE}.json"
                    env.VALIDATION_LEVEL = params.ENVIRONMENT == 'production' ? 'production' : 'comprehensive'
                }

                sh """
                    echo "Validating environment: ${params.ENVIRONMENT}"
                    claude /install-headless --validate-environment \\
                        --config configs/${env.CONFIG_FILE} \\
                        --output-format json > environment-validation.json
                """

                publishHTML([
                    allowMissing: false,
                    alwaysLinkToLastBuild: true,
                    keepAll: true,
                    reportDir: '.',
                    reportFiles: 'environment-validation.json',
                    reportName: 'Environment Validation'
                ])
            }
        }

        stage('Parallel Installation Testing') {
            parallel {
                stage('Standard Installation') {
                    agent any
                    steps {
                        sh """
                            claude /install-headless \\
                                --config configs/standard.json \\
                                --parallel \\
                                --timeout ${env.INSTALLATION_TIMEOUT} \\
                                --output-format json > standard-installation.json
                        """

                        sh """
                            claude /validate-installation \\
                                --level ${env.VALIDATION_LEVEL} \\
                                --output-format junit > standard-validation.xml
                        """
                    }
                    post {
                        always {
                            publishTestResults testResultsPattern: 'standard-validation.xml'
                            archiveArtifacts artifacts: 'standard-*.json'
                        }
                    }
                }

                stage('Minimal Installation') {
                    agent any
                    steps {
                        sh """
                            claude /install-headless \\
                                --config configs/minimal.json \\
                                --timeout ${env.INSTALLATION_TIMEOUT} \\
                                --output-format json > minimal-installation.json
                        """

                        sh """
                            claude /validate-installation \\
                                --level essential \\
                                --output-format junit > minimal-validation.xml
                        """
                    }
                    post {
                        always {
                            publishTestResults testResultsPattern: 'minimal-validation.xml'
                            archiveArtifacts artifacts: 'minimal-*.json'
                        }
                    }
                }

                stage('Complete Installation') {
                    agent any
                    when {
                        not { params.SKIP_TESTS }
                    }
                    steps {
                        sh """
                            claude /install-headless \\
                                --config configs/complete.json \\
                                --parallel \\
                                --timeout 450 \\
                                --output-format json > complete-installation.json
                        """

                        sh """
                            claude /validate-installation \\
                                --level comprehensive \\
                                --include-performance \\
                                --output-format junit > complete-validation.xml
                        """
                    }
                    post {
                        always {
                            publishTestResults testResultsPattern: 'complete-validation.xml'
                            archiveArtifacts artifacts: 'complete-*.json'
                        }
                    }
                }
            }
        }

        stage('Deployment Strategy Execution') {
            agent any
            when {
                anyOf {
                    environment name: 'ENVIRONMENT', value: 'staging'
                    environment name: 'ENVIRONMENT', value: 'production'
                }
            }

            steps {
                script {
                    switch(params.DEPLOYMENT_TYPE) {
                        case 'blue-green':
                            sh """
                                echo "Executing Blue-Green deployment"
                                claude /deploy-blue-green \\
                                    --config configs/${env.CONFIG_FILE} \\
                                    --environment ${params.ENVIRONMENT} \\
                                    --monitoring-enabled \\
                                    --output-format json > blue-green-deployment.json
                            """
                            break

                        case 'canary':
                            sh """
                                echo "Executing Canary deployment"
                                claude /deploy-canary \\
                                    --config configs/${env.CONFIG_FILE} \\
                                    --environment ${params.ENVIRONMENT} \\
                                    --percentage 10 \\
                                    --monitoring-enabled \\
                                    --output-format json > canary-deployment.json
                            """
                            break

                        case 'rollback':
                            sh """
                                echo "Executing Rollback deployment"
                                claude /deploy-rollback \\
                                    --environment ${params.ENVIRONMENT} \\
                                    --target-version previous \\
                                    --output-format json > rollback-deployment.json
                            """
                            break

                        default:
                            sh """
                                echo "Executing Standard deployment"
                                claude /install-headless \\
                                    --config configs/${env.CONFIG_FILE} \\
                                    --environment ${params.ENVIRONMENT} \\
                                    --parallel \\
                                    --monitoring-enabled \\
                                    --output-format json > standard-deployment.json
                            """
                    }
                }
            }

            post {
                always {
                    archiveArtifacts artifacts: '*-deployment.json'
                }
            }
        }

        stage('Post-Deployment validation') {
            agent any

            steps {
                sh """
                    echo "Running post-deployment validation"
                    claude /validate-installation \\
                        --level production \\
                        --environment ${params.ENVIRONMENT} \\
                        --include-monitoring \\
                        --output-format json > post-deployment-validation.json
                """

                sh """
                    echo "Setting up continuous monitoring"
                    claude /setup-monitoring \\
                        --environment ${params.ENVIRONMENT} \\
                        --alerts-enabled \\
                        --performance-tracking \\
                        --output-format json > monitoring-setup.json
                """
            }

            post {
                always {
                    archiveArtifacts artifacts: 'post-deployment-*.json, monitoring-*.json'
                }

                success {
                    script {
                        // Send success notification
                        if (env.MONITORING_ENABLED == 'true') {
                            sh """
                                curl -X POST "\$MONITORING_WEBHOOK" \\
                                    -H "Content-Type: application/json" \\
                                    -d '{
                                        "event": "deployment_success",
                                        "environment": "${params.ENVIRONMENT}",
                                        "deployment_type": "${params.DEPLOYMENT_TYPE}",
                                        "timestamp": "'$(date -u +%Y-%m-%dT%H:%M:%SZ)'"
                                    }'
                            """
                        }
                    }
                }

                failure {
                    script {
                        // Send failure notification and trigger rollback if needed
                        if (params.ENVIRONMENT == 'production') {
                            sh """
                                echo "Production deployment failed, initiating automatic rollback"
                                claude /deploy-rollback \\
                                    --environment production \\
                                    --automatic \\
                                    --output-format json > emergency-rollback.json
                            """
                        }
                    }
                }
            }
        }
    }

    post {
        always {
            // Aggregate all results
            sh """
                python3 scripts/aggregate-pipeline-results.py \\
                    --input-dir . \\
                    --output pipeline-summary.json \\
                    --environment ${params.ENVIRONMENT} \\
                    --deployment-type ${params.DEPLOYMENT_TYPE}
            """

            publishHTML([
                allowMissing: false,
                alwaysLinkToLastBuild: true,
                keepAll: true,
                reportDir: '.',
                reportFiles: 'pipeline-summary.json',
                reportName: 'Pipeline Summary'
            ])
        }

        success {
            emailext (
                subject: "Deployment Successful: ${params.ENVIRONMENT}",
                body: """
                    Deployment to ${params.ENVIRONMENT} completed successfully.

                    Deployment Type: ${params.DEPLOYMENT_TYPE}
                    Build Number: ${env.BUILD_NUMBER}
                    Duration: ${currentBuild.durationString}

                    View full results: ${env.BUILD_URL}
                """,
                to: "${env.DEPLOYMENT_EMAIL_LIST}"
            )
        }

        failure {
            emailext (
                subject: "Deployment Failed: ${params.ENVIRONMENT}",
                body: """
                    Deployment to ${params.ENVIRONMENT} failed.

                    Deployment Type: ${params.DEPLOYMENT_TYPE}
                    Build Number: ${env.BUILD_NUMBER}
                    Failure Stage: ${env.STAGE_NAME}

                    Please check the build logs: ${env.BUILD_URL}
                """,
                to: "${env.DEPLOYMENT_EMAIL_LIST}"
            )
        }
    }
}
```

### GitLab CI/CD Integration

#### Complete GitLab Pipeline
```yaml
variables:
  CLAUDE_PROJECTS_VERSION: "latest"
  INSTALLATION_TIMEOUT: "300"
  DOCKER_DRIVER: overlay2

stages:
  - validate
  - build
  - test
  - deploy
  - monitor

.installation_base: &installation_base
  image: anthropic/claude:$CLAUDE_PROJECTS_VERSION
  before_script:
    - claude --version
    - mkdir -p logs artifacts

.environment_matrix: &environment_matrix
  parallel:
    matrix:
      - ENVIRONMENT: [development, staging, production]
        CONFIG_TYPE: [minimal, standard, complete]

environment_validation:
  <<: *installation_base
  stage: validate

  script:
    - |
      echo "Validating environments and configurations"
      for env in development staging production; do
        for config in minimal standard complete; do
          echo "Validating $env-$config.json"
          claude /install-headless \
            --config configs/$env-$config.json \
            --dry-run \
            --validate-only \
            --output-format json > artifacts/validation-$env-$config.json
        done
      done

  artifacts:
    reports:
      junit: artifacts/validation-*.json
    paths:
      - artifacts/
    expire_in: 1 hour

installation_matrix:
  <<: *installation_base
  <<: *environment_matrix
  stage: test

  script:
    - |
      echo "Installing $ENVIRONMENT environment with $CONFIG_TYPE configuration"

      # Execute installation
      claude /install-headless \
        --config configs/$ENVIRONMENT-$CONFIG_TYPE.json \
        --parallel \
        --timeout $INSTALLATION_TIMEOUT \
        --output-format json \
        --log-level info > artifacts/install-$ENVIRONMENT-$CONFIG_TYPE.json

      # Validate installation
      claude /validate-installation \
        --comprehensive \
        --environment $ENVIRONMENT \
        --performance-baseline \
        --output-format json > artifacts/validation-$ENVIRONMENT-$CONFIG_TYPE.json

      # Run integration tests
      claude /validate-installation \
        --integration-tests \
        --output-format junit > artifacts/tests-$ENVIRONMENT-$CONFIG_TYPE.xml

  artifacts:
    reports:
      junit: artifacts/tests-*.xml
      performance: artifacts/validation-*.json
    paths:
      - artifacts/
      - logs/
    expire_in: 1 week

deployment_staging:
  <<: *installation_base
  stage: deploy
  environment:
    name: staging
    url: https://staging.example.com
  only:
    - develop
    - merge_requests

  script:
    - |
      echo "Deploying to staging environment"

      # Blue-green deployment to staging
      claude /deploy-blue-green \
        --config configs/staging-standard.json \
        --environment staging \
        --monitoring-enabled \
        --health-check-url https://staging.example.com/health \
        --output-format json > artifacts/staging-deployment.json

      # Post-deployment validation
      claude /validate-installation \
        --level production \
        --environment staging \
        --include-monitoring \
        --output-format json > artifacts/staging-validation.json

  artifacts:
    paths:
      - artifacts/
    expire_in: 1 month

deployment_production:
  <<: *installation_base
  stage: deploy
  environment:
    name: production
    url: https://production.example.com
  only:
    - main
  when: manual

  script:
    - |
      echo "Deploying to production environment"

      # Canary deployment to production
      claude /deploy-canary \
        --config configs/production-minimal.json \
        --environment production \
        --percentage 10 \
        --monitoring-enabled \
        --health-check-url https://production.example.com/health \
        --rollback-threshold 5 \
        --output-format json > artifacts/production-deployment.json

      # Monitor canary deployment
      sleep 300  # Wait 5 minutes

      # Validate canary performance
      claude /validate-deployment \
        --environment production \
        --deployment-type canary \
        --performance-threshold 0.95 \
        --error-rate-threshold 0.01 \
        --output-format json > artifacts/canary-validation.json

      # Full deployment if canary successful
      if [ "$(jq -r '.validation_result.status' artifacts/canary-validation.json)" = "success" ]; then
        echo "Canary validation successful, proceeding with full deployment"
        claude /deploy-complete \
          --environment production \
          --from-canary \
          --output-format json > artifacts/full-deployment.json
      else
        echo "Canary validation failed, initiating rollback"
        claude /deploy-rollback \
          --environment production \
          --automatic \
          --output-format json > artifacts/rollback.json
        exit 1
      fi

  artifacts:
    paths:
      - artifacts/
    expire_in: 3 months

monitoring_setup:
  <<: *installation_base
  stage: monitor
  parallel:
    matrix:
      - ENVIRONMENT: [staging, production]

  script:
    - |
      echo "Setting up monitoring for $ENVIRONMENT"

      # Configure continuous monitoring
      claude /setup-monitoring \
        --environment $ENVIRONMENT \
        --alerts-enabled \
        --performance-tracking \
        --error-tracking \
        --uptime-monitoring \
        --dashboard-enabled \
        --output-format json > artifacts/monitoring-$ENVIRONMENT.json

      # Set up automated health checks
      claude /setup-health-checks \
        --environment $ENVIRONMENT \
        --interval 60 \
        --timeout 30 \
        --retry-attempts 3 \
        --output-format json > artifacts/health-checks-$ENVIRONMENT.json

  artifacts:
    paths:
      - artifacts/
    expire_in: 1 month

# Scheduled monitoring and maintenance
.scheduled_base: &scheduled_base
  <<: *installation_base
  only:
    - schedules

health_check_daily:
  <<: *scheduled_base
  parallel:
    matrix:
      - ENVIRONMENT: [staging, production]

  script:
    - |
      echo "Running daily health check for $ENVIRONMENT"

      claude /validate-installation \
        --level comprehensive \
        --environment $ENVIRONMENT \
        --include-performance \
        --include-security \
        --output-format json > artifacts/daily-health-$ENVIRONMENT-$(date +%Y%m%d).json

      # Check for performance degradation
      claude /analyze-performance \
        --environment $ENVIRONMENT \
        --period 24h \
        --threshold-degradation 0.1 \
        --output-format json > artifacts/performance-analysis-$ENVIRONMENT-$(date +%Y%m%d).json

  artifacts:
    paths:
      - artifacts/
    expire_in: 1 month

update_check_weekly:
  <<: *scheduled_base

  script:
    - |
      echo "Running weekly update check"

      # Check for framework updates
      claude /check-updates \
        --include-security \
        --include-performance \
        --output-format json > artifacts/update-check-$(date +%Y%m%d).json

      # Generate update recommendations
      claude /generate-update-plan \
        --security-priority \
        --minimal-downtime \
        --output-format json > artifacts/update-plan-$(date +%Y%m%d).json

  artifacts:
    paths:
      - artifacts/
    expire_in: 3 months
```

## Container Integration

### Docker Integration

#### Multi-Stage Dockerfile
```dockerfile
# Stage 1: Base installation environment
FROM ubuntu:22.04 as base

# Install system dependencies
RUN apt-get update && apt-get install -y \
    curl \
    git \
    python3 \
    python3-pip \
    nodejs \
    npm \
    && rm -rf /var/lib/apt/lists/*

# Install Claude Code
RUN curl -sSL https://install.claude.ai | bash
ENV PATH="/root/.local/bin:$PATH"

# Stage 2: Development environment
FROM base as development

# Copy development configuration
COPY configs/development.json /opt/claude-projects-config.json

# Install development version
RUN claude /install-headless \
    --config /opt/claude-projects-config.json \
    --parallel \
    --timeout 300 \
    --output-format json > /opt/installation-log.json

# Validate development installation
RUN claude /validate-installation \
    --comprehensive \
    --output-format json > /opt/validation-log.json

# Stage 3: Production environment
FROM base as production

# Copy production configuration
COPY configs/production.json /opt/claude-projects-config.json

# Install production version (minimal)
RUN claude /install-headless \
    --config /opt/claude-projects-config.json \
    --parallel \
    --timeout 180 \
    --output-format json > /opt/installation-log.json

# Validate production installation
RUN claude /validate-installation \
    --level production \
    --output-format json > /opt/validation-log.json

# Remove development tools for production
RUN apt-get remove -y \
    curl \
    && apt-get autoremove -y \
    && rm -rf /var/lib/apt/lists/*

# Final stage selection
FROM ${BUILD_STAGE:-production} as final

# Set up runtime environment
ENV CLAUDE_PROJECTS_PATH=/opt/claude-projects
WORKDIR /opt/claude-projects

# Health check
HEALTHCHECK --interval=30s --timeout=10s --retries=3 \
  CMD claude /validate-installation --quick --output-format json || exit 1

# Default command
CMD ["claude", "/help"]
```

#### Docker Compose for Multi-Environment Testing
```yaml
version: '3.8'

services:
  claude-projects-dev:
    build:
      context: .
      target: development
      args:
        BUILD_STAGE: development
    environment:
      - CLAUDE_PROJECTS_ENV=development
      - LOG_LEVEL=debug
    volumes:
      - ./logs/development:/var/log/claude-projects
    ports:
      - "8080:8080"
    healthcheck:
      test: ["CMD", "claude", "/validate-installation", "--quick"]
      interval: 30s
      timeout: 10s
      retries: 3

  claude-projects-staging:
    build:
      context: .
      target: production
      args:
        BUILD_STAGE: production
    environment:
      - CLAUDE_PROJECTS_ENV=staging
      - LOG_LEVEL=info
    volumes:
      - ./logs/staging:/var/log/claude-projects
    ports:
      - "8081:8080"
    healthcheck:
      test: ["CMD", "claude", "/validate-installation", "--essential"]
      interval: 30s
      timeout: 10s
      retries: 3

  claude-projects-prod:
    build:
      context: .
      target: production
      args:
        BUILD_STAGE: production
    environment:
      - CLAUDE_PROJECTS_ENV=production
      - LOG_LEVEL=warn
    volumes:
      - ./logs/production:/var/log/claude-projects
    ports:
      - "8082:8080"
    healthcheck:
      test: ["CMD", "claude", "/validate-installation", "--production"]
      interval: 30s
      timeout: 10s
      retries: 3
    deploy:
      replicas: 3
      restart_policy:
        condition: on-failure
        delay: 5s
        max_attempts: 3

  monitoring:
    image: prom/prometheus:latest
    ports:
      - "9090:9090"
    volumes:
      - ./monitoring/prometheus.yml:/etc/prometheus/prometheus.yml
    depends_on:
      - claude-projects-dev
      - claude-projects-staging
      - claude-projects-prod

  grafana:
    image: grafana/grafana:latest
    ports:
      - "3000:3000"
    environment:
      - GF_SECURITY_ADMIN_PASSWORD=admin
    volumes:
      - ./monitoring/grafana:/var/lib/grafana
    depends_on:
      - monitoring
```

### Kubernetes Integration

#### Kubernetes Deployment Manifest
```yaml
apiVersion: v1
kind: Namespace
metadata:
  name: claude-projects
  labels:
    app: claude-projects
    version: v1

---
apiVersion: v1
kind: ConfigMap
metadata:
  name: claude-projects-configs
  namespace: claude-projects
data:
  development.json: |
    {
      "installation_config": {
        "name": "k8s-development",
        "components": {
          "framework": true,
          "builder_tools": true,
          "example_projects": true
        },
        "environment": {
          "container_optimized": true,
          "kubernetes_integration": true
        }
      }
    }

  production.json: |
    {
      "installation_config": {
        "name": "k8s-production",
        "components": {
          "framework": true,
          "builder_tools": false,
          "example_projects": false
        },
        "environment": {
          "container_optimized": true,
          "kubernetes_integration": true,
          "minimal_footprint": true
        }
      }
    }

---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: claude-projects-deployment
  namespace: claude-projects
spec:
  replicas: 3
  selector:
    matchLabels:
      app: claude-projects
  template:
    metadata:
      labels:
        app: claude-projects
    spec:
      initContainers:
      - name: installation-validator
        image: claude-projects:latest
        command: ["claude", "/validate-installation", "--essential"]
        volumeMounts:
        - name: config-volume
          mountPath: /etc/claude-projects
        env:
        - name: CLAUDE_PROJECTS_CONFIG
          value: "/etc/claude-projects/production.json"

      containers:
      - name: claude-projects
        image: claude-projects:latest
        ports:
        - containerPort: 8080
        env:
        - name: CLAUDE_PROJECTS_ENV
          value: "production"
        - name: CLAUDE_PROJECTS_CONFIG
          value: "/etc/claude-projects/production.json"
        resources:
          requests:
            memory: "256Mi"
            cpu: "200m"
          limits:
            memory: "512Mi"
            cpu: "500m"
        volumeMounts:
        - name: config-volume
          mountPath: /etc/claude-projects
        - name: logs-volume
          mountPath: /var/log/claude-projects
        livenessProbe:
          exec:
            command:
            - claude
            - /validate-installation
            - --quick
          initialDelaySeconds: 30
          periodSeconds: 60
          timeoutSeconds: 10
        readinessProbe:
          exec:
            command:
            - claude
            - /validate-installation
            - --essential
          initialDelaySeconds: 10
          periodSeconds: 30
          timeoutSeconds: 5

      volumes:
      - name: config-volume
        configMap:
          name: claude-projects-configs
      - name: logs-volume
        persistentVolumeClaim:
          claimName: claude-projects-logs

---
apiVersion: v1
kind: Service
metadata:
  name: claude-projects-service
  namespace: claude-projects
spec:
  selector:
    app: claude-projects
  ports:
  - protocol: TCP
    port: 80
    targetPort: 8080
  type: LoadBalancer

---
apiVersion: batch/v1
kind: CronJob
metadata:
  name: claude-projects-health-check
  namespace: claude-projects
spec:
  schedule: "0 */6 * * *"  # Every 6 hours
  jobTemplate:
    spec:
      template:
        spec:
          containers:
          - name: health-checker
            image: claude-projects:latest
            command:
            - claude
            - /validate-installation
            - --comprehensive
            - --environment
            - production
            - --output-format
            - json
            volumeMounts:
            - name: config-volume
              mountPath: /etc/claude-projects
          restartPolicy: OnFailure
          volumes:
          - name: config-volume
            configMap:
              name: claude-projects-configs
```

## Monitoring and Observability Integration

### Prometheus Integration

#### Metrics Configuration
```yaml
# prometheus.yml
global:
  scrape_interval: 15s
  evaluation_interval: 15s

rule_files:
  - "claude-projects-rules.yml"

scrape_configs:
  - job_name: 'claude-projects-installation'
    static_configs:
      - targets: ['claude-projects:8080']
    metrics_path: /metrics
    scrape_interval: 30s

  - job_name: 'claude-projects-validation'
    static_configs:
      - targets: ['claude-projects:8081']
    metrics_path: /validation/metrics
    scrape_interval: 60s

alerting:
  alertmanagers:
    - static_configs:
        - targets:
          - alertmanager:9093
```

#### Alert Rules
```yaml
# claude-projects-rules.yml
groups:
- name: claude-projects-installation
  rules:
  - alert: InstallationFailureRate
    expr: rate(claude_projects_installation_failures_total[5m]) > 0.1
    for: 2m
    labels:
      severity: warning
    annotations:
      summary: "High installation failure rate detected"
      description: "Installation failure rate is {{ $value }} failures per second"

  - alert: ValidationPerformanceDegradation
    expr: claude_projects_validation_duration_seconds > 60
    for: 1m
    labels:
      severity: warning
    annotations:
      summary: "Validation performance degradation"
      description: "Validation taking {{ $value }} seconds (threshold: 60s)"

  - alert: CriticalInstallationFailure
    expr: claude_projects_installation_critical_failures_total > 0
    for: 0s
    labels:
      severity: critical
    annotations:
      summary: "Critical installation failure detected"
      description: "Critical installation failure in {{ $labels.environment }}"
```

### Grafana Dashboard Configuration

```json
{
  "dashboard": {
    "title": "Claude Projects Installation System",
    "panels": [
      {
        "title": "Installation Success Rate",
        "type": "stat",
        "targets": [
          {
            "expr": "rate(claude_projects_installation_success_total[1h]) / rate(claude_projects_installation_total[1h]) * 100"
          }
        ]
      },
      {
        "title": "Installation Duration",
        "type": "graph",
        "targets": [
          {
            "expr": "claude_projects_installation_duration_seconds"
          }
        ]
      },
      {
        "title": "Environment Status",
        "type": "table",
        "targets": [
          {
            "expr": "claude_projects_environment_status"
          }
        ]
      }
    ]
  }
}
```

## Security Integration

### Security Scanning Integration

```yaml
security_scan:
  stage: security
  image: owasp/dependency-check

  script:
    - |
      # Scan installation configurations
      dependency-check.sh \
        --scan configs/ \
        --format JSON \
        --out security-scan.json

      # Validate security compliance
      claude /validate-security \
        --scan-results security-scan.json \
        --compliance-level high \
        --output-format json > security-validation.json

  artifacts:
    reports:
      dependency_scanning: security-scan.json
    paths:
      - security-validation.json
```

### Secrets Management Integration

```yaml
secrets_management:
  stage: deploy

  before_script:
    - |
      # Retrieve secrets from vault
      export CLAUDE_API_KEY=$(vault kv get -field=api_key secret/claude-projects)
      export MCP_CONFIG=$(vault kv get -field=mcp_config secret/claude-projects)

  script:
    - |
      # Deploy with secrets
      claude /install-headless \
        --config configs/secure-production.json \
        --secrets-from-env \
        --output-format json > secure-deployment.json
```

The CI/CD integration transforms the Installation-as-Testing paradigm into enterprise-ready deployment capabilities that maintain validation, continuous improvement, and reliability across all environments and deployment scenarios.