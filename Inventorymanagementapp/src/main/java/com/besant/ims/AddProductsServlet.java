package com.besant.ims;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/addProducts")
public class AddProductsServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			// creating the driver
			Class.forName("com.mysql.cj.jdbc.Driver");

			// establishing the connection
			Connection connection = DriverManager.getConnection("jdbc:mysql://localhost/inventory", "root", "root");

			PreparedStatement statement = connection.prepareStatement(
					"INSERT into products2(name, description,price, category) Values(?, ?, ?, ?)");

			statement.setString(1,req.getParameter("name"));
			statement.setString(2,req.getParameter("description"));
			statement.setInt(3, Integer.parseInt(req.getParameter("price")));
			statement.setString(4,req.getParameter("category"));
			
			
			// executing the query
			int rowsAffected = statement.executeUpdate();
			if (rowsAffected > 0) {
				System.out.println("Data inserted successfully");
				resp.sendRedirect("dashboard.html");
			} else {
				System.err.println("Something went wrong");
			}

			connection.close();

		} catch (Exception e) {
			System.out.println(e.getMessage());

		}
	}


	}


	
	



