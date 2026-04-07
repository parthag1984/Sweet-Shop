# Sweet Shop Management System

A comprehensive Spring Boot application for managing a sweet shop with online purchase capabilities and vendor management.

## Features

### 1. **Product Management**
- Add, update, delete, and view products
- Categorize products (Traditional Sweets, Chocolates, Dry Fruits, Namkeen, Cookies, Cakes, Gift Packs, Seasonal Specials)
- Stock management
- Product search functionality
- Product filtering by category

### 2. **Vendor Management**
- Vendor registration and profile management
- Vendor approval workflow (Pending, Approved, Rejected, Suspended)
- Vendor-wise product listing
- GST and PAN number tracking
- Bank details management

### 3. **Online Purchase System**
- Customer order placement
- Shopping cart functionality
- Multiple payment methods support:
  - Cash on Delivery
  - Credit/Debit Card
  - UPI
  - Net Banking
  - Wallet
- Order tracking and status updates
- Order history for customers

### 4. **Order Management**
- Order status tracking (Pending, Confirmed, Processing, Shipped, Out for Delivery, Delivered, Cancelled, Refunded)
- Payment status management
- Automatic stock updates on order placement/cancellation
- Order cancellation with stock restoration
- Expected delivery date calculation

### 5. **User Management**
- User roles (Customer, Vendor, Admin)
- User authentication and authorization
- Multiple address management
- Default address selection

## Technology Stack

- **Backend Framework**: Spring Boot 2.7.14
- **Language**: Java 11
- **Database**: H2 (in-memory) / MySQL (configurable)
- **Build Tool**: Gradle
- **Security**: Spring Security with Basic Authentication
- **API Documentation**: OpenAPI 3.0 (Swagger)
- **ORM**: Spring Data JPA with Hibernate

## Prerequisites

- Java 11 or higher
- Gradle 7.x or higher (or use the included Gradle wrapper)

## Getting Started

### 1. Clone or navigate to the project directory
```bash
cd D:\sweet-shop-management
```

### 2. Build the project
```bash
gradlew build
```

### 3. Run the application
```bash
gradlew bootRun
```

The application will start on `http://localhost:8080`

### 4. Access H2 Console
- URL: `http://localhost:8080/api/h2-console`
- JDBC URL: `jdbc:h2:mem:sweetshopdb`
- Username: `sa`
- Password: (leave blank)

### 5. Access Swagger UI
- URL: `http://localhost:8080/swagger-ui.html`

## API Endpoints

### Product Endpoints
- `POST /api/products` - Create a new product
- `PUT /api/products/{id}` - Update a product
- `GET /api/products/{id}` - Get product by ID
- `GET /api/products` - Get all products
- `GET /api/products/active` - Get active products
- `GET /api/products/category/{category}` - Get products by category
- `GET /api/products/vendor/{vendorId}` - Get products by vendor
- `GET /api/products/search?keyword={keyword}` - Search products
- `DELETE /api/products/{id}` - Delete a product
- `PATCH /api/products/{id}/stock?quantity={quantity}` - Update stock

### Vendor Endpoints
- `POST /api/vendors` - Register a new vendor
- `PUT /api/vendors/{id}` - Update vendor details
- `GET /api/vendors/{id}` - Get vendor by ID
- `GET /api/vendors` - Get all vendors
- `GET /api/vendors/status/{status}` - Get vendors by status
- `PATCH /api/vendors/{id}/approve` - Approve vendor
- `PATCH /api/vendors/{id}/reject` - Reject vendor
- `PATCH /api/vendors/{id}/suspend` - Suspend vendor
- `DELETE /api/vendors/{id}` - Delete vendor

### Order Endpoints
- `POST /api/orders` - Create a new order
- `GET /api/orders/{id}` - Get order by ID
- `GET /api/orders/number/{orderNumber}` - Get order by order number
- `GET /api/orders/user/{userId}` - Get orders by user
- `GET /api/orders` - Get all orders
- `PATCH /api/orders/{id}/status?status={status}` - Update order status
- `PATCH /api/orders/{id}/payment?paymentStatus={status}&transactionId={id}` - Update payment status
- `PATCH /api/orders/{id}/cancel` - Cancel order

## Product Categories

- `TRADITIONAL_SWEETS` - Traditional Indian sweets
- `CHOCOLATES` - Various chocolates
- `DRY_FRUITS` - Dry fruits and nuts
- `NAMKEEN` - Savory snacks
- `COOKIES` - Cookies and biscuits
- `CAKES` - Cakes and pastries
- `GIFT_PACKS` - Gift packs and combos
- `SEASONAL_SPECIAL` - Seasonal specialties

## Order Status Flow

1. **PENDING** - Order placed, awaiting payment
2. **CONFIRMED** - Payment confirmed
3. **PROCESSING** - Order being prepared
4. **SHIPPED** - Order shipped
5. **OUT_FOR_DELIVERY** - Out for delivery
6. **DELIVERED** - Order delivered
7. **CANCELLED** - Order cancelled
8. **REFUNDED** - Order refunded

## Vendor Status Flow

1. **PENDING** - Vendor registered, awaiting approval
2. **APPROVED** - Vendor approved and active
3. **REJECTED** - Vendor rejected
4. **SUSPENDED** - Vendor suspended

## Configuration

Edit `src/main/resources/application.yml` to configure:
- Database settings (switch between H2 and MySQL)
- Server port
- Security settings
- JWT configuration
- Payment gateway settings
- Notification settings

## Database Schema

The application uses JPA entities with automatic schema generation. Main entities:
- **User** - Customer/Vendor/Admin users
- **Product** - Products available in the shop
- **Vendor** - Vendor information
- **Order** - Customer orders
- **OrderItem** - Individual items in an order
- **Address** - Customer delivery addresses

## Security

- Basic Authentication enabled
- Role-based access control
- Password encryption using BCrypt
- CORS enabled for frontend integration

## Default Credentials

- Username: `admin`
- Password: `admin123`

## Future Enhancements

- Shopping cart management
- Discount and coupon system
- Product reviews and ratings
- Email/SMS notifications
- Payment gateway integration
- Analytics and reporting
- Inventory alerts
- Customer loyalty program

## License

This project is licensed under the Apache License 2.0

## Support

For support, please contact: support@sweetshop.com

