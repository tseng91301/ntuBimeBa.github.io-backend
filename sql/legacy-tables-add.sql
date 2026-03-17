-- 文件表
CREATE TABLE legacy_documents (
    id INT AUTO_INCREMENT PRIMARY KEY, -- 系產編號
    name VARCHAR(255) NOT NULL, -- 系產名稱
    year INT NOT NULL, -- 屆數或學年，例如 2025、112
    grade INT NOT NULL, -- 年級
    semester TINYINT NOT NULL, -- 學期 (1=上, 2=下, 3=暑修等)
    teacher VARCHAR(100), -- 授課教師
    subject VARCHAR(100) NOT NULL, -- 科目
    course_code VARCHAR(50), -- 課程代碼
    type ENUM('homework', 'exam', 'solution', 'handout', 'notes') NOT NULL, -- 類型
    description TEXT, -- 簡單描述
    file_path VARCHAR(255), -- 檔案實際路徑 (pointer)
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP, -- 系產上傳時間
    created_by_stu_id VARCHAR(255) NOT NULL, -- 上傳的使用者
    created_by_real_name VARCHAR(255) NOT NULL
);

-- 標籤表
CREATE TABLE legacy_tags (
    id INT AUTO_INCREMENT PRIMARY KEY, -- 標籤id
    name VARCHAR(50) NOT NULL UNIQUE -- 標籤名稱
);

-- 文件與標籤的關聯表
CREATE TABLE legacy_document_tags (
    document_id INT NOT NULL,
    tag_id INT NOT NULL,
    PRIMARY KEY (document_id, tag_id),
    FOREIGN KEY (document_id) REFERENCES legacy_documents(id) ON DELETE CASCADE,
    FOREIGN KEY (tag_id) REFERENCES legacy_tags(id) ON DELETE CASCADE
);