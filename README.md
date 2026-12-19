# 🍔 Food Delivery Web Application

A Java-based Food Delivery Web Application that allows users to explore restaurants, browse food menus, add items to their cart, and place food orders through an interactive web interface.

The application is developed using **Java, JDBC, Servlets, JSP, and MySQL**, following a layered architecture with DAO and Model classes.

## 🚀 Features

### 👤 User Management
- User Registration
- User Login and Logout
- User Authentication
- User Account Management

### 🍽️ Restaurant Management
- Display all available restaurants
- View restaurant details
- Add new restaurants
- Update restaurant information
- Delete restaurants

### 📋 Menu Management
- Display food items based on restaurant
- Add new food items
- Update menu items
- Delete menu items
- Manage food item details, prices, ratings, and images

### 🛒 Cart Management
- Add food items to cart
- Manage cart items
- View selected food items

### 📦 Order Management
- Place food orders
- Checkout functionality
- Order history
- Order confirmation page

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Java | Backend development |
| JDBC | Database connectivity |
| Servlets | Request handling and business flow |
| JSP | Dynamic web pages |
| HTML5 | Page structure |
| CSS3 | Styling |
| JavaScript | Client-side interactions |
| MySQL | Database management |
| Apache Tomcat | Web application server |
| Eclipse IDE | Development environment |

## 🏗️ Project Architecture

The project follows a layered architecture:

```text
Food_DeliveryAPP
│
├── src/main/java
│   └── com.food
│       ├── DAO
│       │   ├── RestaurantDAO.java
│       │   ├── UserDAO.java
│       │   ├── MenuDAO.java
│       │   └── OrderDAO.java
│       │
│       ├── DAOImplementation
│       │   ├── RestaurantDAO_IMP.java
│       │   ├── UserDAO_IMP.java
│       │   ├── MenuDAO_IMP.java
│       │   └── OrderDAO_IMP.java
│       │
│       ├── Model
│       │   ├── Restaurant.java
│       │   ├── User.java
│       │   ├── Menu.java
│       │   └── Order.java
│       │
│       ├── Servlet
│       │   ├── LoginServlet.java
│       │   ├── RegistrationServlet.java
│       │   ├── RestaurantServlet.java
│       │   ├── MenuServlet.java
│       │   ├── CartServlet.java
│       │   └── OrderServlet.java
│       │
│       └── utility
│           └── DBConnection.java
│
└── src/main/webapp
    ├── images
    ├── WEB-INF
    ├── Restaurant.jsp
    ├── Menu.jsp
    ├── CartPage.jsp
    ├── Checkout.jsp
    ├── login.jsp
    └── OrderHistoryPage.jsp
```

*Note: The structure above highlights the main project components.*

## 🗄️ Database Design

The application uses MySQL as its relational database.

Main database tables:

- `user` – Stores user account information.
- `restaurant` – Stores restaurant details.
- `Menu` – Stores food items associated with restaurants.
- `Order` – Stores customer order information.

The `Menu` table uses `restaurantId` as a foreign key referencing the `restaurant` table, establishing a one-to-many relationship between restaurants and menu items.

## ⚙️ Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/balvin08/Food-Delivery-App.git
```

### 2. Import the Project

- Open Eclipse IDE.
- Import the project as an existing Java project.
- Configure the required Java and Tomcat versions.

### 3. Configure MySQL

- Start your MySQL server.
- Create a database named `food_delivery`.
- Create the required tables and relationships.
- Configure your database connection using your local credentials.

### 4. Configure Database Connection

Update the database connection settings locally. Do not commit passwords or secret credentials to GitHub.

### 5. Configure Apache Tomcat

- Add Apache Tomcat to Eclipse.
- Configure the project runtime.
- Add the MySQL JDBC driver.
- Deploy the application on the Tomcat server.

### 6. Run the Application

Start the Tomcat server and open:

```text
http://localhost:8080/Food_DeliveryAPP/
```

## 🔮 Future Enhancements

- Online payment gateway integration.
- Restaurant admin dashboard.
- Real-time order tracking.
- Food search and filtering.
- Customer reviews and ratings.
- Delivery agent management.
- REST API integration.
- Spring Boot migration.

## 👨‍💻 Developer

**Balvindar Singh Pothiwal**

- GitHub: [@balvin08](https://github.com/balvin08)
- Project: [Food-Delivery-App](https://github.com/balvin08/Food-Delivery-App)

---

⭐ If you find this project interesting, feel free to explore the repository!
