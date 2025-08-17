package Models;

import java.util.HashMap;
import java.util.Map;

public class UserService {
	public static Map<String, User> users = new HashMap<>();

	 public static void addUser(String username, String password) {
	        users.put(username, new User(username, password));
	    }

	    public static User getUser(String username) {
	        return users.get(username);
	    }

	    public static boolean isUserExists(String username) {
	        return users.containsKey(username);
	    }

	    public static boolean validate(String username, String password) {
	        User user = users.get(username);
	        return user != null && user.getPassword().equals(password);
	    }

}
