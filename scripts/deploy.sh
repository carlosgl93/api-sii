#!/bin/bash

# Build and Deploy Script for SII API

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if required tools are installed
check_dependencies() {
    print_status "Checking dependencies..."
    
    if ! command -v docker &> /dev/null; then
        print_error "Docker is not installed"
        exit 1
    fi
    
    if ! command -v gcloud &> /dev/null; then
        print_error "Google Cloud CLI is not installed"
        exit 1
    fi
    
    if ! command -v terraform &> /dev/null; then
        print_error "Terraform is not installed"
        exit 1
    fi
    
    print_status "All dependencies are installed"
}

# Set variables
PROJECT_ID=${1:-"your-gcp-project-id"}
REGION=${2:-"us-central1"}
SERVICE_NAME=${3:-"sii-api"}

if [ "$PROJECT_ID" = "your-gcp-project-id" ]; then
    print_error "Please provide your GCP project ID as the first argument"
    echo "Usage: ./deploy.sh <project-id> [region] [service-name]"
    exit 1
fi

REPO_NAME="sii-api-repo"
IMAGE_NAME="sii-api"
IMAGE_TAG="latest"
FULL_IMAGE_URL="${REGION}-docker.pkg.dev/${PROJECT_ID}/${REPO_NAME}/${IMAGE_NAME}:${IMAGE_TAG}"

# Main deployment function
deploy() {
    print_status "Starting deployment for project: $PROJECT_ID"
    
    # Build the application
    print_status "Building TypeScript application..."
    npm run build
    
    # Configure Docker for GCP
    print_status "Configuring Docker for Google Cloud..."
    gcloud auth configure-docker ${REGION}-docker.pkg.dev --quiet
    
    # Build Docker image
    print_status "Building Docker image..."
    docker build -t $FULL_IMAGE_URL .
    
    # Push Docker image
    print_status "Pushing Docker image to Artifact Registry..."
    docker push $FULL_IMAGE_URL
    
    # Deploy with Terraform
    print_status "Deploying infrastructure with Terraform..."
    cd terraform
    
    # Initialize Terraform if needed
    if [ ! -d ".terraform" ]; then
        terraform init
    fi
    
    # Plan and apply
    terraform plan \
        -var="project_id=$PROJECT_ID" \
        -var="region=$REGION" \
        -var="service_name=$SERVICE_NAME" \
        -var="image_url=$FULL_IMAGE_URL"
    
    terraform apply \
        -var="project_id=$PROJECT_ID" \
        -var="region=$REGION" \
        -var="service_name=$SERVICE_NAME" \
        -var="image_url=$FULL_IMAGE_URL" \
        -auto-approve
    
    cd ..
    
    # Get service URL
    SERVICE_URL=$(gcloud run services describe $SERVICE_NAME --region=$REGION --format="value(status.url)")
    
    print_status "Deployment completed successfully!"
    print_status "Service URL: $SERVICE_URL"
    print_status "API Documentation: $SERVICE_URL/api-docs"
    print_status "Health Check: $SERVICE_URL/health"
}

# Run the deployment
check_dependencies
deploy
