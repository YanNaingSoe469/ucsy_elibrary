package controller;

import daos.UserDao;
import beans.User;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/ProfileHandler")
public class ProfileHandler extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private RequestDispatcher dispatcher = null;
	private UserDao userDao = null;
    
    public ProfileHandler() {
        userDao = new UserDao();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			displayProfile(request, response);
		} catch (ServletException | IOException | SQLException e) {
			
			e.printStackTrace();
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession();
		User info = (User) session.getAttribute("info");
		User user = new User();
		
		user.setName(request.getParameter("username"));
		user.setPassword(request.getParameter("password"));
		user.setContactNo(request.getParameter("contact"));
		user.setEmail(info.getEmail());
		
		try {
			if( userDao.update(user) ) {
				
				dispatcher = request.getRequestDispatcher("/login.jsp");
				dispatcher.forward(request, response);
			}else {
				
				dispatcher = request.getRequestDispatcher("/signup.jsp");
				dispatcher.forward(request, response);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	private void displayProfile(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, SQLException {
		HttpSession session = request.getSession();
		User peer = (User) session.getAttribute("info");
		if(peer.getRole().equals("admin")) {
			request.setAttribute("info", peer);
			dispatcher = request.getRequestDispatcher("admin-profile.jsp");
			dispatcher.forward(request, response);
		}else if(peer.getRole().equals("user")) {
			request.setAttribute("info", peer);
			dispatcher = request.getRequestDispatcher("user-profile.jsp");
			dispatcher.forward(request, response);
		}
	}
}
