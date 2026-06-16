package daos;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.*;

import beans.Book;
import beans.Category;
import utils.DBConnection;

public class BookDao {
	private Connection connection = null;
	private Statement statement = null;
	private ResultSet resultSet = null;
	private PreparedStatement prep = null;
	
	public BookDao() {
		
	}
	
	public List<Book> listAll(){
		
		List<Book> booklist = null;
		Book book = null;
		
		try {
			
			booklist = new ArrayList<Book>();
			
			connection = DBConnection.openConnection();
			statement = connection.createStatement();
			resultSet = statement.executeQuery("select id, title, author, publisher, book_description, category, publish_year, link, img from book order by id desc;");
			
			while(resultSet.next()) {
				
				book = new Book();
				
				book.setId(resultSet.getInt("id"));
				book.setTitle(resultSet.getString("title"));
				book.setAuthor(resultSet.getString("author"));
				book.setPublisher(resultSet.getString("publisher"));
				book.setDescription(resultSet.getString("book_description"));
				book.setCategory(resultSet.getString("category"));
				book.setPublishYear(resultSet.getInt("publish_year"));
				book.setLink(resultSet.getString("link"));
				book.setCover(resultSet.getString("img"));
				
				booklist.add(book);
			}
		}catch(SQLException exception) {
			
			exception.printStackTrace();
		}
		return booklist;
	}
	
public List<Book> dashList(){
		
		List<Book> booklist = null;
		Book book = null;
		
		try {
			
			booklist = new ArrayList<Book>();
			
			connection = DBConnection.openConnection();
			statement = connection.createStatement();
			resultSet = statement.executeQuery("select id, title, author, publisher, book_description, category, publish_year, link, img from book;");
			
			while(resultSet.next()) {
				
				book = new Book();
				
				book.setId(resultSet.getInt("id"));
				book.setTitle(resultSet.getString("title"));
				book.setAuthor(resultSet.getString("author"));
				book.setPublisher(resultSet.getString("publisher"));
				book.setDescription(resultSet.getString("book_description"));
				book.setCategory(resultSet.getString("category"));
				book.setPublishYear(resultSet.getInt("publish_year"));
				book.setLink(resultSet.getString("link"));
				book.setCover(resultSet.getString("img"));
				
				booklist.add(book);
			}
		}catch(SQLException exception) {
			
			exception.printStackTrace();
		}
		return booklist;
	}
	
	public List<Book> search(String pattern){
		
		List<Book> booklist = null;
		Book book = null;
		
		try {
			
			booklist = new ArrayList<Book>();
			String query = "select id, title, author, publisher, book_description, category, publish_year, link, img from book where title like '%"+pattern+"%'";
			connection = DBConnection.openConnection();
			statement = connection.createStatement();
			resultSet = statement.executeQuery(query);
			System.out.println(query);
			while(resultSet.next()) {
				
				book = new Book();
				
				book.setId(resultSet.getInt("id"));
				book.setTitle(resultSet.getString("title"));
				book.setAuthor(resultSet.getString("author"));
				book.setPublisher(resultSet.getString("publisher"));
				book.setDescription(resultSet.getString("book_description"));
				book.setCategory(resultSet.getString("category"));
				book.setPublishYear(resultSet.getInt("publish_year"));
				book.setLink(resultSet.getString("link"));
				book.setCover(resultSet.getString("img"));
				
				booklist.add(book);
			}
		}catch(SQLException exception) {
			
			exception.printStackTrace();
		}
		return booklist;
	}
	
