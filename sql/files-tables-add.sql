CREATE TABLE open_files (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY, -- id
    name VARCHAR(255) NOT NULL, -- 文件名稱
    description text, -- 詳細說明
    path VARCHAR(255) NOT NULL, -- 文件實際路徑
    create_date DATETIME DEFAULT CURRENT_TIMESTAMP -- 文件上傳時間
);

CREATE TABLE signed_files (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY, -- ID
    name VARCHAR(255) NOT NULL, -- 文件名稱
    path VARCHAR(255) NOT NULL, -- 文件實際路徑
    real_name VARCHAR(255) NOT NULL, -- 簽名者姓名
    stu_id VARCHAR(255) NOT NULL -- 簽名者學號
);