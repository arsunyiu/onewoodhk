-- ============================================================
-- 還原備份：訂單 O20260903-8318（流標刪除前的完整快照）
-- 刪除日期：2026-12-02
-- 用途：若誤刪需復原，依序執行以下 INSERT 即可還原原狀
-- ============================================================

-- 1) 訂單 orders (id=2)
INSERT INTO orders (id, order_no, quote_id, customer_id, owner_id, total_amount, status, order_date, notes, created_at)
VALUES (2, 'O20260903-8318', 12, 9, 4, 86220, 'cancelled', '2026-09-03', NULL, '2026-09-03 13:23:53');

-- 2) 工程專案 projects (id=2)
INSERT INTO projects (id, order_id, status, progress_percent, start_date, expected_end_date, actual_end_date, site_address, supervisor_id, notes, created_at, updated_at)
VALUES (2, 2, 'cancelled', 0, NULL, NULL, NULL, 'Block 10, The Visionary, Tung Chung, Lantau Island, N.T,', 4, NULL, '2026-09-03 13:23:53', '2026-10-27 16:52:58');

-- 3) 報價單 Q-260822001 (id=12) 原狀態為 draft，本次改為 lost
UPDATE quotes SET status='draft' WHERE id=12;
