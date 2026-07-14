package com.Smarttutor.util;

import javax.servlet.ServletContext;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardOpenOption;
import java.util.ArrayList;
import java.util.List;

public final class StorageUtil {
    public static final String DATA_DIR_PROPERTY = "smarttutor.data.dir";

    private StorageUtil() {
    }

    public static void configure(ServletContext servletContext) {
        if (servletContext == null) {
            return;
        }

        String realPath = servletContext.getRealPath("/WEB-INF");
        if (realPath != null && !realPath.isBlank()) {
            System.setProperty(DATA_DIR_PROPERTY, realPath);
        }
    }

    public static Path resolveDataFile(String fileName) throws IOException {
        Path dataDir = resolveDataDirectory();
        Files.createDirectories(dataDir);

        Path filePath = dataDir.resolve(fileName);
        if (Files.notExists(filePath)) {
            Files.createFile(filePath);
        }
        return filePath;
    }

    public static List<String> readLines(String fileName) throws IOException {
        Path filePath = resolveDataFile(fileName);
        if (Files.size(filePath) == 0) {
            return new ArrayList<>();
        }
        return Files.readAllLines(filePath, StandardCharsets.UTF_8);
    }

    public static void writeLines(String fileName, List<String> lines) throws IOException {
        Path filePath = resolveDataFile(fileName);
        Files.write(
                filePath,
                lines,
                StandardCharsets.UTF_8,
                StandardOpenOption.TRUNCATE_EXISTING,
                StandardOpenOption.CREATE
        );
    }

    public static void appendLine(String fileName, String line) throws IOException {
        Path filePath = resolveDataFile(fileName);
        Files.write(
                filePath,
                List.of(line),
                StandardCharsets.UTF_8,
                StandardOpenOption.APPEND,
                StandardOpenOption.CREATE
        );
    }

    private static Path resolveDataDirectory() {
        String configuredDir = System.getProperty(DATA_DIR_PROPERTY);
        if (configuredDir != null && !configuredDir.isBlank()) {
            return Paths.get(configuredDir);
        }

        Path projectWebInf = Paths.get("src", "main", "webapp", "WEB-INF");
        if (Files.exists(projectWebInf) || Files.exists(projectWebInf.getParent())) {
            return projectWebInf;
        }

        return Paths.get(System.getProperty("java.io.tmpdir"), "smarttutor-data");
    }
}
