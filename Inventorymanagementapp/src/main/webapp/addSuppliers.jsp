<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>All Suppliers</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <style>
    body {
      font-family: 'Poppins', sans-serif;
      background: linear-gradient(to right, #89f7fe, #66a6ff);
      margin: 0;
      padding: 40px;
      display: flex;
      flex-direction: column;
      align-items: center;
    }

    h1 {
      color: #333;
      margin-bottom: 30px;
      text-shadow: 1px 1px 2px rgba(0,0,0,0.1);
    }

    table {
      border-collapse: collapse;
      width: 90%;
      max-width: 1000px;
      background: rgba(255, 255, 255, 0.9);
      border-radius: 10px;
      overflow: hidden;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
    }

    th, td {
      padding: 15px 20px;
      text-align: left;
    }

    th {
      background-color: #4a90e2;
      color: white;
      text-transform: uppercase;
      letter-spacing: 1px;
    }

    tr:nth-child(even) {
      background-color: #f2f2f2;
    }

    tr:hover {
      background-color: #dbe9ff;
      transition: 0.3s ease;
    }

    td {
      color: #333;
    }
  </style>
</head>
<body>

<h1>All Suppliers</h1>
<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/inventory", "root", "root");
    PreparedStatement statement = connection.prepareStatement("SELECT * FROM suppliers");
    ResultSet set = statement.executeQuery();
%>
<table>
  <tr>
    <th>Supplier ID</th>
    <th>Supplier Name</th>
    <th>Contact Name</th>
    <th>Phone</th>
    <th>Email</th>
  </tr>
<%
    while (set.next()) {
        int supplierId = set.getInt("supplier_id");
        String name = set.getString("name");
        String contact_name = set.getString("contact_name");
        long phone = set.getLong("phone");
        String email = set.getString("email");
%>
  <tr>
    <td><%= supplierId %></td>
    <td><%= name %></td>
    <td><%= contact_name %></td>
    <td><%= phone %></td>
    <td><%= email %></td>
  </tr>
<%
    }
    connection.close();
} catch (Exception e) {
    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
}
%>
</table>

</body>
</html>
