-- V1__create_initial_tables.sql

-- 1. Users
CREATE TABLE users (
    id UUID PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE
);

-- 2. Boards
CREATE TABLE boards (
    id UUID PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    description VARCHAR(500),
    user_id UUID NOT NULL,
    CONSTRAINT fk_boards_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
);

-- 3. Insights
CREATE TABLE insights (
    id UUID PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description VARCHAR(255) NOT NULL,
    urgency VARCHAR(255) NOT NULL CHECK (urgency IN ('SIMPLE', 'URGENT')),
    status VARCHAR(255) NOT NULL DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'COMPLETED', 'CANCELLED')),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE,
    user_id UUID NOT NULL,
    CONSTRAINT fk_insights_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
);

-- 4. Memories
CREATE TABLE memories (
    id UUID PRIMARY KEY,
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL,
    type VARCHAR(255) NOT NULL CHECK (type IN ('BOARD', 'GLOBAL')),
    user_id UUID NOT NULL,
    board_id UUID,
    CONSTRAINT fk_memories_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
    CONSTRAINT fk_memories_board FOREIGN KEY (board_id) REFERENCES boards (id) ON DELETE CASCADE
    CONSTRAINT chk_memories_board_scope CHECK (
    (type = 'BOARD' AND board_id IS NOT NULL)
    OR
    (type = 'GLOBAL' AND board_id IS NULL)
    )
);

-- 5. Messages
CREATE TABLE messages (
    id UUID PRIMARY KEY,
    content TEXT NOT NULL,
    sender VARCHAR(255) NOT NULL CHECK (sender IN ('USER', 'LLM')),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL,
    board_id UUID NOT NULL,
    CONSTRAINT fk_messages_board FOREIGN KEY (board_id) REFERENCES boards (id) ON DELETE CASCADE
);

-- 6. Tasks
CREATE TABLE tasks (
    id UUID PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description VARCHAR(255) NOT NULL,
    status VARCHAR(255) NOT NULL DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'COMPLETED', 'CANCELLED')),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL,
    due_at TIMESTAMP WITH TIME ZONE NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE,
    user_id UUID NOT NULL,
    CONSTRAINT fk_tasks_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
);

-- Índices para acelerar buscas por chave estrangeira
CREATE INDEX idx_boards_user_id ON boards (user_id);
CREATE INDEX idx_insights_user_id ON insights (user_id);
CREATE INDEX idx_memories_user_id ON memories (user_id);
CREATE INDEX idx_memories_board_id ON memories (board_id);
CREATE INDEX idx_messages_board_id ON messages (board_id);
CREATE INDEX idx_tasks_user_id ON tasks (user_id);