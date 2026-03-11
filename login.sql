CREATE DATABASE sistema;
USE sistema;

CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50),
    senha VARCHAR(50)
);

INSERT INTO usuarios (username, senha) VALUES
('admin', '1234'),
('dejanir', 'senha123');

DELIMITER $$

CREATE PROCEDURE login_usuario(IN u VARCHAR(50), IN s VARCHAR(50))
BEGIN
    DECLARE total INT;

    SELECT COUNT(*) INTO total
    FROM usuarios
    WHERE username = u AND senha = s;

    IF total > 0 THEN
        SELECT 'Login realizado com sucesso' AS mensagem;
    ELSE
        SELECT 'Usuário ou senha incorretos' AS mensagem;
    END IF;
END$$

DELIMITER ;

CALL login_usuario('admin', '1234');
