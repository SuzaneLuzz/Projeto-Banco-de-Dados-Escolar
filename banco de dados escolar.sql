CREATE TABLE Alunos (
    id_aluno INTEGER PRIMARY KEY,
    nome_aluno VARCHAR(100),
    data_nascimento DATE,
    genero VARCHAR(20),
    endereco VARCHAR(200),
    telefone VARCHAR(20),
    email VARCHAR(100)
);


CREATE TABLE Professores (
    id_professor INTEGER PRIMARY KEY,
    nome_professor VARCHAR(100),
    data_nascimento DATE,
    genero VARCHAR(20),
    telefone VARCHAR(20),
    email VARCHAR(100)
);
 
CREATE TABLE Disciplinas (
    id_disciplina INTEGER PRIMARY KEY,
    nome_disciplina VARCHAR(100),
    descricao VARCHAR(255),
    carga_horaria INTEGER,
    id_professor INTEGER,
    FOREIGN KEY (id_professor)
        REFERENCES Professores(id_professor)
);


CREATE TABLE Turmas (
    id_turma INTEGER PRIMARY KEY,
    nome_turma VARCHAR(100),
    ano_letivo INTEGER,
    id_professor_orientador INTEGER,
    FOREIGN KEY (id_professor_orientador)
        REFERENCES Professores(id_professor)
);


CREATE TABLE Turma_Disciplinas (
    id_turma INTEGER,
    id_disciplina INTEGER,
    PRIMARY KEY (id_turma, id_disciplina),
    FOREIGN KEY (id_turma)
        REFERENCES Turmas(id_turma),
    FOREIGN KEY (id_disciplina)
        REFERENCES Disciplinas(id_disciplina)
);

 
CREATE TABLE Turma_Alunos (
    id_turma INTEGER,
    id_aluno INTEGER,
    PRIMARY KEY (id_turma, id_aluno),
    FOREIGN KEY (id_turma)
        REFERENCES Turmas(id_turma),
    FOREIGN KEY (id_aluno)
        REFERENCES Alunos(id_aluno)
);


CREATE TABLE Notas (
    id_nota INTEGER PRIMARY KEY,
    id_aluno INTEGER,
    id_disciplina INTEGER,
    valor_nota REAL,
    data_avaliacao DATE,
    FOREIGN KEY (id_aluno)
        REFERENCES Alunos(id_aluno),
    FOREIGN KEY (id_disciplina)
        REFERENCES Disciplinas(id_disciplina)
);

INSERT INTO Alunos
(id_aluno, nome_aluno, data_nascimento, genero, endereco, telefone, email)
VALUES
(1, 'Ana Clara Silva', '2005-03-12', 'Feminino', 'Rua das Flores, 120', '11987654321', 'ana@email.com'),
(2, 'Bruno Oliveira', '2004-07-25', 'Masculino', 'Av. Brasil, 450', '11987654322', 'bruno@email.com'),
(3, 'Camila Santos', '2005-11-08', 'Feminino', 'Rua Central, 85', '11987654323', 'camila@email.com'),
(4, 'Daniel Costa', '2003-01-19', 'Masculino', 'Rua das Acácias, 90', '11987654324', 'daniel@email.com'),
(5, 'Eduarda Martins', '2004-09-30', 'Feminino', 'Av. Paulista, 300', '11987654325', 'eduarda@email.com'),
(6, 'Felipe Almeida', '2005-05-14', 'Masculino', 'Rua Azul, 210', '11987654326', 'felipe@email.com'),
(7, 'Gabriela Rocha', '2004-12-02', 'Feminino', 'Rua Verde, 75', '11987654327', 'gabriela@email.com'),
(8, 'Henrique Lima', '2003-06-17', 'Masculino', 'Rua do Sol, 500', '11987654328', 'henrique@email.com'),
(9, 'Isabela Ferreira', '2005-08-21', 'Feminino', 'Rua Nova, 160', '11987654329', 'isabela@email.com'),
(10, 'João Pedro Souza', '2004-02-10', 'Masculino', 'Av. Independência, 700', '11987654330', 'joao@email.com');

