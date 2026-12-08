# Food Safety · Check-in

ระบบเช็กชื่อผู้เข้าอบรมหลักสูตร Food Safety (8 ธ.ค. 2569)

- `index.html` — หน้าผู้เรียน: ค้นหารหัสพนักงาน/ชื่อ → เช็กอิน (ไม่มีชื่อ → ลงชื่อเพิ่ม)
- `admin.html` — หลังบ้าน: ดูเรียลไทม์ใครมา/ไม่มา, ตัวกรอง, Export Excel
- `qr.html` / `qr-poster.png` / `qr-checkin.png` — QR code ไปหน้าเช็กอิน (สำหรับแชร์จอ / พิมพ์)
- ข้อมูลเก็บใน Supabase (ตาราง `fs_attendees`) — ดู `supabase/schema.sql`
