#!/bin/bash

# Go API Test Script
# This script tests all the API endpoints

echo "🧪 Testing Go API Server"
echo "========================="
echo

# Check if server is running
if ! curl -s http://localhost:8080/ > /dev/null; then
    echo "❌ Server is not running. Please start it with: go run main.go"
    exit 1
fi

echo "✅ Server is running"
echo

# Test 1: Welcome endpoint
echo "1️⃣ Testing Welcome Endpoint (GET /)"
echo "-----------------------------------"
curl -s http://localhost:8080/ | jq '.' 2>/dev/null || curl -s http://localhost:8080/
echo
echo

# Test 2: Health check
echo "2️⃣ Testing Health Check (GET /health)"
echo "-------------------------------------"
curl -s http://localhost:8080/health | jq '.' 2>/dev/null || curl -s http://localhost:8080/health
echo
echo

# Test 3: Get all users
echo "3️⃣ Testing Get All Users (GET /users)"
echo "-------------------------------------"
curl -s http://localhost:8080/users | jq '.' 2>/dev/null || curl -s http://localhost:8080/users
echo
echo

# Test 4: Create a new user
echo "4️⃣ Testing Create User (POST /users)"
echo "------------------------------------"
curl -s -X POST http://localhost:8080/users \
  -H "Content-Type: application/json" \
  -d '{"name":"Test User","email":"test@example.com"}' | jq '.' 2>/dev/null || \
curl -s -X POST http://localhost:8080/users \
  -H "Content-Type: application/json" \
  -d '{"name":"Test User","email":"test@example.com"}'
echo
echo

# Test 5: Get specific user
echo "5️⃣ Testing Get Specific User (GET /users/1)"
echo "-------------------------------------------"
curl -s http://localhost:8080/users/1 | jq '.' 2>/dev/null || curl -s http://localhost:8080/users/1
echo
echo

# Test 6: Test error handling
echo "6️⃣ Testing Error Handling (GET /users/999)"
echo "------------------------------------------"
curl -s http://localhost:8080/users/999 | jq '.' 2>/dev/null || curl -s http://localhost:8080/users/999
echo
echo

echo "🎉 All tests completed!"
echo
echo "💡 Tips:"
echo "   - Install jq for better JSON formatting: sudo apt install jq"
echo "   - Start server with: go run main.go"
echo "   - Stop server with: Ctrl+C or kill the process"