-- =============================================================
-- 1. TẠO SCHEMA VÀ DỌN DẸP (NẾU CẦN)
-- =============================================================
CREATE SCHEMA IF NOT EXISTS warehouse;
SET search_path TO warehouse;

-- =============================================================
-- 2. TẠO CÁC BẢNG DIMENSION (BẢNG CHIỀU)
-- =============================================================

-- Thông tin sinh viên
CREATE TABLE dim_student (
    student_id VARCHAR(50) PRIMARY KEY,
    age INT,
    gender VARCHAR(20),
    year_level VARCHAR(50),
    major_group TEXT
);

-- Thói quen học tập
CREATE TABLE dim_study_habits (
    student_id VARCHAR(50) PRIMARY KEY,
    study_hours FLOAT,
    sleep_hours FLOAT,
    social_media_hours FLOAT,
    tutor_hours FLOAT,
    class_participation FLOAT,
    study_balance_index FLOAT,
    high_social_media_flag INT
);

-- Hồ sơ sử dụng AI
CREATE TABLE dim_ai_profile (
    student_id VARCHAR(50) PRIMARY KEY,
    uses_ai INT,
    ai_usage_level VARCHAR(50),
    dependency_level VARCHAR(50),
    ai_risk_level VARCHAR(50),
    ai_usage_outlier_flag INT,
    prompt_outlier_flag INT
);

-- Hồ sơ kết quả học tập
CREATE TABLE dim_performance_profile (
    student_id VARCHAR(50) PRIMARY KEY,
    performance_group VARCHAR(50),
    improvement_group VARCHAR(50),
    ai_effectiveness_index FLOAT
);

-- Danh mục công cụ AI
CREATE TABLE dim_ai_tools (
    tool_id INT PRIMARY KEY,
    tool_name VARCHAR(100)
);

-- Danh mục mục đích sử dụng
CREATE TABLE dim_ai_purpose (
    purpose_id INT PRIMARY KEY,
    purpose_name VARCHAR(100)
);

-- Nguồn dữ liệu
CREATE TABLE dim_data_source (
    data_source_id INT PRIMARY KEY,
    data_source VARCHAR(100)
);

-- =============================================================
-- 3. TẠO CÁC BẢNG FACT (BẢNG SỰ KIỆN)
-- =============================================================

-- Fact 1: Mức độ tương tác với AI
CREATE TABLE fact_ai_engagement (
    engagement_id SERIAL PRIMARY KEY,
    student_id VARCHAR(50),
    ai_usage_hours FLOAT,
    prompts_per_week INT,
    dependency_score FLOAT,
    ai_generated_content_pct FLOAT,
    data_source_id INT
);

-- Fact 2: Kết quả học tập
CREATE TABLE fact_academic_performance (
    performance_id SERIAL PRIMARY KEY,
    student_id VARCHAR(50),
    gpa FLOAT,
    assignment_avg FLOAT,
    concept_understanding FLOAT,
    improvement_rate FLOAT,
    data_source_id INT
);

-- =============================================================
-- 4. TẠO CÁC BẢNG BRIDGE (CẦU NỐI NHIỀU-NHIỀU)
-- =============================================================

CREATE TABLE bridge_ai_tools (
    student_id VARCHAR(50),
    tool_id INT
);

CREATE TABLE bridge_ai_purpose (
    student_id VARCHAR(50),
    purpose_id INT
);

-- =============================================================
-- 5. THIẾT LẬP RÀNG BUỘC KHÓA NGOẠI (FOREIGN KEYS)
-- =============================================================

-- Liên kết Fact Engagement
ALTER TABLE fact_ai_engagement ADD CONSTRAINT fk_eng_student FOREIGN KEY (student_id) REFERENCES dim_student(student_id);
ALTER TABLE fact_ai_engagement ADD CONSTRAINT fk_eng_source FOREIGN KEY (data_source_id) REFERENCES dim_data_source(data_source_id);

-- Liên kết Fact Performance
ALTER TABLE fact_academic_performance ADD CONSTRAINT fk_perf_student FOREIGN KEY (student_id) REFERENCES dim_student(student_id);
ALTER TABLE fact_academic_performance ADD CONSTRAINT fk_perf_source FOREIGN KEY (data_source_id) REFERENCES dim_data_source(data_source_id);

-- Liên kết Bridges
ALTER TABLE bridge_ai_tools ADD CONSTRAINT fk_br_tool_student FOREIGN KEY (student_id) REFERENCES dim_student(student_id);
ALTER TABLE bridge_ai_tools ADD CONSTRAINT fk_br_tool_id FOREIGN KEY (tool_id) REFERENCES dim_ai_tools(tool_id);

ALTER TABLE bridge_ai_purpose ADD CONSTRAINT fk_br_purp_student FOREIGN KEY (student_id) REFERENCES dim_student(student_id);
ALTER TABLE bridge_ai_purpose ADD CONSTRAINT fk_br_purp_id FOREIGN KEY (purpose_id) REFERENCES dim_ai_purpose(purpose_id);

-- =============================================================
-- 6. LỆNH NẠP DỮ LIỆU (VÍ DỤ)
-- Lưu ý: Thay 'C:\duong\dan\file.csv' bằng đường dẫn thực tế của bạn
-- =============================================================

/*
COPY dim_student FROM 'C:\warehouse_export\dim_student.csv' WITH (FORMAT csv, HEADER true, ENCODING 'utf-8');
COPY dim_ai_tools FROM 'C:\warehouse_export\dim_ai_tools.csv' WITH (FORMAT csv, HEADER true, ENCODING 'utf-8');
COPY dim_ai_purpose FROM 'C:\warehouse_export\dim_ai_purpose.csv' WITH (FORMAT csv, HEADER true, ENCODING 'utf-8');
COPY dim_data_source FROM 'C:\warehouse_export\dim_data_source.csv' WITH (FORMAT csv, HEADER true, ENCODING 'utf-8');
COPY fact_ai_engagement FROM 'C:\warehouse_export\fact_ai_engagement.csv' WITH (FORMAT csv, HEADER true, ENCODING 'utf-8');
COPY fact_academic_performance FROM 'C:\warehouse_export\fact_academic_performance.csv' WITH (FORMAT csv, HEADER true, ENCODING 'utf-8');
COPY bridge_ai_tools FROM 'C:\warehouse_export\bridge_ai_tools.csv' WITH (FORMAT csv, HEADER true, ENCODING 'utf-8');
COPY bridge_ai_purpose FROM 'C:\warehouse_export\bridge_ai_purpose.csv' WITH (FORMAT csv, HEADER true, ENCODING 'utf-8');
*/