	@SuppressWarnings("unused")
	public List<Book> filter(String author, String publisher, String category, int publishedYear) throws SQLException{
		List<Book> booklist = new ArrayList<Book>();
		int publishedyear = publishedYear;
		Book book;
		
		connection = DBConnection.openConnection();
		String query = "";
		
		if(author != null && publisher != null && category != null && publishedyear != -1) {
			query = "select * from book where author = '"+author+"' and publisher = '"+publisher+"' and category = '"+category+"' and publish_year = "+publishedyear;
		}else if(author != null && publisher != null && category != null && publishedyear == -1) {
			query = "select * from book where author = '"+author+"' and publisher = '"+publisher+"' and category = '"+category + "'";
		}else if(author != null && category != null && publishedyear != -1 && publisher == null) {
			query = "select * from book where author = '"+author+"' and category = '"+category+"' and publish_year = "+publishedyear;
		}else if(author != null && publisher != null && publishedyear != -1 && category == null) {
			query = "select * from book where author = '"+author+"' and publisher = '"+publisher+"' and publish_year = "+publishedyear;
		}else if(publisher != null && category != null && publishedyear != -1 && author == null) {
			query = "select * from book where publisher = '"+publisher+"' and category = '"+category+"' and publish_year = "+publishedyear;
		}else if(author != null && category != null && publisher == null && publishedyear == -1) {
			query = "select * from book where author = '"+author+"' and category = '"+category + "'";
		}else if(category != null && publisher != null && author == null && publishedyear == -1) {
			query = "select * from book where category = '"+category+"' and publisher = '"+publisher + "'";
		}else if(author != null && publisher != null && publishedyear == -1 && category == null) {
			query = "select * from book where author = '"+author+"' and publisher = '"+publisher + "'";
		}else if(author != null && publishedyear != -1 && publisher == null && category == null) {
			query = "select * from book where author = '"+author+"' and publish_year = "+publishedyear;
		}else if(category != null && publishedyear != -1 && author == null && publisher == null) {
			query = "select * from book where category = '"+category+"' and publisher = '"+publisher + "'";
		}else if(publisher != null && publishedyear != -1 && author == null && category == null) {
			query = "select * from book where publisher = '"+publisher+"' and publish_year = "+publishedyear;
		}else if(author != null && category == null && publisher == null && publishedyear == -1) {
			query = "select * from book where author = '"+author + "'";
		}else if(category != null && author == null && publisher == null && publishedyear == -1) {
			query = "select * from book where category = '"+category + "'";
		}else if(publisher != null && author == null && category == null && publishedyear == -1) {
			query = "select * from book where publisher = '"+publisher + "'";
		}else if(publishedyear != -1 && author == null && publisher == null && category == null) {
			query = "select * from book where publish_year = "+publishedyear;
		}
		
		System.out.println(query);
		
		statement = connection.createStatement();
		resultSet = statement.executeQuery(query);
		
		while(resultSet.next()) {
			
			book = new Book();
			
			book.setId(resultSet.getInt("id"));
			book.setTitle(resultSet.getString("title"));
			book.setAuthor(resultSet.getString("author"));
			book.setPublisher(resultSet.getString("publisher"));
			book.setDescription(resultSet.getString("book_description"));
			book.setCategory(resultSet.getString("category"));
			book.setPublishYear(resultSet.getInt("publish_year"));
			book.setLink(resultSet.getString("link"));
			book.setCover(resultSet.getString("img"));
			
			booklist.add(book);
		}
		return booklist;
	}
	
	public List<String> listAuthors() throws SQLException{
		connection = DBConnection.openConnection();
		statement = connection.createStatement();
		resultSet = statement.executeQuery("select distinct author from book");
		
		List<String> authorlist = new ArrayList<String>();
		String author;
		while(resultSet.next()) {
			author = resultSet.getString("author");
			authorlist.add(author);
		}
		return authorlist;
	}
	
	public List<String> listPublishers() throws SQLException{
		connection = DBConnection.openConnection();
		statement = connection.createStatement();
		resultSet = statement.executeQuery("select distinct publisher from book");
		
		List<String> publisherlist = new ArrayList<String>();
		String publisher;
		while(resultSet.next()) {
			publisher = resultSet.getString("publisher");
			publisherlist.add(publisher);
		}
		return publisherlist;
	}
	
	public List<String> listCategory() throws SQLException{
		connection = DBConnection.openConnection();
		statement = connection.createStatement();
		resultSet = statement.executeQuery("select distinct category from book");
		
		List<String> categorylist = new ArrayList<String>();
		String category;
		while(resultSet.next()) {
			category = resultSet.getString("category");
			categorylist.add(category);
		}
		return categorylist;
	}
	
	public List<String> listYears() throws SQLException{
		connection = DBConnection.openConnection();
		statement = connection.createStatement();
		resultSet = statement.executeQuery("select distinct publish_year from book");
		
		List<String> yearlist = new ArrayList<String>();
		String year;
		while(resultSet.next()) {
			year = resultSet.getString("publish_year");
			yearlist.add(year);
		}
		return yearlist;
	}
	
	public List<Book> listAllDesc(){
		
		List<Book> booklist = null;
		Book book = null;
		
		try {
			
			booklist = new ArrayList<Book>();
			
			connection = DBConnection.openConnection();
			statement = connection.createStatement();
			resultSet = statement.executeQuery("select id, title, author, publisher, book_description, category, publish_year, link, img from book ORDER BY id DESC;");
			
			while(resultSet.next()) {
				
				book = new Book();
				
				book.setId(resultSet.getInt("id"));
				book.setTitle(resultSet.getString("title"));
				book.setAuthor(resultSet.getString("author"));
				book.setPublisher(resultSet.getString("publisher"));
				book.setDescription(resultSet.getString("book_description"));
				book.setCategory(resultSet.getString("category"));
				book.setPublishYear(resultSet.getInt("publish_year"));
				book.setLink(resultSet.getString("link"));
				book.setCover(resultSet.getString("img"));
				
				booklist.add(book);
			}
		}catch(SQLException exception) {
			
			exception.printStackTrace();
		}
		return booklist;
	}
	
