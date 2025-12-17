package dto;

public class kycDTO2 {
    private String fullName;
    private String dob;
    private String email;
    private String frontPath;
    private String backPath;
    private String pinHash;  // ★追加

    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }

    public String getDob() { return dob; }
    public void setDob(String dob) { this.dob = dob; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getFrontPath() { return frontPath; }
    public void setFrontPath(String frontPath) { this.frontPath = frontPath; }

    public String getBackPath() { return backPath; }
    public void setBackPath(String backPath) { this.backPath = backPath; }

    public String getPinHash() { return pinHash; }
    public void setPinHash(String pinHash) { this.pinHash = pinHash; }
}
