-- =========================
-- USERS
-- =========================
INSERT INTO users (id, email, password, name, created_at)
VALUES
    ('11111111-1111-1111-1111-111111111111', 'john@example.com', '{noop}password', 'John Doe', NOW()),
    ('22222222-2222-2222-2222-222222222222', 'sara@example.com', '{noop}password', 'Sara Smith', NOW()),
    ('33333333-3333-3333-3333-333333333333', 'ali@example.com', '{noop}password', 'Ali Hassan', NOW()),
    ('44444444-4444-4444-4444-444444444444', 'emma@example.com', '{noop}password', 'Emma Brown', NOW()),
    ('55555555-5555-5555-5555-555555555555', 'mohammad@example.com', '{noop}password', 'Mohammad Reza', NOW());

-- =========================
-- CATEGORIES
-- =========================
INSERT INTO categories (id, name)
VALUES
    ('aaaaaaaa-1111-1111-1111-111111111111', 'Technology'),
    ('aaaaaaaa-2222-2222-2222-222222222222', 'Lifestyle'),
    ('aaaaaaaa-3333-3333-3333-333333333333', 'Travel'),
    ('aaaaaaaa-4444-4444-4444-444444444444', 'Business'),
    ('aaaaaaaa-5555-5555-5555-555555555555', 'Health');

-- =========================
-- TAGS
-- =========================
INSERT INTO tags (id, name)
VALUES
    ('bbbbbbbb-1111-1111-1111-111111111111', 'Java'),
    ('bbbbbbbb-2222-2222-2222-222222222222', 'Spring'),
    ('bbbbbbbb-3333-3333-3333-333333333333', 'Docker'),
    ('bbbbbbbb-4444-4444-4444-444444444444', 'Microservices'),
    ('bbbbbbbb-5555-5555-5555-555555555555', 'Fitness'),
    ('bbbbbbbb-6666-6666-6666-666666666666', 'TravelTips'),
    ('bbbbbbbb-7777-7777-7777-777777777777', 'Startup'),
    ('bbbbbbbb-8888-8888-8888-888888888888', 'Productivity');

-- =========================
-- POSTS
-- =========================
INSERT INTO posts (
    id, title, content, status, reading_time,
    author_id, category_id, created_at, updated_at
)
VALUES
    ('550e8400-e29b-41d4-a716-446655440001',
     'Spring Boot Best Practices',
     'Deep dive into Spring Boot architecture...',
     'PUBLISHED', 6,
     '11111111-1111-1111-1111-111111111111',
     'aaaaaaaa-1111-1111-1111-111111111111',
     NOW(), NOW()),

    ('550e8400-e29b-41d4-a716-446655440002',
     'Docker for Beginners',
     'Learn Docker step by step...',
     'PUBLISHED', 5,
     '22222222-2222-2222-2222-222222222222',
     'aaaaaaaa-1111-1111-1111-111111111111',
     NOW(), NOW()),

    ('550e8400-e29b-41d4-a716-446655440003',
     'Healthy Morning Routine',
     'Simple habits for better life...',
     'PUBLISHED', 4,
     '44444444-4444-4444-4444-444444444444',
     'aaaaaaaa-2222-2222-2222-222222222222',
     NOW(), NOW()),

    ('550e8400-e29b-41d4-a716-446655440004',
     'Travel Guide to Japan',
     'Japan travel guide...',
     'PUBLISHED', 7,
     '33333333-3333-3333-3333-333333333333',
     'aaaaaaaa-3333-3333-3333-333333333333',
     NOW(), NOW()),

    ('550e8400-e29b-41d4-a716-446655440005',
     'Startup Growth Hacks',
     'Startup scaling strategies...',
     'PUBLISHED', 8,
     '55555555-5555-5555-5555-555555555555',
     'aaaaaaaa-4444-4444-4444-444444444444',
     NOW(), NOW()),

    ('550e8400-e29b-41d4-a716-446655440006',
     'Microservices Architecture',
     'Breaking monoliths into services...',
     'PUBLISHED', 10,
     '11111111-1111-1111-1111-111111111111',
     'aaaaaaaa-1111-1111-1111-111111111111',
     NOW(), NOW());

-- =========================
-- POST_TAGS (M:N)
-- =========================
INSERT INTO post_tags (post_id, tag_id)
VALUES
    ('550e8400-e29b-41d4-a716-446655440001', 'bbbbbbbb-1111-1111-1111-111111111111'),
    ('550e8400-e29b-41d4-a716-446655440001', 'bbbbbbbb-2222-2222-2222-222222222222'),

    ('550e8400-e29b-41d4-a716-446655440002', 'bbbbbbbb-3333-3333-3333-333333333333'),

    ('550e8400-e29b-41d4-a716-446655440004', 'bbbbbbbb-6666-6666-6666-666666666666'),

    ('550e8400-e29b-41d4-a716-446655440005', 'bbbbbbbb-7777-7777-7777-777777777777'),

    ('550e8400-e29b-41d4-a716-446655440006', 'bbbbbbbb-2222-2222-2222-222222222222'),
    ('550e8400-e29b-41d4-a716-446655440006', 'bbbbbbbb-4444-4444-4444-444444444444');