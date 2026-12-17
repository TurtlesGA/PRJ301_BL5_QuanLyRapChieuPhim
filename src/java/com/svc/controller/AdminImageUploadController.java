package com.svc.controller;

import com.svc.util.JsonUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.Locale;
import java.util.Map;
import java.util.UUID;

@WebServlet(name = "AdminImageUploadController", urlPatterns = {"/admin/upload-image"})
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 10L * 1024L * 1024L,
        maxRequestSize = 12L * 1024L * 1024L
)
public class AdminImageUploadController extends HttpServlet {

    private static final Map<String, String> ALLOWED_CONTENT_TYPES = Map.of(
            "image/jpeg", "jpg",
            "image/jpg", "jpg",
            "image/png", "png",
            "image/webp", "webp",
            "image/gif", "gif",
            "image/avif", "avif"
    );

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Part filePart;
        try {
            filePart = request.getPart("file");
        } catch (IllegalStateException | ServletException e) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"File ảnh quá lớn (tối đa 10MB).\"}");
            return;
        }

        if (filePart == null || filePart.getSize() <= 0) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Không có tệp ảnh nào được chọn.\"}");
            return;
        }

        String contentType = filePart.getContentType() != null
                ? filePart.getContentType().toLowerCase(Locale.ROOT).split(";")[0].trim()
                : "";
        String ext = ALLOWED_CONTENT_TYPES.get(contentType);
        if (ext == null) {
            String submitted = filePart.getSubmittedFileName();
            if (submitted != null) {
                String lower = submitted.toLowerCase(Locale.ROOT);
                if (lower.endsWith(".jpg") || lower.endsWith(".jpeg")) ext = "jpg";
                else if (lower.endsWith(".png")) ext = "png";
                else if (lower.endsWith(".webp")) ext = "webp";
                else if (lower.endsWith(".gif")) ext = "gif";
                else if (lower.endsWith(".avif")) ext = "avif";
            }
        }

        if (ext == null) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Chỉ hỗ trợ ảnh JPG, PNG, WEBP, GIF hoặc AVIF.\"}");
            return;
        }

        String fileName = "gallery_" + UUID.randomUUID().toString().replace("-", "").substring(0, 16) + "." + ext;
        String realDirRaw = getServletContext().getRealPath("/assets/uploads/gallery");
        if (realDirRaw == null || realDirRaw.isBlank()) {
            JsonUtil.writeJson(response, 500,
                    "{\"success\":false,\"message\":\"Không xác định được thư mục lưu ảnh.\"}");
            return;
        }

        Path liveDir = Paths.get(realDirRaw);
        Files.createDirectories(liveDir);
        Path liveFile = liveDir.resolve(fileName);
        try (InputStream in = filePart.getInputStream()) {
            Files.copy(in, liveFile, StandardCopyOption.REPLACE_EXISTING);
        }

        // Mirror to source web/assets/uploads/gallery when running from build/web
        try {
            Path buildRoot = liveDir.getParent() != null && liveDir.getParent().getParent() != null
                    ? liveDir.getParent().getParent().getParent() : null;
            if (buildRoot != null && "build".equalsIgnoreCase(buildRoot.getParent() != null ? buildRoot.getParent().getFileName().toString() : "")) {
                Path projectRoot = buildRoot.getParent().getParent();
                Path srcDir = projectRoot.resolve("web").resolve("assets").resolve("uploads").resolve("gallery");
                Files.createDirectories(srcDir);
                Files.copy(liveFile, srcDir.resolve(fileName), StandardCopyOption.REPLACE_EXISTING);
            }
        } catch (Exception ignored) {
        }

        String publicUrl = request.getContextPath() + "/assets/uploads/gallery/" + fileName;
        JsonUtil.writeJson(response, 200,
                "{\"success\":true,\"url\":\"" + JsonUtil.escape(publicUrl) + "\"}");
    }
}
