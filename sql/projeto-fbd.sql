DROP TABLE IF EXISTS public.atualizacao_status CASCADE;
DROP TABLE IF EXISTS public.relato CASCADE;
DROP TABLE IF EXISTS public.moderador CASCADE;
DROP TABLE IF EXISTS public.status CASCADE;
DROP TABLE IF EXISTS public.categoria CASCADE;
DROP TABLE IF EXISTS public.usuario CASCADE;

CREATE TABLE public.usuario (
    idu SERIAL,
    nome VARCHAR(100) NOT NULL,
    senha VARCHAR(50) NOT NULL,
    email VARCHAR(120) NOT NULL,
    data_cadastro DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT usuario_pkey PRIMARY KEY (idu),
    CONSTRAINT usuario_email_unique UNIQUE (email),
    CONSTRAINT usuario_senha_minima CHECK (length(senha) >= 6)
);

CREATE TABLE public.categoria (
    id_categoria SERIAL,
    nome VARCHAR(60) NOT NULL,
    CONSTRAINT categoria_pkey PRIMARY KEY (id_categoria),
    CONSTRAINT categoria_nome_unique UNIQUE (nome)
);

CREATE TABLE public.status (
    id_status SERIAL,
    nome VARCHAR(30) NOT NULL,
    CONSTRAINT status_pkey PRIMARY KEY (id_status),
    CONSTRAINT status_nome_unique UNIQUE (nome)
);

CREATE TABLE public.moderador (
    id_usuario INTEGER NOT NULL,
    CONSTRAINT moderador_pkey PRIMARY KEY (id_usuario),
    CONSTRAINT moderador_usuario_fkey FOREIGN KEY (id_usuario)
        REFERENCES public.usuario (idu) ON DELETE CASCADE
);

CREATE TABLE public.relato (
    id_relato SERIAL,
    descricao TEXT NOT NULL,
    data_hora_registro TIMESTAMP NOT NULL DEFAULT now(),
    endereco VARCHAR(150) NOT NULL,
    bairro VARCHAR(60) NOT NULL,
    municipio VARCHAR(60) NOT NULL,
    id_usuario INTEGER NOT NULL,
    id_categoria INTEGER NOT NULL,
    id_status_atual INTEGER NOT NULL DEFAULT 1,
    CONSTRAINT relato_pkey PRIMARY KEY (id_relato),
    CONSTRAINT relato_usuario_fkey FOREIGN KEY (id_usuario) REFERENCES public.usuario (idu),
    CONSTRAINT relato_categoria_fkey FOREIGN KEY (id_categoria) REFERENCES public.categoria (id_categoria),
    CONSTRAINT relato_status_fkey FOREIGN KEY (id_status_atual) REFERENCES public.status (id_status)
);

CREATE TABLE public.atualizacao_status (
    id_relato INTEGER NOT NULL,
    data_hora TIMESTAMP NOT NULL DEFAULT now(),
    id_status INTEGER NOT NULL,
    id_moderador INTEGER NOT NULL,
    CONSTRAINT atualizacao_pkey PRIMARY KEY (id_relato, data_hora),
    CONSTRAINT atualizacao_relato_fkey FOREIGN KEY (id_relato)
        REFERENCES public.relato (id_relato) ON DELETE CASCADE,
    CONSTRAINT atualizacao_status_fkey FOREIGN KEY (id_status) REFERENCES public.status (id_status),
    CONSTRAINT atualizacao_moderador_fkey FOREIGN KEY (id_moderador)
        REFERENCES public.moderador (id_usuario)
);

INSERT INTO public.status (nome) VALUES
('Aberto'), ('Em análise'), ('Em andamento'), ('Resolvido'), ('Rejeitado');

INSERT INTO public.categoria (nome) VALUES
('Buraco na via'), ('Sinalização'), ('Alagamento'), ('Transporte público');

INSERT INTO public.usuario (nome, senha, email) VALUES
('Joao Pedro',   '123@4567', 'joaopedro@example.com'),
('Lucas Silva',  'abc12300', 'lucassilva@example.com'),
('Maria Souza',  'mod12345', 'mariasouza@example.com'),
('Carlos Lima',  'mod67890', 'carloslima@example.com'),
('Ana Luiza',    'ana12345', 'anacosta@example.com');

INSERT INTO public.moderador (id_usuario) VALUES (3), (4);

INSERT INTO public.relato
(descricao, data_hora_registro, endereco, bairro, municipio, id_usuario, id_categoria, id_status_atual) VALUES
('Buraco profundo no meio da pista.',        '2026-09-03 08:15:00', 'Rua 15 de Novembro, 340', 'Centro',      'Quixadá', 1, 1, 4),
('Semáforo apagado no cruzamento principal.', '2026-09-10 17:40:00', 'Av. Plácido Castelo, 1200', 'Planalto',  'Quixadá', 2, 2, 2),
('Rua alagada após a chuva, carros não passam.', '2026-10-02 06:50:00', 'Rua Jose de Alencar, 85', 'Campo Novo', 'Quixadá', 5, 3, 1),
('Ônibus da linha 02 não passa há três dias.', '2026-10-15 07:30:00', 'Praça da Matriz, s/n', 'Centro',     'Banabuiú', 1, 4, 3),
('Placa de PARE derrubada.',                  '2026-11-01 12:00:00', 'Rua Principal, 22',      'Alto Bonito', 'Banabuiú', 2, 2, 5);

INSERT INTO public.atualizacao_status (id_relato, data_hora, id_status, id_moderador) VALUES
(1, '2026-09-04 09:30:00', 2, 3),
(1, '2026-09-08 14:00:00', 4, 3),
(2, '2026-09-11 10:00:00', 2, 4),
(4, '2026-10-16 09:00:00', 2, 3),
(4, '2026-10-20 11:30:00', 3, 4),
(5, '2026-11-02 08:45:00', 5, 4);