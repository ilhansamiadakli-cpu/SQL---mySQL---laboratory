USE sql_laboratuvari;

CREATE TABLE IF NOT EXISTS kullanicilar(
    kullanici_no INT AUTO_INCREMENT PRIMARY KEY,
    ad Varchar(40) NOT NULL,
    soyad Varchar(55) NOT NULL,
    parola INT NOT NULL,
    ePosta VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS roller(
    rol_no INT AUTO_INCREMENT PRIMARY KEY,
    rol_adı Varchar(255)
);

CREATE TABLE kullanici_rolleri(
    rol_no INT,
    kullanici_no INT,
    PRIMARY KEY(rol_no,kullanici_no),
    FOREIGN KEY(kullanici_no)
        REFERENCES kullanicilar(kullanici_no),
    FOREIGN KEY(rol_no)
        REFERENCES roller(rol_no)
);