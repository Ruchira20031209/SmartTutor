package com.Smarttutor.service;

import com.Smarttutor.model.User;
import com.Smarttutor.util.StorageUtil;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

public class UserService {
    private static final String USERS_FILE = "users.txt";
    private static final String TUTORS_FILE = "tutors.txt";
    private static final String ADMINS_FILE = "admins.txt";

    public boolean registerUser(User user) {
        if (isUserExists(user.getUsername(), user.getEmail())) {
            return false;
        }

        try {
            StorageUtil.appendLine(getFileNameForRole(user.getRole()), user.toCSV());
            return true;
        } catch (IOException e) {
            return false;
        }
    }

    public boolean isUserExists(String username, String email) {
        for (String role : List.of("student", "tutor", "admin")) {
            for (User user : getAllUsers(role)) {
                if (user.getUsername().equalsIgnoreCase(username) || user.getEmail().equalsIgnoreCase(email)) {
                    return true;
                }
            }
        }
        return false;
    }

    public User authenticate(String usernameOrEmail, String password) {
        for (String role : List.of("student", "tutor", "admin")) {
            for (User user : getAllUsers(role)) {
                if ((user.getUsername().equalsIgnoreCase(usernameOrEmail) || user.getEmail().equalsIgnoreCase(usernameOrEmail))
                        && user.getPassword().equals(password)) {
                    return user;
                }
            }
        }
        return null;
    }

    public List<User> getAllUsers(String role) {
        List<User> users = new ArrayList<>();

        try {
            for (String line : StorageUtil.readLines(getFileNameForRole(role))) {
                User user = parseUser(line);
                if (user != null) {
                    users.add(user);
                }
            }
        } catch (IOException e) {
            return users;
        }

        return users;
    }

    public boolean updateStudentDetails(User updatedUser) {
        return updateUserDetails(updatedUser);
    }

    public boolean updateUserDetails(User updatedUser) {
        List<User> users = getAllUsers(updatedUser.getRole());
        boolean updated = false;

        for (int i = 0; i < users.size(); i++) {
            User existing = users.get(i);
            if (existing.getUsername().equals(updatedUser.getUsername())) {
                if ((updatedUser.getSubject() == null || updatedUser.getSubject().isBlank()) && existing.getSubject() != null) {
                    updatedUser.setSubject(existing.getSubject());
                }
                users.set(i, updatedUser);
                updated = true;
                break;
            }
        }

        return updated && saveUsers(updatedUser.getRole(), users);
    }

    public boolean updatePassword(String role, String username, String newPassword) {
        User user = getUserByUsernameAndRole(username, role);
        if (user == null) {
            return false;
        }

        user.setPassword(newPassword);
        return updateUserDetails(user);
    }

    public boolean deleteUser(String username, String role) {
        List<User> users = getAllUsers(role);
        boolean removed = false;

        Iterator<User> iterator = users.iterator();
        while (iterator.hasNext()) {
            if (iterator.next().getUsername().equals(username)) {
                iterator.remove();
                removed = true;
                break;
            }
        }

        return removed && saveUsers(role, users);
    }

    public User getUserByUsernameAndRole(String username, String role) {
        for (User user : getAllUsers(role)) {
            if (user.getUsername().equals(username)) {
                return user;
            }
        }
        return null;
    }

    public User findUserByUsernameOrEmail(String role, String identifier) {
        for (User user : getAllUsers(role)) {
            if (user.getUsername().equalsIgnoreCase(identifier) || user.getEmail().equalsIgnoreCase(identifier)) {
                return user;
            }
        }
        return null;
    }

    private boolean saveUsers(String role, List<User> users) {
        List<String> lines = new ArrayList<>();
        for (User user : users) {
            lines.add(user.toCSV());
        }

        try {
            StorageUtil.writeLines(getFileNameForRole(role), lines);
            return true;
        } catch (IOException e) {
            return false;
        }
    }

    private User parseUser(String line) {
        String[] parts = line.split("\\s*,\\s*");
        if (parts.length < 4) {
            return null;
        }

        if (parts.length >= 5) {
            return new User(parts[0], parts[1], parts[2], parts[3], parts[4]);
        }

        return new User(parts[0], parts[1], parts[2], parts[3]);
    }

    private String getFileNameForRole(String role) {
        switch (role.toLowerCase()) {
            case "student":
                return USERS_FILE;
            case "tutor":
                return TUTORS_FILE;
            case "admin":
                return ADMINS_FILE;
            default:
                throw new IllegalArgumentException("Unknown role: " + role);
        }
    }
}
