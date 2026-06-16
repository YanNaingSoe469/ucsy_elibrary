package daos;
import beans.User;
import utils.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDao {
	private Connection connection;
	private Statement statement;
	private PreparedStatement prep;
	private ResultSet resultSet;
	
	public UserDao() {
		connection = null;
		statement = null;
		prep = null;
		resultSet = null;
		
	}
	
	public boolean save(User user) throws SQLException {
		boolean flag = false;
		connection = DBConnection.openConnection();
		prep = connection.prepareStatement("insert into users(name, email, password, contact_no) values(?, ?, ?, ?)");
		prep.setString(1, user.getName());
		prep.setString(2, user.getEmail());
		prep.setString(3, user.getPassword());
		prep.setString(4, user.getContactNo());
		int status = prep.executeUpdate();
		flag = ( status > 0 ) ? true : flag;
		return flag;
	}

	public boolean validate(User user)throws SQLException{
		boolean flag = false;
		connection = DBConnection.openConnection();
		prep = connection.prepareStatement("select * from users where email = ? and password = ?");
		prep.setString(1, user.getEmail());
		prep.setString(2, user.getPassword());
		resultSet = prep.executeQuery();
		flag = resultSet.next();
		return flag;
	}
	
	public User getInfo(User user) throws SQLException {
		
		
		connection = DBConnection.openConnection();
		
		prep = connection.prepareStatement("SELECT * FROM users WHERE email = ?");
		prep.setString(1, user.getEmail());
		resultSet = prep.executeQuery();
		
		while( resultSet.next() ) {
			
			user.setName(resultSet.getString("name"));
			user.setRole(resultSet.getString("u_role"));
			
		}
		
		return user;
	}
	
	public boolean update(User user) throws SQLException {
		boolean flag = false;
		connection = DBConnection.openConnection();
		prep = connection.prepareStatement("update users set name = ?, password = ?, contact_no = ? where email = ?");
		prep.setString(1, user.getName());
		prep.setString(2, user.getPassword());
		prep.setString(3, user.getContactNo());
		prep.setString(4, user.getEmail());
		
		flag = (prep.executeUpdate() > 0)? true:false;
		
		return flag; 
	}
	
	public boolean addProfileImg(String email, String fileName) throws SQLException {
		boolean flag;
		connection = DBConnection.openConnection();
		prep = connection.prepareStatement("update users set profile_img = ? where email = ?");
		prep.setString(1, fileName);
		prep.setString(2, email);
		flag = (prep.executeUpdate() > 0)? true:false;
		return flag;
	}
	
	public User getDetail(String email) throws SQLException {
		User user = new User();
		connection = DBConnection.openConnection();
		prep = connection.prepareStatement("select * from users where email = ?");
		prep.setString(1, email);
		resultSet = prep.executeQuery();
		while(resultSet.next()) {
			user.setId(resultSet.getInt("id"));
			user.setName(resultSet.getString("name"));
			user.setEmail(resultSet.getString("email"));
			user.setPassword(resultSet.getString("password"));
			user.setContactNo(resultSet.getString("contact_no"));
			user.setRole(resultSet.getString("u_role"));
			user.setProfileImg(resultSet.getString("profile_img"));
		}
		return user;
	}
	
	public List<User> selectAllUsers() throws SQLException {
		
		List<User> userList = new ArrayList<User>();
		
		User user = null;
		
		connection = DBConnection.openConnection();
		
		statement = connection.createStatement();
		
		resultSet = statement.executeQuery("SELECT * FROM users ORDER BY u_role, id;");
		
		while( resultSet.next() ) {
			
			user = new User();
			
			user.setId(resultSet.getInt("id"));
			user.setName(resultSet.getString("name"));
			user.setEmail(resultSet.getString("email"));
			user.setPassword(resultSet.getString("password"));
			user.setContactNo(resultSet.getString("contact_no"));
			user.setRole(resultSet.getString("u_role"));
			user.setProfileImg(resultSet.getString("profile_img"));
			
			userList.add(user);
		}
		
		return userList;
	} 
	
	public int selectUserCount() throws SQLException {
		
		int count = 0;
		
		connection = DBConnection.openConnection();
		
		statement = connection.createStatement();
		
		resultSet = statement.executeQuery("SELECT COUNT(id) AS user_count FROM users");
		
		while( resultSet.next() ) {
			
			count = resultSet.getInt("user_count");
		}
		
		return count;
	}
	
	
}