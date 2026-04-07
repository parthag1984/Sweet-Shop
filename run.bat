@echo off
echo ========================================
echo Sweet Shop Management System
echo ========================================
echo.
echo Starting application...
echo.
echo WEB INTERFACE:
echo - Home Page:        http://localhost:8080/
echo - Products:         http://localhost:8080/products.html
echo - Shopping Cart:    http://localhost:8080/cart.html
echo - Vendors:          http://localhost:8080/vendors.html
echo - Orders:           http://localhost:8080/orders.html
echo - Admin Dashboard:  http://localhost:8080/admin.html
echo.
echo API ^& TOOLS:
echo - Swagger UI:       http://localhost:8080/swagger-ui.html
echo - H2 Console:       http://localhost:8080/h2-console
echo.
echo Default credentials:
echo - Admin:    admin@sweetshop.com    / admin123
echo - Customer: customer@example.com  / customer123
echo.
echo ========================================
echo After startup (approx 10s), open:
echo   http://localhost:8080/
echo ========================================
echo.

gradlew.bat bootRun

pause
