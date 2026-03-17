CREATE TABLE bime_maker_space_reservation (
    id INT NOT NULL AUTO_INCREMENT,
    rid VARCHAR(255) NOT NULL, -- 一組random string序列號
    booker_uid VARCHAR(255) NOT NULL,
    booker_real_name VARCHAR(255) NOT NULL,
    booker_student_id VARCHAR(255) NOT NULL,
    book_machine_alias_name VARCHAR(255),
    start_time BIGINT NOT NULL, -- UNIX Time stamp
    end_time BIGINT NOT NULL, -- UNIX Time stamp
    book_time BIGINT, -- UNIX Time stamp
    status INT DEFAULT 1,
    administrator VARCHAR(255), -- 預約時段的管理人員
    PRIMARY KEY (id)
);

CREATE TABLE bime_maker_space_machines (
    id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    alias_name VARCHAR(255) NOT NULL,
    admin_stu_id VARCHAR(255) NOT NULL,
    machine_description VARCHAR(255),
    status INT DEFAULT 1,
    PRIMARY KEY (id)
);

CREATE TABLE bime_maker_space_machines_users (
    id INT NOT NULL AUTO_INCREMENT,
    stu_id VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
);