	public int selectBookCount() throws SQLException {
		
		int count = 0;
		
		connection = DBConnection.openConnection();
		
		statement = connection.createStatement();
		
		resultSet = statement.executeQuery("SELECT COUNT(id) AS book_count FROM book");
		
		while( resultSet.next() ) {
			
			count = resultSet.getInt("book_count");
		}
		
		return count;
	}
	
	public boolean addBook(Book book) throws SQLException {
		
		boolean flag = false;
		
		connection = DBConnection.openConnection();
		
		prep = connection.prepareStatement("INSERT INTO book(title, author, publisher, publish_year, book_description, category, link, img ) VALUES (?,?,?,?,?,?,?, ?)");
		
		prep.setString(1, book.getTitle());
		prep.setString(2, book.getAuthor());
		prep.setString(3, book.getPublisher());
		prep.setInt(4, book.getPublishYear());
		prep.setString(5, book.getDescription());
		prep.setString(6, book.getCategory());
		prep.setString(7, book.getLink());
		prep.setString(8, book.getCover());		
		flag = prep.executeUpdate() > 0 ? true : flag;
		
		return flag;
	}

	// Category Data Access Objects  /////////////////////////////////////////////////////////////////
	
	public List<Category> listAllCategory(){
		
		List<Category> categorylist = null;
		Category category = null;
		
		try {
			
			categorylist = new ArrayList<Category>();
			
			connection = DBConnection.openConnection();
			statement = connection.createStatement();
			resultSet = statement.executeQuery("select * from category;");
			
			while(resultSet.next()) {
				
				category = new Category();
				
				
				category.setTitle(resultSet.getString("category_title"));
				
				
				categorylist.add(category);
			}
		}catch(SQLException exception) {
			
			exception.printStackTrace();
		}
		return categorylist;
	}
	
	public boolean addCategory(String category) throws SQLException {
		
		boolean flag = false;
		int status;
		
		connection = DBConnection.openConnection();
		
		prep = connection.prepareStatement("INSERT INTO category VALUE (?)");
		
		prep.setString(1, category.toLowerCase());
		
		try {
			
			status = prep.executeUpdate();
		
		}catch(Exception exception) {
			
			status = 1;
		}
		
		flag = status > 0 ? true : flag;
		
		return flag;
		
	}
	
	public boolean delCategory(String categoryName) throws SQLException {
		
		boolean flag = false;
		
		connection = DBConnection.openConnection();
		
		prep = connection.prepareStatement("DELETE FROM category WHERE category_title = ? ");
		
		prep.setString(1, categoryName);
		
		flag = prep.executeUpdate() > 0 ? true : flag;
		
		return flag;
	}
	
public boolean editBook(Book book) throws SQLException {
		
		boolean flag = false;
		
		connection = DBConnection.openConnection();
		
		String sql = "UPDATE book SET title = ?, author = ?, publisher = ?, publish_year = ?, book_description = ?, category = ?, link = ? WHERE id = ?";
		
		prep = connection.prepareStatement(sql);

		prep.setString(1, book.getTitle());
		prep.setString(2, book.getAuthor());
		prep.setString(3, book.getPublisher());
		prep.setInt(4, book.getPublishYear());
		prep.setString(5, book.getDescription());
		prep.setString(6, book.getCategory());
		prep.setString(7, book.getLink());
		prep.setInt(8, book.getId());
		
		flag = prep.executeUpdate() > 0 ? true : flag;
		
		return flag;
		
	}

public boolean delBook(int bookId) throws SQLException {
	
	boolean flag = false;
	
	connection = DBConnection.openConnection();
	
	prep = connection.prepareStatement("DELETE FROM book WHERE id = ? ");
	
	prep.setInt(1, bookId);
	
	flag = prep.executeUpdate() > 0 ? true : flag;
	
	return flag;
}

public boolean selectBook(Book book) throws SQLException {
	
	boolean flag = false;
	
	connection = DBConnection.openConnection();
	
	prep = connection.prepareStatement("SELECT * FROM book WHERE title = ? AND author = ? AND publisher = ? AND category = ? AND publish_year = ? AND link = ? ");
	
	prep.setString(1, book.getTitle());
	prep.setString(2, book.getAuthor());
	prep.setString(3, book.getPublisher());
	prep.setString(4, book.getCategory());
	prep.setInt(5, book.getPublishYear());
	prep.setString(6, book.getLink());
	
	flag = prep.executeQuery().next();
	
	return flag;
}
}