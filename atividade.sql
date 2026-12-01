CREATE TABLE alunos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE
);
CREATE TABLE cursos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    carga_horaria INTEGER NOT NULL
);
CREATE TABLE matriculas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    aluno_id INTEGER NOT NULL,
    curso_id INTEGER NOT NULL,
    data_matricula DATE NOT NULL,

    FOREIGN KEY (aluno_id) REFERENCES alunos(id),
    FOREIGN KEY (curso_id) REFERENCES cursos(id)
);
INSERT INTO alunos (nome, email) VALUES
('Ana Silva', 'ana@email.com'),
('Bruno Santos', 'bruno@email.com'),
('Carlos Oliveira', 'carlos@email.com'),
('Mariana Souza', 'mariana@email.com'),
('Pedro Lima', 'pedro@email.com');

INSERT INTO cursos (nome, carga_horaria) VALUES
('Informática', 120),
('Programação', 160),
('Banco de Dados', 140);

INSERT INTO matriculas (aluno_id, curso_id, data_matricula) VALUES
(1, 1, '2026-12-01'),
(2, 2, '2026-12-01'),
(3, 3, '2026-12-01'),
(4, 1, '2026-12-01'),
(5, 2, '2026-12-01'),
(1, 3, '2026-12-01');