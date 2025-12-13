#!/bin/bash

echo "Testing SmartWaste API Endpoints..."

# Test 1: Register a Citizen
echo "1. Testing Citizen Registration..."
RESPONSE=$(curl -s -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "username": "testcitizen",
    "email": "citizen@test.com",
    "name": "Test Citizen",
    "password": "password123",
    "role": "CITIZEN"
  }')

if echo "$RESPONSE" | grep -q "successfully"; then
    echo "✅ Citizen Registration: SUCCESS"
else
    echo "❌ Citizen Registration: FAILED"
    echo "$RESPONSE"
fi

# Test 2: Register a Driver
echo "2. Testing Driver Registration..."
RESPONSE=$(curl -s -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "username": "testdriver",
    "email": "driver@test.com",
    "name": "Test Driver",
    "password": "password123",
    "role": "DRIVER"
  }')

if echo "$RESPONSE" | grep -q "successfully"; then
    echo "✅ Driver Registration: SUCCESS"
else
    echo "❌ Driver Registration: FAILED"
    echo "$RESPONSE"
fi

# Test 3: Login as Citizen
echo "3. Testing Citizen Login..."
RESPONSE=$(curl -s -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "testcitizen",
    "password": "password123"
  }')

if echo "$RESPONSE" | grep -q "Login successful"; then
    echo "✅ Citizen Login: SUCCESS"
else
    echo "❌ Citizen Login: FAILED"
    echo "$RESPONSE"
fi

# Test 4: Create Waste Request
echo "4. Testing Waste Request Creation..."
RESPONSE=$(curl -s -X POST http://localhost:3000/api/requests \
  -H "Content-Type: application/json" \
  -d '{
    "userId": "test-user-id",
    "address": "123 Test Street, Tumkur",
    "latitude": "13.3392",
    "longitude": "77.1018",
    "placeType": "HOME",
    "wasteCategory": "GENERAL",
    "quantity": "MEDIUM",
    "urgency": "NORMAL"
  }')

if echo "$RESPONSE" | grep -q "successfully"; then
    echo "✅ Waste Request Creation: SUCCESS"
else
    echo "❌ Waste Request Creation: FAILED"
    echo "$RESPONSE"
fi

echo "API Testing Complete!"