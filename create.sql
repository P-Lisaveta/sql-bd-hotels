CREATE TABLE categories (
    id         BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    type       VARCHAR CHECK ( type IN ('standard', 'luxury', 'studio')),
    created_at TIMESTAMP NOT NULL,
    updated_at TIMESTAMP,
    deleted_at TIMESTAMP
);

CREATE TABLE rooms (
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY ,
    number VARCHAR(10) NOT NULL UNIQUE,
    category_id BIGINT REFERENCES categories(id),
    current_rental_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL,
    updated_at TIMESTAMP,
    deleted_at TIMESTAMP
);

CREATE TABLE guests (
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY ,
    name VARCHAR,
    phone VARCHAR,
    created_at TIMESTAMP NOT NULL,
    updated_at TIMESTAMP
);

CREATE TABLE rentals (
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    room_id BIGINT NOT NULL REFERENCES rooms(id),
    guest_id BIGINT NOT NULL REFERENCES guests(id),
    status VARCHAR DEFAULT 'active' CHECK ( status IN ('active', 'completed', 'cancelled')),
    start_date TIMESTAMP NOT NULL,
    end_date TIMESTAMP,
    price DECIMAL(10, 2),
    total_price DECIMAL(12,2),
    created_at TIMESTAMP NOT NULL ,
    updated_at TIMESTAMP,
    deleted_at TIMESTAMP
);

CREATE UNIQUE INDEX idx_unique_active_guest_id ON rentals (guest_id) WHERE deleted_at IS NULL ;

