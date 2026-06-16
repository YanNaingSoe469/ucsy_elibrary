package controller;

import java.io.FileOutputStream;
import beans.User;
import daos.UserDao;

import java.io.IOException;
import java.io.InputStream;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@WebServlet("/FileHandler")
@MultipartConfig(
  fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
  maxFileSize = 1024 * 1024 * 10,      // 10 MB
  maxRequestSize = 1024 * 1024 * 100   // 100 MB
)
public class FileHandler extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private UserDao userDao = null;
	private RequestDispatcher dispatcher = null;
    
    public FileHandler() {
        userDao = new UserDao();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		Part filePart = request.getPart("profile_image");
	    String fileName = filePart.getSubmittedFileName();
//	    for (Part part : request.getParts()) {
//	      part.write("C:/Users/Yan Naing Soe/eclipse-workspace/ucsylibraryUpdate.zip_expanded/ucsylibrary/src/profilepics/" + fileName);
//	    }
	    
	    String wantedFolder = "/profilepics/";
	    String absolutePath = getServletContext().getRealPath(wantedFolder);
	    
	    System.out.println(absolutePath);
	    
	    FileOutputStream fos = new FileOutputStream(absolutePath + fileName);
	    
	    System.out.println(fos);
	    
	    InputStream is = filePart.getInputStream();
	    byte[] data = new byte[is.available()];
	    is.read(data);
	    fos.write(data);
	    fos.close();
	    
	    HttpSession session = request.getSession();
	    User peer = (User) session.getAttribute("info");
	    peer.setProfileImg(fileName);
	    try {
			if(userDao.addProfileImg(peer.getEmail(), fileName) && peer.getRole().equals("admin")) {
				request.setAttribute("info", peer);
				dispatcher = request.getRequestDispatcher("/admin-profile.jsp");
				dispatcher.forward(request, response);
			}else if(userDao.addProfileImg(peer.getEmail(), fileName) && peer.getRole().equals("user")) {
				request.setAttribute("info", peer);
				dispatcher = request.getRequestDispatcher("/user-profile.jsp");
				dispatcher.forward(request, response);
			}
		} catch (SQLException e) {
			
			e.printStackTrace();
		}
	}

}
