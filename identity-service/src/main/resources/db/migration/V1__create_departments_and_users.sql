CREATE TABLE departments (
                             id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                             name VARCHAR(100) NOT NULL UNIQUE,
                             created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
                       id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                       first_name VARCHAR(50) NOT NULL,
                       last_name VARCHAR(50) NOT NULL,
                       email VARCHAR(255) NOT NULL,
                       password_hash VARCHAR(255) NOT NULL,
                       role VARCHAR(30) NOT NULL,
                       active BOOLEAN NOT NULL DEFAULT TRUE,
                       department_id BIGINT NOT NULL,
                       created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
                       updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

                       CONSTRAINT fk_users_department
                           FOREIGN KEY (department_id)
                               REFERENCES departments(id),

                       CONSTRAINT chk_users_role
                           CHECK (role IN (
                                           'EMPLOYEE',
                                           'MANAGER',
                                           'IT_OFFICER',
                                           'ADMIN'
                               ))
);

CREATE UNIQUE INDEX uq_users_email
    ON users (LOWER(email));

CREATE INDEX idx_users_department
    ON users (department_id);

GRANT USAGE ON SCHEMA public TO identity_app;

GRANT SELECT, INSERT, UPDATE
      ON departments, users TO identity_app;

GRANT USAGE, SELECT
             ON ALL SEQUENCES IN SCHEMA public TO identity_app;