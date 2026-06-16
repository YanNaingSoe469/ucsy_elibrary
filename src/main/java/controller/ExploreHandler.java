package controller;

import beans.Book;
import beans.User;
import daos.BookDao;
import daos.UserDao;
import java.util.*;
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

@WebServlet("/ExploreHandler")
public class ExploreHandler extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private RequestDispatcher dispatcher = null;
	private BookDao bookDao = null;
    public ExploreHandler() {
        bookDao = new BookDao();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String action = (String) request.getParameter("action");
		String ACTION = (action == null)? "": action;
		
		try {
			
			List<String> authorlist = bookDao.listAuthors();
			request.setAttribute("authorinfo", authorlist);
			
			List<String> publisherlist = bookDao.listPublishers();
			request.setAttribute("publisherinfo", publisherlist);
			
			List<String> categorylist = bookDao.listCategory();
			request.setAttribute("categoryinfo", categorylist);
			
			List<String> yearlist = bookDao.listYears();
			request.setAttribute("yearinfo", yearlist);
			
		}catch(SQLException exception) {
			
			exception.printStackTrace();
			
		}
		
		switch(ACTION) {
		case "": {
			try {
				defaultDisplay(request, response);
			} catch (NumberFormatException | ServletException | IOException | SQLException e) {
				e.printStackTrace();
			}  
			break;
			}
		
		case "filter": {
			try {
				getFilterResult(request, response);
			} catch (NumberFormatException | ServletException | IOException | SQLException e) {
				e.printStackTrace();
			} break;
		}
		
		case "search": {
			try {
				searchEngine(request, response);
			} catch (NumberFormatException | ServletException | IOException | SQLException e) {
				e.printStackTrace();
			} break;
		}
		
		default: {
			try {
				defaultDisplay(request, response);
			} catch (NumberFormatException | ServletException | IOException | SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			break;
		}
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}
	
	private void defaultDisplay(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, NumberFormatException, SQLException {
		HttpSession session = request.getSession();
		User detail = (User) session.getAttribute("info");
		String role = detail.getRole();
		System.out.println(role);
		
		List<Book> booklist = bookDao.listAll();
		request.setAttribute("booklist", booklist);
		
			if(role.equals("admin")) {
				dispatcher = request.getRequestDispatcher("/admin-explore.jsp");
				dispatcher.forward(request, response);
				System.out.println("forwarded to admin explore page");
			}else {
				dispatcher = request.getRequestDispatcher("/user-explore.jsp");
				dispatcher.forward(request, response);
			}
	}
	
	private void getFilterResult(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, NumberFormatException, SQLException {
		String author = request.getParameter("author");
		String publisher = request.getParameter("publisher");
		String category = request.getParameter("category");
		String year = request.getParameter("publishYear");
		
		int pubyear = (year == null)? -1: Integer.parseInt(year);
	
		List<Book> booklist = bookDao.filter(author, publisher, category, pubyear);
		request.setAttribute("booklist", booklist);
		
		HttpSession session = request.getSession();
		User detail = (User) session.getAttribute("info");
		String role = detail.getRole();
		if(role.equals("admin")) {
			dispatcher = request.getRequestDispatcher("/admin-explore.jsp");
			dispatcher.forward(request, response);
		}else {
			dispatcher = request.getRequestDispatcher("/user-explore.jsp");
			dispatcher.forward(request, response);
		}
	}
	
	private void searchEngine(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, NumberFormatException, SQLException{
		String keyword = request.getParameter("keyword");
		List<Book> booklist = bookDao.search(keyword);
		request.setAttribute("booklist", booklist);
		
		HttpSession session = request.getSession();
		User detail = (User) session.getAttribute("info");
		String role = detail.getRole();
		if(role.equals("admin")) {
			dispatcher = request.getRequestDispatcher("/admin-explore.jsp");
			dispatcher.forward(request, response);
		}else {
			dispatcher = request.getRequestDispatcher("/user-explore.jsp");
			dispatcher.forward(request, response);
		}
	}
}