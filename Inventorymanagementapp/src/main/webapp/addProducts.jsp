<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Product List</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <style>
    body {
      font-family: 'Poppins', sans-serif;
      background: linear-gradient(135deg, #fbc2eb, #a6c1ee);
      margin: 0;
      padding: 40px 0;
      display: flex;
      justify-content: center;
      align-items: flex-start;
      min-height: 100vh;
    }

    .table-container {
      background: rgba(255, 255, 255, 0.25);
      padding: 30px;
      border-radius: 20px;
      backdrop-filter: blur(10px);
      -webkit-backdrop-filter: blur(10px);
      box-shadow: 0 8px 32px rgba(0, 0, 0, 0.2);
      width: 90%;
      max-width: 1000px;
    }

    h2 {
      text-align: center;
      color: #333;
      margin-bottom: 20px;
    }

    table {
      width: 100%;
      border-collapse: collapse;
      background-color: rgba(255, 255, 255, 0.85);
      border-radius: 12px;
      overflow: hidden;
    }

    th, td {
      padding: 14px 20px;
      text-align: center;
    }

    th {
      background-color: #43e97b;
      color: white;
      text-transform: uppercase;
      font-weight: 600;
    }

    tr:nth-child(even) {
      background-color: #f9f9f9;
    }

    tr:hover {
      background-color: #e0f7fa;
    }

    .error {
      color: red;
      text-align: center;
      font-weight: bold;
    }
  </style>
</head>
<body>

<div class="table-container">
  <h2>Product List</h2>

  <%
    try {
      Class.forName("com.mysql.cj.jdbc.Driver");
      Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/Inventory", "root", "root");
      PreparedStatement statement = connection.prepareStatement("SELECT * FROM Products2");
      ResultSet set = statement.executeQuery();
  %>
  
  <table>
    <tr>
      <th>Product ID</th>
      <th>Product Name</th>
      <th>Category</th>
      <th>Price</th>
    </tr>
    <%
      while (set.next()) {
        int product_id = set.getInt("product_id");
        String name = set.getString("name");
        String category = set.getString("category");
        double price = set.getDouble("price");
    %>
    <tr>
      <td><%= product_id %></td>
      <td><%= name %></td>
      <td><%= category %></td>
      <td>₹<%= String.format("%.2f", price) %></td>
    </tr>
    <%
      }
      connection.close();
    } catch (Exception e) {
  %>
    <div class="error">Error: <%= e.getMessage() %></div>
  <%
    }
  %>
  </table>
</div>

</body>
</html>
