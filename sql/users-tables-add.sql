CREATE TABLE bime_linebot_users (
    id INT NOT NULL AUTO_INCREMENT,
    uid VARCHAR(1023) NOT NULL, -- line uid
    real_name VARCHAR(1023), -- 真實姓名
    username VARCHAR(1023) NOT NULL, -- Line 使用者名稱
    profile_img VARCHAR(1023), -- 個人檔案大頭貼連結
    stu_id VARCHAR(255), -- 學號
    passHash VARCHAR(255), -- 學號+密碼的哈希值
    add_date DATE, -- 加入日期
    status_code INT NOT NULL, -- 狀態碼
    notify_id VARCHAR(1023), -- line notify ID (已棄用)
    notify_access_token VARCHAR(1023), -- line notify access token (已棄用)
    sa_fee INT DEFAULT 0, -- 系學會費繳費狀態
    access_maker_space_reservation INT DEFAULT 0, 
    email VARCHAR(255),
    tel VARCHAR(255),
    discord VARCHAR(255), -- Discord ID
    address TEXT,
    note TEXT,
    PRIMARY KEY (id)
);

CREATE TABLE bime_linebot_notifications (
    id INT NOT NULL AUTO_INCREMENT,
    rds VARCHAR(255),
    title VARCHAR(1023) NOT NULL,
    detail_route VARCHAR(1023),
    detail_line VARCHAR(10000) DEFAULT 'No other description',
    add_date VARCHAR(255),
    add_by VARCHAR(255) NOT NULL,
    target_user VARCHAR(1023),
    PRIMARY KEY (id)
);

CREATE TABLE bime_line_api_admins (
    id INT NOT NULL AUTO_INCREMENT,
    username VARCHAR(1023) NOT NULL,
    passhash VARCHAR(1023) NOT NULL,
    last_login DATE,
    PRIMARY KEY (id)
);

CREATE TABLE bime_line_api_chat_suggestion (
    id INT NOT NULL AUTO_INCREMENT,
    chat_trigger VARCHAR(1023),
    chat_response VARCHAR(1023),
    suggest_time VARCHAR(255),
    status INT DEFAULT 1,
    uid VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
);