INSERT INTO Professores
(id_professor, nome_professor, data_nascimento, genero, telefone, email)
VALUES
(1, 'Roberto Mendes', '1980-04-15', 'Masculino', '11990000001', 'roberto@escola.com'),
(2, 'Patrícia Gomes', '1985-08-22', 'Feminino', '11990000002', 'patricia@escola.com'),
(3, 'Marcos Ribeiro', '1978-11-09', 'Masculino', '11990000003', 'marcos@escola.com'),
(4, 'Juliana Castro', '1988-02-17', 'Feminino', '11990000004', 'juliana@escola.com'),
(5, 'Ricardo Alves', '1982-06-30', 'Masculino', '11990000005', 'ricardo@escola.com');

INSERT INTO Disciplinas
(id_disciplina, nome_disciplina, descricao, carga_horaria, id_professor)
VALUES
(1, 'Matemática', 'Estudo dos números e operações matemáticas', 60, 1),
(2, 'Português', 'Estudo da língua portuguesa e interpretação', 40, 2),
(3, 'História', 'Estudo dos acontecimentos históricos', 40, 3),
(4, 'Geografia', 'Estudo do espaço geográfico', 50, 4),
(5, 'Programação', 'Introdução à lógica e programação', 80, 5),
(6, 'Ciências', 'Estudo dos fenômenos naturais', 60, 3),
(7, 'Inglês', 'Estudo da língua inglesa', 30, 2);

INSERT INTO Turmas
(id_turma, nome_turma, ano_letivo, id_professor_orientador)
VALUES
(1, '1º Ano A', 2026, 1),
(2, '1º Ano B', 2026, 2),
(3, '2º Ano A', 2026, 3),
(4, '2º Ano B', 2026, 4);

INSERT INTO Turma_Disciplinas
(id_turma, id_disciplina)
VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 5),
(2, 1),
(2, 2),
(2, 4),
(2, 5),
(3, 1),
(3, 3),
(3, 5),
(3, 6),
(4, 2),
(4, 4),
(4, 6),
(4, 7);

INSERT INTO Turma_Alunos
(id_turma, id_aluno)
VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 4),
(2, 5),
(2, 6),
(3, 7),
(3, 8),
(4, 9),
(4, 10);

INSERT INTO Notas
(id_nota, id_aluno, id_disciplina, valor_nota, data_avaliacao)
VALUES
(1, 1, 1, 8.5, '2026-03-10'),
(2, 1, 2, 7.0, '2026-03-12'),
(3, 2, 1, 5.5, '2026-03-10'),
(4, 2, 5, 9.0, '2026-03-15'),
(5, 3, 3, 6.5, '2026-03-11'),
(6, 3, 5, 7.5, '2026-03-15'),
(7, 4, 1, 9.5, '2026-03-10'),
(8, 4, 4, 8.0, '2026-03-13'),
(9, 5, 2, 6.0, '2026-03-12'),
(10, 5, 5, 8.5, '2026-03-15'),
(11, 6, 3, 7.0, '2026-03-11'),
(12, 6, 4, 5.0, '2026-03-13'),
(13, 7, 1, 6.8, '2026-03-10'),
(14, 7, 6, 9.0, '2026-03-16'),
(15, 8, 5, 7.8, '2026-03-15'),
(16, 8, 6, 8.2, '2026-03-16'),
(17, 9, 2, 9.5, '2026-03-12'),
(18, 9, 7, 7.2, '2026-03-17'),
(19, 10, 4, 6.5, '2026-03-13'),
(20, 10, 5, 9.8, '2026-03-15');

SELECT * FROM Alunos;

SELECT * FROM Professores;

SELECT * FROM Disciplinas;

SELECT * FROM Turmas;

SELECT * FROM Turma_Disciplinas;

SELECT * FROM Turma_Alunos;

SELECT * FROM Notas;