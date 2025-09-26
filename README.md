# Research Paper Management System - Deployment

This repository contains the deployment configuration and infrastructure setup for the Research Paper Management System.

## 🏗️ Architecture

The system consists of three separate repositories:

1. **Frontend Repository** - React application
2. **Backend Repository** - Spring Boot API
3. **Deployment Repository** - AWS infrastructure and deployment scripts

## 🚀 Quick Start

### Prerequisites

- AWS Account with appropriate permissions
- EC2 Ubuntu instance (t2.micro or larger)
- GitHub repositories for frontend and backend

### Step 1: Set Up EC2 Instance

1. **Launch EC2 Instance**:
   - AMI: Ubuntu Server 22.04 LTS
   - Instance Type: t2.micro (free tier) or t3.small
   - Security Group: Allow SSH (22), HTTP (80), HTTPS (443)

2. **Connect to EC2**:
   ```bash
   ssh -i "your-key.pem" ubuntu@your-ec2-ip
   ```

3. **Run Setup Script**:
   ```bash
   # Clone this repository
   git clone https://github.com/YOUR_USERNAME/research-paper-deployment.git
   cd research-paper-deployment
   
   # Make script executable and run
   chmod +x scripts/setup-ec2.sh
   ./scripts/setup-ec2.sh
   
   # Logout and login again
   exit
   ssh -i "your-key.pem" ubuntu@your-ec2-ip
   ```

### Step 2: Configure AWS Credentials

```bash
# Configure AWS CLI
aws configure

# Enter your credentials:
# AWS Access Key ID: [Your Access Key]
# AWS Secret Access Key: [Your Secret Key]
# Default region name: us-east-1
# Default output format: json

# Test connection
aws sts get-caller-identity
```

### Step 3: Deploy Infrastructure

```bash
# Deploy CloudFormation stack
aws cloudformation deploy \
  --template-file aws/cloudformation-template.yml \
  --stack-name research-paper-management \
  --capabilities CAPABILITY_NAMED_IAM \
  --region us-east-1
```

### Step 4: Deploy Applications

#### Option A: Using GitHub Actions (Recommended)

1. **Set up GitHub Secrets** in both frontend and backend repositories:
   - `AWS_ACCESS_KEY_ID`
   - `AWS_SECRET_ACCESS_KEY`

2. **Push to main branch** in each repository to trigger deployment

#### Option B: Manual Deployment

1. **Clone repositories**:
   ```bash
   git clone https://github.com/YOUR_USERNAME/research-paper-frontend.git
   git clone https://github.com/YOUR_USERNAME/research-paper-backend.git
   ```

2. **Deploy using Docker Compose**:
   ```bash
   # Deploy all services
   docker-compose up --build -d
   
   # Check status
   docker-compose ps
   ```

## 📁 Repository Structure

```
research-paper-deployment/
├── .github/
│   └── workflows/
│       └── deploy-infrastructure.yml
├── aws/
│   └── cloudformation-template.yml
├── scripts/
│   └── setup-ec2.sh
└── README.md
```

## 🔧 Configuration

### Environment Variables

- `AWS_REGION`: us-east-1
- `STACK_NAME`: research-paper-management
- `ECS_CLUSTER`: research-paper-management-cluster

### GitHub Secrets Required

- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`

## 🚀 Deployment Process

### Infrastructure Deployment

1. **Create ECR Repositories**:
   - research-paper-backend
   - research-paper-frontend
   - research-paper-mysql

2. **Deploy CloudFormation Stack**:
   - VPC with public/private subnets
   - Application Load Balancer
   - ECS Fargate cluster
   - Security groups and IAM roles

### Application Deployment

1. **Backend Deployment**:
   - Builds Spring Boot application
   - Creates Docker image
   - Pushes to ECR
   - Updates ECS service

2. **Frontend Deployment**:
   - Builds React application
   - Creates Docker image
   - Pushes to ECR
   - Updates ECS service

## 📊 Monitoring

### View Logs

```bash
# ECS logs
aws logs describe-log-groups --log-group-name-prefix /aws/ecs/research-paper-management

# Container logs
docker logs container_name
```

### Check Status

```bash
# ECS service status
aws ecs describe-services \
  --cluster research-paper-management-cluster \
  --services research-paper-management-service

# Load balancer status
aws elbv2 describe-load-balancers \
  --names research-paper-management-alb
```

## 🔒 Security

### Security Groups

- **ALB Security Group**: Allows HTTP (80) and HTTPS (443) from anywhere
- **ECS Security Group**: Allows traffic from ALB only

### IAM Roles

- **ECS Task Execution Role**: Allows ECR access and CloudWatch logging
- **ECS Task Role**: Basic execution permissions

## 💰 Cost Optimization

### Estimated Monthly Costs (us-east-1)

- **ECS Fargate (1 vCPU, 2GB RAM)**: ~$30
- **Application Load Balancer**: ~$20
- **ECR Storage (1GB)**: ~$1
- **CloudWatch Logs**: ~$5
- **Data Transfer**: ~$5

**Total: ~$60/month**

### Cost Optimization Tips

1. Use Fargate Spot for non-production workloads
2. Set up CloudWatch alarms for cost monitoring
3. Use smaller instance types for development
4. Implement auto-scaling based on demand

## 🚨 Troubleshooting

### Common Issues

1. **Deployment fails with "No space left on device"**
   - Increase ECS task memory allocation
   - Check CloudFormation template for resource limits

2. **Application not accessible**
   - Check security group rules
   - Verify load balancer target group health
   - Check ECS service status

3. **Database connection issues**
   - Verify MySQL container is running
   - Check database credentials
   - Ensure proper network configuration

### Debug Commands

```bash
# Check ECS service status
aws ecs describe-services \
  --cluster research-paper-management-cluster \
  --services research-paper-management-service

# Check task status
aws ecs list-tasks \
  --cluster research-paper-management-cluster \
  --service-name research-paper-management-service

# Get task details
aws ecs describe-tasks \
  --cluster research-paper-management-cluster \
  --tasks <TASK_ARN>
```

## 📈 Scaling

### Horizontal Scaling

```bash
# Scale to 3 instances
aws ecs update-service \
  --cluster research-paper-management-cluster \
  --service research-paper-management-service \
  --desired-count 3
```

### Vertical Scaling

Update the CloudFormation template to increase:
- CPU allocation
- Memory allocation
- Database resources

## 🎯 Next Steps

1. **Set up monitoring** with CloudWatch dashboards
2. **Implement CI/CD** with multiple environments
3. **Add SSL/TLS** certificates for HTTPS
4. **Set up backup** strategies for the database
5. **Implement logging** and alerting

## 📞 Support

For issues or questions:
1. Check the troubleshooting section above
2. Review AWS CloudFormation stack events
3. Check ECS service and task logs
4. Verify security group and network ACL configurations

---

**Happy Deploying! 🚀**
# research-paper-deployment
