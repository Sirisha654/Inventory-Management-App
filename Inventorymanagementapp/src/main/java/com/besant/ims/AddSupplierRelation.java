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

@WebServlet("/AddSupplierRelation")
public class AddSupplierRelation extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			// creating the driver
			Class.forName("com.mysql.cj.jdbc.Driver");

			// establishing the connection
			Connection connection = DriverManager.getConnection("jdbc:mysql://localhost/inventory", "root", "root");

			PreparedStatement statement = connection.prepareStatement(
					"INSERT into  product_supplier(product_id, supplier_id) Values(?, ?)");

			
			statement.setInt(1, Integer.parseInt(req.getParameter("product_id")));
			statement.setInt(2, Integer.parseInt(req.getParameter("supplier_id")));
		
			
			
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

