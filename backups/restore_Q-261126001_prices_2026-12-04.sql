-- ============================================================
-- 還原備份：Q-261126001 (quote_id=29) 改價前的原始單價/小計
-- 改價日期：2026-12-04  原加成5% -> 改為PDF投標價加成2%
-- 原總額 947,562.00 -> 新總額 920,488.80
-- 用途：若需還原原價，執行以下 UPDATE 即可
-- ============================================================
UPDATE quote_items SET unit_price=15750, line_total=15750 WHERE id=3499;
UPDATE quote_items SET unit_price=52500, line_total=52500 WHERE id=3500;
UPDATE quote_items SET unit_price=10500, line_total=10500 WHERE id=3501;
UPDATE quote_items SET unit_price=10500, line_total=10500 WHERE id=3502;
UPDATE quote_items SET unit_price=5250, line_total=5250 WHERE id=3503;
UPDATE quote_items SET unit_price=8400, line_total=8400 WHERE id=3504;
UPDATE quote_items SET unit_price=1575, line_total=3150 WHERE id=3505;
UPDATE quote_items SET unit_price=1050, line_total=96600 WHERE id=3506;
UPDATE quote_items SET unit_price=315, line_total=46935 WHERE id=3507;
UPDATE quote_items SET unit_price=367.5, line_total=37485 WHERE id=3508;
UPDATE quote_items SET unit_price=10342.5, line_total=10342.5 WHERE id=3509;
UPDATE quote_items SET unit_price=12600, line_total=12600 WHERE id=3510;
UPDATE quote_items SET unit_price=12600, line_total=12600 WHERE id=3511;
UPDATE quote_items SET unit_price=29400, line_total=29400 WHERE id=3512;
UPDATE quote_items SET unit_price=26250, line_total=131250 WHERE id=3513;
UPDATE quote_items SET unit_price=23100, line_total=23100 WHERE id=3514;
UPDATE quote_items SET unit_price=3675, line_total=3675 WHERE id=3515;
UPDATE quote_items SET unit_price=1260, line_total=1260 WHERE id=3516;
UPDATE quote_items SET unit_price=2310, line_total=10395 WHERE id=3517;
UPDATE quote_items SET unit_price=5250, line_total=5250 WHERE id=3518;
UPDATE quote_items SET unit_price=367.5, line_total=18742.5 WHERE id=3519;
UPDATE quote_items SET unit_price=315, line_total=16065 WHERE id=3520;
UPDATE quote_items SET unit_price=294, line_total=588 WHERE id=3521;
UPDATE quote_items SET unit_price=126, line_total=6300 WHERE id=3522;
UPDATE quote_items SET unit_price=315, line_total=53865 WHERE id=3523;
UPDATE quote_items SET unit_price=682.5, line_total=20475 WHERE id=3524;
UPDATE quote_items SET unit_price=294, line_total=588 WHERE id=3525;
UPDATE quote_items SET unit_price=315, line_total=6300 WHERE id=3526;
UPDATE quote_items SET unit_price=336, line_total=17136 WHERE id=3527;
UPDATE quote_items SET unit_price=10500, line_total=10500 WHERE id=3528;
UPDATE quote_items SET unit_price=8925, line_total=8925 WHERE id=3529;
UPDATE quote_items SET unit_price=6300, line_total=6300 WHERE id=3530;
UPDATE quote_items SET unit_price=5250, line_total=5250 WHERE id=3531;
UPDATE quote_items SET unit_price=367.5, line_total=1837.5 WHERE id=3532;
UPDATE quote_items SET unit_price=682.5, line_total=1365 WHERE id=3533;
UPDATE quote_items SET unit_price=577.5, line_total=1732.5 WHERE id=3534;
UPDATE quote_items SET unit_price=1575, line_total=3150 WHERE id=3535;
UPDATE quote_items SET unit_price=1260, line_total=3780 WHERE id=3536;
UPDATE quote_items SET unit_price=1890, line_total=3780 WHERE id=3537;
UPDATE quote_items SET unit_price=1575, line_total=1575 WHERE id=3538;
UPDATE quote_items SET unit_price=1575, line_total=1575 WHERE id=3539;
UPDATE quote_items SET unit_price=25200, line_total=25200 WHERE id=3540;
UPDATE quote_items SET unit_price=630, line_total=17010 WHERE id=3541;
UPDATE quote_items SET unit_price=472.5, line_total=472.5 WHERE id=3542;
UPDATE quote_items SET unit_price=367.5, line_total=2572.5 WHERE id=3543;
UPDATE quote_items SET unit_price=367.5, line_total=735 WHERE id=3544;
UPDATE quote_items SET unit_price=12600, line_total=12600 WHERE id=3545;
UPDATE quote_items SET unit_price=10500, line_total=10500 WHERE id=3546;
UPDATE quote_items SET unit_price=36750, line_total=73500 WHERE id=3547;
UPDATE quote_items SET unit_price=18900, line_total=37800 WHERE id=3548;
UPDATE quote_items SET unit_price=5250, line_total=5250 WHERE id=3549;
UPDATE quote_items SET unit_price=6825, line_total=6825 WHERE id=3550;
UPDATE quote_items SET unit_price=5250, line_total=5250 WHERE id=3551;
UPDATE quote_items SET unit_price=9450, line_total=9450 WHERE id=3552;
UPDATE quote_items SET unit_price=2625, line_total=2625 WHERE id=3553;
UPDATE quote_items SET unit_price=10500, line_total=10500 WHERE id=3554;
UPDATE quote_items SET unit_price=3675, line_total=3675 WHERE id=3555;
UPDATE quote_items SET unit_price=6825, line_total=6825 WHERE id=3556;
UPDATE quotes SET subtotal=947562, total_amount=947562 WHERE id=29;

-- ------------------------------------------------------------
-- 2026-12-04 後續變更（如需完整還原，連同以下一併處理）
-- 1) 付款條款原值：
-- UPDATE quotes SET terms='1. 訂金支付：簽訂報價單時需支付40%的訂金。
-- 2. 第二筆款項：施工期間支付30%的款項。
-- 3. 第三筆款項：施工後期支付20%的款項。
-- 4. 尾款支付：剩餘10%的款項應在施工完成後支付。' WHERE id=29;
--
-- 2) 新增的 1.7 / 1.10 兩個文字註記項目（如需移除）：
-- DELETE FROM quote_items WHERE quote_id=29 AND category IN ('1.7 FIRE SERVICES INSTALLATION','1.10 PROVISIONAL SUM');
-- UPDATE quote_items SET sort_order = sort_order - 1 WHERE quote_id=29 AND sort_order >= 52;
-- ------------------------------------------------------------
