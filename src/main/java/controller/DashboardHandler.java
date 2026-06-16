package controller;

import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import daos.UserDao;
import daos.BookDao;

import java.util.*;

import beans.Book;
import beans.Category;
import beans.User;


@WebServlet("/DashboardHandler")

@MultipartConfig(
		  fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
		  maxFileSize = 1024 * 1024 * 10,      // 10 MB
		  maxRequestSize = 1024 * 1024 * 100   // 100 MB
		)
public class DashboardHandler extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	private RequestDispatcher dispatcher = null;
	private UserDao userDao = null;
	private BookDao bookDao = null;
	private Book book = null;

    public DashboardHandler() {
        super();
        // TODO Auto-generated constructor stub
    }


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		userDao = new UserDao();
		bookDao = new BookDao();
		
		String action = request.getParameter("action") == null ? "default" : request.getParameter("action") ;  
			
			try {
				
				List<User> userList = userDao.selectAllUsers();
				List<Book> bookList = bookDao.dashList();
				List<Category> categoryList = bookDao.listAllCategory();
				int bookCount = bookDao.selectBookCount();
				int userCount = userDao.selectUserCount();
	 			
				request.setAttribute("userList", userList);
				request.setAttribute("bookList", bookList);
				request.setAttribute("categoryList", categoryList);
				request.setAttribute("userCount", userCount);
				request.setAttribute("bookCount", bookCount);
				
				
			} catch (SQLException e) {
				
				e.printStackTrace();
			}
			
			if( action.equalsIgnoreCase("default")) {
				
				dispatcher = request.getRequestDispatcher("dashboard.jsp");
				dispatcher.forward(request, response);
				
			}else if(action.equals("categoryDel")) {
				
//				System.out.println(action);
//				System.out.println(request.getParameter("name"));
				 
				
				try {
					if( bookDao.delCategory(request.getParameter("name")) ) {
						
						List<Category> categoryList = bookDao.listAllCategory();
						request.setAttribute("categoryList", categoryList);
						
						dispatcher = request.getRequestDispatcher("dashboard.jsp");
						dispatcher.forward(request, response);
					
					}else {
						
						List<Category> categoryList = bookDao.listAllCategory();
						request.setAttribute("categoryList", categoryList);
						
						dispatcher = request.getRequestDispatcher("dashboard.jsp");
						dispatcher.forward(request, response);
					
					}
					
				} catch (SQLException e) {
					
					e.printStackTrace();
				}
				
			
			}else if( action.equalsIgnoreCase("delBook")) {
				
//				System.out.println(action);
//				System.out.println(request.getParameter("id"));
				
				try {
					
					if( bookDao.delBook(Integer.parseInt(request.getParameter("id"))) ) {
						
						List<Book> bookList = bookDao.dashList();
						int bookCount = bookDao.selectBookCount();
						
						request.setAttribute("bookCount", bookCount);
						request.setAttribute("bookList", bookList);
						
						dispatcher = request.getRequestDispatcher("dashboard.jsp");
						dispatcher.forward(request, response);
						
					}else {
						
						List<Book> bookList = bookDao.dashList();
						int bookCount = bookDao.selectBookCount();
						
						request.setAttribute("bookCount", bookCount);
						request.setAttribute("bookList", bookList);
						
						dispatcher = request.getRequestDispatcher("dashboard.jsp");
						dispatcher.forward(request, response);
					}
					
				} catch (NumberFormatException | SQLException e) {

					e.printStackTrace();
				}
			}
		
		
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
		userDao = new UserDao();
		bookDao = new BookDao();
		
		String action = request.getParameter("action") == null ? "default" : request.getParameter("action");
		
		if( action.equalsIgnoreCase("addCategory") ) {
			
			
			try {
				
				if( bookDao.addCategory(request.getParameter("categoryName"))) {
					
					List<User> userList = userDao.selectAllUsers();
					List<Book> bookList = bookDao.dashList();
					List<Category> categoryList = bookDao.listAllCategory();
					int userCount = userDao.selectUserCount();
					int bookCount = bookDao.selectBookCount();
					
					request.setAttribute("userList", userList);
					request.setAttribute("bookList", bookList);
					request.setAttribute("categoryList", categoryList);
					request.setAttribute("userCount", userCount);
					request.setAttribute("bookCount", bookCount);
					
					
					dispatcher = request.getRequestDispatcher("/dashboard.jsp");
					dispatcher.forward(request, response);
				
				}else {
					
					System.out.println("Fail");
				}
				
			} catch (SQLException e) {
				
				e.printStackTrace();
			}
			
		
		}else if( action.equalsIgnoreCase("addBook") ) {
			
			book = new Book();
			
			book.setTitle(request.getParameter("title"));
			book.setAuthor(request.getParameter("author"));
			book.setPublisher(request.getParameter("publisher"));
			book.setCategory(request.getParameter("category"));
			book.setPublishYear(Integer.parseInt(request.getParameter("publishYear")));
			book.setDescription(request.getParameter("description"));
			book.setLink(request.getParameter("link"));
			
			Part filePart = request.getPart("bookcover");
		    String fileName = filePart.getSubmittedFileName();
		    
		    book.setCover(fileName);
//		    for (Part part : request.getParts()) {
//		      part.write("C:/Users/Yan Naing Soe/eclipse-workspace/ucsylibraryUpdate.zip_expanded/ucsylibrary/src/profilepics/" + fileName);
//		    }
		    
		    String relativePath = "/bookcovers/";
		    String absPath = getServletContext().getRealPath(relativePath);
		    FileOutputStream fos = new FileOutputStream(absPath+fileName);
		    
		    
		    InputStream is = filePart.getInputStream();
		    byte[] data = new byte[is.available()];
		    is.read(data);
		    fos.write(data);
		    fos.close();
			
			try {
				
				if( !bookDao.selectBook(book) ) {
					
					if( bookDao.addBook(book) ) {
						
						List<User> userList = userDao.selectAllUsers();
						List<Book> bookList = bookDao.dashList();
						List<Category> categoryList = bookDao.listAllCategory();
						int userCount = userDao.selectUserCount();
						int bookCount = bookDao.selectBookCount();
						
						request.setAttribute("userList", userList);
						request.setAttribute("bookList", bookList);
						request.setAttribute("categoryList", categoryList);
						request.setAttribute("userCount", userCount);
						request.setAttribute("bookCount", bookCount);
						
						dispatcher = request.getRequestDispatcher("/dashboard.jsp");
						dispatcher.forward(request, response);
						
					}
					
				}else {
					
					List<User> userList = userDao.selectAllUsers();
					List<Book> bookList = bookDao.dashList();
					List<Category> categoryList = bookDao.listAllCategory();
					int userCount = userDao.selectUserCount();
					int bookCount = bookDao.selectBookCount();
					
					request.setAttribute("userList", userList);
					request.setAttribute("bookList", bookList);
					request.setAttribute("categoryList", categoryList);
					request.setAttribute("userCount", userCount);
					request.setAttribute("bookCount", bookCount);
					
					dispatcher = request.getRequestDispatcher("/dashboard.jsp");
					dispatcher.forward(request, response);
					
				}
				
			} catch (SQLException e) {
				
				e.printStackTrace();
			}
			
			
		}else if(action.equalsIgnoreCase("editBook")) {
			
			book = new Book();
			
			System.out.println(action);
			System.out.println(request.getParameter("title"));
			System.out.println(request.getParameter("id"));
			System.out.println(request.getParameter("author"));
			System.out.println(request.getParameter("publisher"));
			System.out.println(request.getParameter("publishYear"));
			System.out.println(request.getParameter("description"));
			System.out.println(request.getParameter("category"));
			System.out.println(request.getParameter("link"));

			book.setTitle(request.getParameter("title"));
			book.setId(Integer.parseInt(request.getParameter("id")));
			book.setAuthor(request.getParameter("author"));
			book.setPublisher(request.getParameter("publisher"));
			book.setPublishYear(Integer.parseInt(request.getParameter("publishYear")));
			book.setDescription(request.getParameter("description"));
			book.setCategory(request.getParameter("category"));
			book.setLink(request.getParameter("link"));
			
			try {
				if( bookDao.editBook(book) ) {
					
					List<User> userList = userDao.selectAllUsers();
					List<Book> bookList = bookDao.dashList();
					List<Category> categoryList = bookDao.listAllCategory();
					int userCount = userDao.selectUserCount();
					int bookCount = bookDao.selectBookCount();
					
					request.setAttribute("userList", userList);
					request.setAttribute("bookList", bookList);
					request.setAttribute("categoryList", categoryList);
					request.setAttribute("userCount", userCount);
					request.setAttribute("bookCount", bookCount);
					
					dispatcher = request.getRequestDispatcher("/dashboard.jsp");
					dispatcher.forward(request, response);
					
				}else {
					
					List<User> userList = userDao.selectAllUsers();
					List<Book> bookList = bookDao.dashList();
					List<Category> categoryList = bookDao.listAllCategory();
					int userCount = userDao.selectUserCount();
					int bookCount = bookDao.selectBookCount();
					
					request.setAttribute("userList", userList);
					request.setAttribute("bookList", bookList);
					request.setAttribute("categoryList", categoryList);
					request.setAttribute("userCount", userCount);
					request.setAttribute("bookCount", bookCount);
					
					dispatcher = request.getRequestDispatcher("/dashboard.jsp");
					dispatcher.forward(request, response);
				}
				
			} catch (SQLException e) {
				
				e.printStackTrace();
			}
			
		}else {
			
			PrintWriter pw = response.getWriter();
			
			pw.println("Wrong");
		}
		
		
		
	}

}
