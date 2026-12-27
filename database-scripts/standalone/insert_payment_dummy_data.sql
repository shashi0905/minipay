-- insert_payment_dummy_data.sql
-- Inserts sample data for testing the Payment Service
-- Run this after creating the schema

-- Note: User IDs are UUIDs that reference users in the auth.users table
-- These should match the UUIDs generated for users in auth-service

-- Insert sample payments with UUID user IDs
INSERT INTO payment.payments (amount, order_id, user_id, currency, provider_transaction_id, idempotency_key, status, created_at, updated_at) VALUES
    (100.50, 'ORD-2024-001', '550e8400-e29b-41d4-a716-446655440001', 'USD', 'ch_1234567890', 'idemp-key-001', 'PENDING', CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP - INTERVAL '1 day'),
    (250.00, 'ORD-2024-002', '550e8400-e29b-41d4-a716-446655440001', 'USD', 'ch_9876543210', 'idemp-key-002', 'COMPLETED', CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP - INTERVAL '2 days'),
    (75.25, 'ORD-2024-003', '550e8400-e29b-41d4-a716-446655440002', 'USD', NULL, 'idemp-key-003', 'FAILED', CURRENT_TIMESTAMP - INTERVAL '3 days', CURRENT_TIMESTAMP - INTERVAL '3 days'),
    (500.00, 'ORD-2024-004', '550e8400-e29b-41d4-a716-446655440003', 'EUR', 'ch_5678901234', 'idemp-key-004', 'PROCESSING', CURRENT_TIMESTAMP - INTERVAL '5 hours', CURRENT_TIMESTAMP - INTERVAL '5 hours'),
    (150.75, 'ORD-2024-005', '550e8400-e29b-41d4-a716-446655440001', 'USD', 'ch_3456789012', 'idemp-key-005', 'COMPLETED', CURRENT_TIMESTAMP - INTERVAL '1 hour', CURRENT_TIMESTAMP - INTERVAL '1 hour'),
    (200.00, 'ORD-2024-006', '550e8400-e29b-41d4-a716-446655440004', 'USD', 'ch_2345678901', 'idemp-key-006', 'REFUNDED', CURRENT_TIMESTAMP - INTERVAL '2 hours', CURRENT_TIMESTAMP - INTERVAL '2 hours')
ON CONFLICT (idempotency_key) DO NOTHING;
