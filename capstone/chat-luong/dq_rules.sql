-- Quy tắc chất lượng CaseCo · anhphongtrng
-- Chạy bằng python3 -m labkit --chay-luat.

-- DQ-R01 | Đầy đủ | chuyen_di.gia_cuoc_vnd
-- Đếm ô thiếu trên các ngày đã khép có tỷ lệ thiếu lớn hơn 0,5%.
WITH theo_ngay AS (
    SELECT COUNT(*) AS tong_dong,
           SUM(CASE WHEN NULLIF(TRIM(gia_cuoc_vnd, CHAR(9, 10, 11, 12, 13, 32)), '') IS NULL
                    THEN 1 ELSE 0 END) AS dong_thieu
    FROM chuyen_di
    WHERE trang_thai = 'hoan_thanh'
      AND DATE(ket_thuc_luc) < DATE(:ngay_trich)
    GROUP BY DATE(ket_thuc_luc)
)
SELECT COALESCE(SUM(dong_thieu), 0)
FROM theo_ngay
WHERE 200 * dong_thieu > tong_dong;

-- DQ-R02 | Hợp lệ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*)
FROM chuyen_di
WHERE TYPEOF(gia_cuoc_vnd) IN ('integer', 'real')
  AND gia_cuoc_vnd < 0;

-- DQ-R03 | Hợp lệ | chuyen_di.trang_thai
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai IS NULL OR trang_thai NOT IN ('hoan_thanh', 'huy');

-- DQ-R04 | Nhất quán | chuyen_di.trang_thai
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND DATETIME(ket_thuc_luc) IS NULL;

-- DQ-R05 | Đầy đủ | chuyen_di.tai_xe_id
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND NULLIF(TRIM(tai_xe_id, CHAR(9, 10, 11, 12, 13, 32)), '') IS NULL;

-- DQ-R06 | Hợp lệ | chuyen_di.tai_xe_id
SELECT COUNT(*)
FROM chuyen_di
WHERE NULLIF(TRIM(tai_xe_id, CHAR(9, 10, 11, 12, 13, 32)), '') IS NOT NULL
  AND tai_xe_id NOT GLOB 'TX[0-9][0-9][0-9][0-9]';

-- DQ-R07 | Hợp lệ | chuyen_di.kenh
SELECT COUNT(*)
FROM chuyen_di
WHERE kenh IS NULL OR kenh NOT IN ('ung_dung', 'doi_tac', 'doanh_nghiep');

-- DQ-R08 | Hợp lệ | thanh_toan.don_vi
SELECT COUNT(*)
FROM thanh_toan
WHERE trang_thai = 'thanh_cong'
  AND (don_vi IS NULL OR don_vi <> 'VND');

-- DQ-R09 | Chính xác | thanh_toan.so_tien
-- Dùng giá cước sau khuyến mãi làm số tiền kỳ vọng khi ghép được 1 chuyến với 1 khoản thu thành công.
WITH chuyen_duy_nhat AS (
    SELECT chuyen_id
    FROM chuyen_di
    WHERE NULLIF(TRIM(chuyen_id), '') IS NOT NULL
    GROUP BY chuyen_id
    HAVING COUNT(*) = 1
), thanh_toan_don AS (
    SELECT chuyen_id
    FROM thanh_toan
    WHERE trang_thai = 'thanh_cong'
    GROUP BY chuyen_id
    HAVING COUNT(*) = 1
)
SELECT COUNT(*)
FROM thanh_toan AS t
JOIN thanh_toan_don AS td ON td.chuyen_id = t.chuyen_id
JOIN chuyen_duy_nhat AS cd ON cd.chuyen_id = t.chuyen_id
JOIN chuyen_di AS c ON c.chuyen_id = cd.chuyen_id
WHERE t.trang_thai = 'thanh_cong'
  AND c.trang_thai = 'hoan_thanh'
  AND t.don_vi = 'VND'
  AND TYPEOF(t.so_tien) = 'integer' AND t.so_tien >= 0
  AND TYPEOF(c.gia_cuoc_vnd) = 'integer' AND c.gia_cuoc_vnd >= 0
  AND ABS(t.so_tien - c.gia_cuoc_vnd) > 1000;

-- DQ-R10 | Kịp thời | chuyen_di.ghi_nhan_luc
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND DATETIME(ghi_nhan_luc) > DATETIME(ket_thuc_luc, '+2 hours');

-- DQ-R11 | Duy nhất | chuyen_di.chuyen_id
SELECT COALESCE(SUM(so_dong - 1), 0)
FROM (
    SELECT COUNT(*) AS so_dong
    FROM chuyen_di
    WHERE NULLIF(TRIM(chuyen_id), '') IS NOT NULL
    GROUP BY chuyen_id
    HAVING COUNT(*) > 1
);

-- DQ-R12 | Kịp thời | chuyen_di.ket_thuc_luc
SELECT COUNT(*)
FROM chuyen_di
WHERE DATETIME(ket_thuc_luc) > DATETIME(:ngay_trich);

-- DQ-R13 | Kịp thời | thanh_toan.thoi_diem
SELECT COUNT(*)
FROM thanh_toan
WHERE DATETIME(thoi_diem) > DATETIME(:ngay_trich);

-- DQ-R14 | Nhất quán | chuyen_di.ket_thuc_luc
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND (DATETIME(ket_thuc_luc) < DATETIME(dat_luc)
       OR DATETIME(ket_thuc_luc) > DATETIME(ghi_nhan_luc));

-- DQ-R15 | Hợp lệ | thanh_toan.so_tien
SELECT COUNT(*)
FROM thanh_toan
WHERE trang_thai = 'thanh_cong'
  AND (TYPEOF(so_tien) <> 'integer' OR so_tien < 0);
