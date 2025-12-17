package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import dto.kycDTO;

public class KycDAO2 {
    // 環境に合わせて修正してください
    private static final String URL = "jdbc:mysql://localhost/s3a208";
    private static final String USER = "root";
    private static final String PASS = "password"; // 実運用ではプロパティファイル等で管理

public boolean insert(kycDTO dto) throws Exception {
    String sql =
        "INSERT INTO kyc_users2 (full_name, dob, email, pin_hash, front_path, back_path) " +
        "VALUES (?, ?, ?, ?, ?, ?)";

    Class.forName("com.mysql.cj.jdbc.Driver");

    try (Connection con = DriverManager.getConnection(URL, USER, PASS);
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, dto.getFullName());
        ps.setString(2, dto.getDob());
        ps.setString(3, dto.getEmail());
        ps.setString(4, dto.getPinHash());  // ★追加
        ps.setString(5, dto.getFrontPath());
        ps.setString(6, dto.getBackPath());

        return ps.executeUpdate() > 0;
    }
}
}