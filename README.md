# SII API Integration - MVP/POC

A TypeScript/Node.js API for integrating with Chile's SII (Servicio de Impuestos Internos) DTE/Boletas/Facturas system, deployed on Google Cloud Run using Terraform.

## 🚀 Features

- **RESTful API** with TypeScript and Express.js
- **Swagger/OpenAPI** documentation
- **Docker containerization**
- **Google Cloud Run** deployment
- **Terraform infrastructure as code**
- **Health checks and monitoring**
- **Mock SII integration endpoints**

## 📋 Prerequisites

Before you begin, ensure you have the following installed:

- [Node.js](https://nodejs.org/) (v18 or higher)
- [Docker](https://www.docker.com/)
- [Google Cloud CLI](https://cloud.google.com/sdk/docs/install)
- [Terraform](https://www.terraform.io/downloads.html)

## 🛠️ Local Development Setup

### 1. Clone and Install Dependencies

```bash
# Install dependencies
npm install

# Copy environment file
cp .env.example .env

# Edit .env with your configuration
```

### 2. Environment Configuration

Edit the `.env` file with your specific values:

```env
NODE_ENV=development
PORT=8080
API_BASE_URL=http://localhost:8080

# SII Configuration (replace with real values)
SII_BASE_URL=https://maullin.sii.cl/cgi_dte
SII_USERNAME=your_sii_username
SII_PASSWORD=your_sii_password
SII_RUT_COMPANY=12345678-9

JWT_SECRET=your-super-secret-jwt-key
```

### 3. Start Development Server

```bash
# Start in development mode with hot reload
npm run dev

# Or build and start
npm run build
npm start
```

The API will be available at:

- **API**: <http://localhost:8080>
- **Documentation**: <http://localhost:8080/api-docs>
- **Health Check**: <http://localhost:8080/health>

## 🐳 Docker Development

```bash
# Build Docker image
npm run docker:build

# Run Docker container
npm run docker:run
```

## ☁️ Google Cloud Deployment

### 1. Setup Google Cloud Project

```bash
# Login to Google Cloud
gcloud auth login

# Set your project
gcloud config set project YOUR_PROJECT_ID

# Enable required APIs
gcloud services enable run.googleapis.com
gcloud services enable artifactregistry.googleapis.com
gcloud services enable containerregistry.googleapis.com
```

### 2. Configure Terraform

```bash
# Copy Terraform variables
cp terraform/terraform.tfvars.example terraform/terraform.tfvars

# Edit terraform.tfvars with your values
```

### 3. Deploy using Script (Recommended)

```bash
# Make deploy script executable
chmod +x scripts/deploy.sh

# Deploy (replace with your project ID)
./scripts/deploy.sh your-gcp-project-id us-central1 sii-api
```

### 4. Manual Deployment

```bash
# Build the application
npm run build

# Initialize Terraform
npm run terraform:init

# Plan deployment
npm run terraform:plan

# Apply infrastructure
npm run terraform:apply
```

## 📖 API Documentation

Once the server is running, visit `/api-docs` for interactive Swagger documentation.

### Available Endpoints

#### Health Check

- `GET /health` - Service health status

#### SII Integration

- `GET /api/v1/sii/status` - Check SII service status
- `POST /api/v1/sii/dte/validate` - Validate DTE document
- `GET /api/v1/sii/dte/{rut}/{tipo}/{folio}/status` - Get DTE status
- `POST /api/v1/sii/boletas/envio` - Send boletas to SII

### Example API Calls

#### Validate DTE

```bash
curl -X POST http://localhost:8080/api/v1/sii/dte/validate \
  -H "Content-Type: application/json" \
  -d '{
    "folio": "123456",
    "rut": "12345678-9",
    "tipo": 33,
    "fecha": "2024-01-15",
    "total": 119000
  }'
```

#### Check DTE Status

```bash
curl http://localhost:8080/api/v1/sii/dte/12345678-9/33/123456/status
```

## 🧪 Testing

```bash
# Run tests
npm test

# Run tests with coverage
npm run test -- --coverage

# Lint code
npm run lint

# Fix linting issues
npm run lint:fix
```

## 📁 Project Structure

```
src/
├── middleware/          # Express middleware
│   ├── errorHandler.ts  # Global error handling
│   └── requestLogger.ts # Request logging
├── models/             # Data models and types
├── routes/             # API route definitions
│   ├── health.ts       # Health check endpoints
│   └── sii.ts          # SII integration endpoints
├── services/           # Business logic services
└── server.ts           # Main application entry point

terraform/              # Infrastructure as code
├── main.tf            # Main Terraform configuration
├── variables.tf       # Input variables
├── outputs.tf         # Output values
└── providers.tf       # Provider configuration

scripts/               # Deployment and utility scripts
└── deploy.sh          # Automated deployment script
```

## 🔧 Development Scripts

```bash
npm run dev          # Start development server with hot reload
npm run build        # Build TypeScript to JavaScript
npm start            # Start production server
npm test             # Run tests
npm run lint         # Run ESLint
npm run lint:fix     # Fix ESLint issues
npm run docker:build # Build Docker image
npm run docker:run   # Run Docker container
```

## 🌟 Next Steps for SII Integration

This is a MVP/POC with mock responses. To integrate with the real SII system:

1. **Obtain SII Credentials**
   - Register with SII for DTE integration
   - Get authentication certificates
   - Configure proper endpoints

2. **Implement Real SII Services**
   - Replace mock responses in `src/routes/sii.ts`
   - Add XML signing for DTE documents
   - Implement proper SII authentication

3. **Add Security**
   - Implement JWT authentication
   - Add rate limiting
   - Set up proper CORS policies

4. **Monitoring and Logging**
   - Add structured logging
   - Set up monitoring dashboards
   - Configure alerts

5. **Data Persistence**
   - Add database integration
   - Store DTE documents and responses
   - Implement audit trails

## 📝 Postman Collection

Import the API into Postman using the OpenAPI spec:

1. Open Postman
2. Import → Link → `http://localhost:8080/api-docs-json`

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make changes
4. Add tests
5. Submit a pull request

## 📄 License

MIT License - see LICENSE file for details.

## 🆘 Support

For questions or issues:

1. Check the API documentation at `/api-docs`
2. Review the logs for error details
3. Open an issue in the repository

---

**Note**: This is a MVP/POC implementation. For production use, ensure proper security, error handling, and SII compliance.
