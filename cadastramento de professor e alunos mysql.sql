CREATE TABLE professores(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(55)
);
CREATE TABLE alunos(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(55),
    id_professor INT,
    FOREIGN KEY (id_professor) REFERENCES professores(id)
);
INSERT INTO professores (nome) VALUES 
('Ricardo Oliveira'),
('Fernanda Souza'),
('Marcos Paulo');
SELECT 
    alunos.nome AS aluno,
    professores.nome AS professor
FROM alunos 
INNER JOIN professores 
ON alunos.id_professor = professores.id;