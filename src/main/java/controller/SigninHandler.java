package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import daos.UserDao;
import beans.User;

@WebServlet("/SigninHandler")
public class SigninHandler extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private RequestDispatcher dispatcher;
	private UserDao userDao;

    public SigninHandler() {
        userDao = new UserDao();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		User user = new User();
		PrintWriter pw = response.getWriter();
		
		user.setEmail(request.getParameter("email"));
		user.setPassword(request.getParameter("password"));
		try {
			if(userDao.validate(user)) {
				
				/*
				 * dispatcher = request.getRequestDispatcher("/signup.jsp");
				 * dispatcher.forward(request, response);
				 */
				
				// str = userDao.getRole(user);
				
				
//				String role = userDao.getRole(user);
//				
//				pw.println("<h1>" + role + "</h1>");
				
				if( userDao.getInfo(user).getRole().equalsIgnoreCase("user"))  {
					HttpSession session = request.getSession();
					User person = userDao.getDetail(user.getEmail());
					session.setAttribute("info", person);
					
					dispatcher = request.getRequestDispatcher("/user-homepage.jsp");
					dispatcher.forward(request, response);
					
				}else if(userDao.getInfo(user).getRole().equalsIgnoreCase("admin") ){
					HttpSession session = request.getSession();
					User person = userDao.getDetail(user.getEmail());
					session.setAttribute("info", person);
					
					dispatcher = request.getRequestDispatcher("/admin-homepage.jsp");
					dispatcher.forward(request, response);
				
				}else {
					
					dispatcher = request.getRequestDispatcher("/login.jsp");
					dispatcher.forward(request, response);
				
				}
			
			}
			
		} catch (SQLException e) {
			
			e.printStackTrace();
			
			pw.println("Something is wrong");
		}
	}
	

}