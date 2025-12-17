package servlet;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.UUID;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import dao.KycDAO;
import dto.kycDTO;

@WebServlet("/KycServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,  // 1MB
    maxFileSize = 10 * 1024 * 1024,   // 10MB
    maxRequestSize = 20 * 1024 * 1024 // 20MB
)
public class KycServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // upload ディレクトリ名（Web アプリの相対パス）
    private static final String UPLOAD_DIR = "C:Users\\236011\\Documents\\uploads";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        try {
            // フォーム値
            String fullName = request.getParameter("fullName");
            String dob = request.getParameter("dob");
            String email = request.getParameter("email");

            String pin = request.getParameter("pin");
            String pinConfirm = request.getParameter("pinConfirm");

            // ★ PINが一致しない場合
            if (pin == null || pinConfirm == null || !pin.equals(pinConfirm)) {
                response.setContentType("text/plain; charset=UTF-8");
                response.getWriter().write("暗証番号が一致しません");
                return;
            }

            // ★ ハッシュ化
            String pinHash = hashPin(pin);
            // parts
            Part frontPart = request.getPart("front");
            Part backPart = request.getPart("back");

            // 保存先の実際のパス（WebContent/uploads）
            String appPath = request.getServletContext().getRealPath("");
            Path uploadPath = Path.of(appPath, UPLOAD_DIR);
            if (!Files.exists(uploadPath)) {
                Files.createDirectories(uploadPath);
            }

            // 保存ファイル名をユニークにして保存
            String frontFileName = uniqueFileName(frontPart);
            String backFileName = uniqueFileName(backPart);

            Path frontFile = uploadPath.resolve(frontFileName);
            Path backFile = uploadPath.resolve(backFileName);

            try (InputStream in = frontPart.getInputStream()) {
                Files.copy(in, frontFile, StandardCopyOption.REPLACE_EXISTING);
            }
            try (InputStream in = backPart.getInputStream()) {
                Files.copy(in, backFile, StandardCopyOption.REPLACE_EXISTING);
            }

            // DB に保存する相対パス（web から参照できる形）
            String dbFrontPath = UPLOAD_DIR + "/" + frontFileName;
            String dbBackPath  = UPLOAD_DIR + "/" + backFileName;

            kycDTO dto = new kycDTO();
            dto.setFullName(fullName);
            dto.setDob(dob);
            dto.setEmail(email);
            dto.setPinHash(pinHash);
            dto.setFrontPath(dbFrontPath);
            dto.setBackPath(dbBackPath);

            KycDAO dao = new KycDAO();
            boolean ok = dao.insert(dto);

            if (ok) {
                // forward で完了ページへ（名前を渡す）
                request.setAttribute("name", fullName);
                request.getRequestDispatcher("submitKyc.jsp").forward(request, response);
            } else {
                response.setContentType("text/plain; charset=UTF-8");
                response.getWriter().write("DB登録に失敗しました");
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    private String hashPin(String pin) {
        try {
            java.security.MessageDigest md = java.security.MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(pin.getBytes("UTF-8"));

            StringBuilder sb = new StringBuilder();
            for (byte b : hash) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();

        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }


	private String uniqueFileName(Part part) {
        String submitted = part.getSubmittedFileName();
        String ext = "";
        if (submitted != null && submitted.lastIndexOf('.') != -1) {
            ext = submitted.substring(submitted.lastIndexOf('.'));
        }
        String uuid = UUID.randomUUID().toString().replaceAll("-", "");
        // 例: 20251120_uuid_front.jpg などにするなら付け足す
        return uuid + ext;
    }
}
