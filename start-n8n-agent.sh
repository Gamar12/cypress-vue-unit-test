#!/bin/bash

# n8n Agent Startup Script
echo "Starting n8n Agent for Cypress Testing..."

# Set environment variables
export N8N_BASIC_AUTH_ACTIVE=true
export N8N_BASIC_AUTH_USER=admin
export N8N_BASIC_AUTH_PASSWORD=admin123
export N8N_HOST=0.0.0.0
export N8N_PORT=5678
export N8N_PROTOCOL=http
export WEBHOOK_URL=http://localhost:5678

# Create n8n data directory
mkdir -p ~/.n8n

# Start n8n
echo "Starting n8n on http://localhost:5678"
echo "Username: admin"
echo "Password: admin123"
echo ""
echo "Press Ctrl+C to stop"

n8n start