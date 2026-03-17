-- 儲存所有的申請作業
CREATE TABLE all_applications (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY, -- id
    name VARCHAR(255) NOT NULL, -- 申請作業名稱
    description TEXT, -- 申請作業說明
    add_date DATETIME DEFAULT CURRENT_TIMESTAMP, -- 新增時間
    expires DATETIME -- 截止日期
);

-- 儲存所有申請作業的關聯檔案
CREATE TABLE application_file_link (
    application_id INT NOT NULL, -- 申請作業 ID
    document_id INT NOT NULL, -- 文件 ID

    CONSTRAINT fk_application
        FOREIGN KEY (application_id) REFERENCES all_applications(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_document
        FOREIGN KEY (document_id) REFERENCES open_files(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 儲存所有使用者提交的申請
CREATE TABLE user_applications (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY, -- id
    application_id INT NOT NULL, -- 申請作業 ID
    real_name VARCHAR(255) NOT NULL, -- 申請人姓名
    stu_id VARCHAR(255) NOT NULL -- 申請人學號
);

-- 儲存所有使用者提交之申請與簽名文件的關聯
CREATE TABLE user_applications_file_link (
    application_id INT NOT NULL, -- 申請作業 ID
    document_id INT NOT NULL, -- 文件 ID

    CONSTRAINT fk_user_application
        FOREIGN KEY (application_id) REFERENCES user_applications(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_signed_document
        FOREIGN KEY (document_id) REFERENCES signed_files(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);