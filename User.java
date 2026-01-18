package model;

public class User {
    private String username;
    private String password;
    private String role;

    // Existing constructor (DO NOT REMOVE)
    public User(String username, String role) {
        this.username = username;
        this.role = role;
    }

    // ✅ ADD THIS CONSTRUCTOR (FIX)
    public User(String username, String password, String role) {
        this.username = username;
        this.password = password;
        this.role = role;
    }

    public String getUsername() {
        return username;
    }

    public String getRole() {
        return role;
    }
}
