package com.mycompany.ecommproj.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/** Database settings come from environment variables; the defaults suit a local XAMPP setup. */
public final class Db {

    private Db() {
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(
                setting("DB_URL", "jdbc:mysql://localhost:3306/ecomm"),
                setting("DB_USER", "root"),
                setting("DB_PASSWORD", ""));
    }

    private static String setting(String name, String fallback) {
        String value = System.getenv(name);
        return value == null ? fallback : value;
    }
}
