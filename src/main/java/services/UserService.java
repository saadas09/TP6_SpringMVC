package services;

import dao.UserDAO;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class UserService {

    private final UserDAO userDao;

    @Autowired
    public UserService(UserDAO userDao) {
        this.userDao = userDao;
    }

    public String register(String username, String password, String fullName) {
        if (username == null || username.trim().isEmpty()) {
            return "Username obligatoire";
        }
        if (password == null || password.trim().isEmpty()) {
            return "Mot de passe obligatoire";
        }

        User existing = userDao.findByUsername(username.trim());
        if (existing != null) {
            return "Username deja utilise";
        }

        User user = new User();
        user.setUsername(username.trim());
        user.setPassword(hashPassword(password));
        user.setFullName(fullName != null ? fullName.trim() : null);
        userDao.addUser(user);
        return null;
    }

    public User authenticate(String username, String password) {
        if (username == null || password == null) {
            return null;
        }

        User user = userDao.findByUsername(username.trim());
        if (user == null) {
            return null;
        }

        String hashed = hashPassword(password);
        if (!hashed.equals(user.getPassword())) {
            return null;
        }

        return user;
    }

    private String hashPassword(String password) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] hashed = digest.digest(password.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte b : hashed) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException("Hash error", e);
        }
    }
}
