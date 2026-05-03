package dao;

import model.User;

public interface UserDAO {

    void addUser(User user);

    User findByUsername(String username);
}
