# API Testing Guide

## Sample API Requests

### 1. Product Management

#### Create a Product
```bash
POST http://localhost:8080/api/products
Content-Type: application/json

{
  "name": "Soan Papdi",
  "description": "Flaky and sweet soan papdi",
  "price": 150,
  "stockQuantity": 200,
  "category": "TRADITIONAL_SWEETS",
  "vendorId": 1,
  "weightGrams": 500,
  "isActive": true
}
```

#### Get All Active Products
```bash
GET http://localhost:8080/api/products/active
```

#### Search Products
```bash
GET http://localhost:8080/api/products/search?keyword=chocolate
```

#### Get Products by Category
```bash
GET http://localhost:8080/api/products/category/CHOCOLATES
```

### 2. Vendor Management

#### Register a Vendor
```bash
POST http://localhost:8080/api/vendors
Content-Type: application/json
Authorization: Basic admin:admin123

{
  "name": "Sweet Paradise",
  "email": "vendor@sweetparadise.com",
  "phone": "9876543214",
  "address": "789 Sweets Road",
  "city": "Bangalore",
  "state": "Karnataka",
  "pincode": "560001",
  "gstNumber": "29AABCS1234R1Z6",
  "panNumber": "AABCS1234R",
  "contactPersonName": "Rajesh Kumar",
  "contactPersonPhone": "9876543214"
}
```

#### Approve a Vendor
```bash
PATCH http://localhost:8080/api/vendors/1/approve
Authorization: Basic admin:admin123
```

#### Get Pending Vendors
```bash
GET http://localhost:8080/api/vendors/status/PENDING
Authorization: Basic admin:admin123
```

### 3. Order Management

#### Create an Order
```bash
POST http://localhost:8080/api/orders
Content-Type: application/json
Authorization: Basic customer@example.com:customer123

{
  "userId": 2,
  "orderItems": [
    {
      "productId": 1,
      "quantity": 2
    },
    {
      "productId": 4,
      "quantity": 1
    }
  ],
  "paymentMethod": "UPI",
  "shippingAddressId": 1,
  "specialInstructions": "Please deliver before 5 PM"
}
```

Note: You need to create an address first before placing an order.

#### Get Order by Order Number
```bash
GET http://localhost:8080/api/orders/number/ORD-ABC12345
Authorization: Basic customer@example.com:customer123
```

#### Get User Orders
```bash
GET http://localhost:8080/api/orders/user/2
Authorization: Basic customer@example.com:customer123
```

#### Update Order Status
```bash
PATCH http://localhost:8080/api/orders/1/status?status=SHIPPED
Authorization: Basic admin:admin123
```

#### Update Payment Status
```bash
PATCH http://localhost:8080/api/orders/1/payment?paymentStatus=COMPLETED&transactionId=TXN123456
Authorization: Basic admin:admin123
```

#### Cancel Order
```bash
PATCH http://localhost:8080/api/orders/1/cancel
Authorization: Basic customer@example.com:customer123
```

## Testing Workflow

### Step 1: Start the Application
```bash
cd D:\sweet-shop-management
gradlew bootRun
```

### Step 2: Verify Sample Data
- Access H2 Console: http://localhost:8080/api/h2-console
- Check that vendors and products are created

### Step 3: Test Product APIs
1. Get all active products
2. Search for specific products
3. Filter by category

### Step 4: Test Vendor Management (Admin only)
1. Create a new vendor
2. List pending vendors
3. Approve/reject vendors
4. View vendor products

### Step 5: Test Order Flow
1. Create a customer user (or use sample customer)
2. Browse products
3. Add products to order
4. Place order
5. Track order status
6. Test order cancellation

## Common Response Codes

- **200 OK** - Successful GET, PUT, PATCH requests
- **201 Created** - Successful POST requests
- **204 No Content** - Successful DELETE requests
- **400 Bad Request** - Validation errors or business logic errors
- **401 Unauthorized** - Authentication required
- **403 Forbidden** - Insufficient permissions
- **404 Not Found** - Resource not found
- **500 Internal Server Error** - Server error

## Default Test Credentials

### Admin
- Email: admin@sweetshop.com
- Password: admin123

### Customer
- Email: customer@example.com
- Password: customer123

### Vendors
- Email: vendor1@sweetdelights.com
- Email: vendor2@traditional.com
(No login credentials - for reference only)

