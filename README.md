# backend-api-w1 : Repair API ระบบแจ้งซ่อมคอมพิวเตอร์

ผู้จัดทำ: ชื่อ-สกุล รหัสนักศึกษา ชั้น ปวส.1

## วิธีรันโปรเจกต์
1. npm install
2. npm run dev
3. เปิด http://localhost:3000/api/v1/repair-requests

## ตาราง Endpoint
| Use Case | Method | Endpoint | Status Code |
|---|---|---|---|
| ดูรายการงานรอซ่อม | GET | /api/v1/repair-requests | 200 |
| ดูรายละเอียดคำขอ | GET | /api/v1/repair-requests/:id | 200, 404 |
| แจ้งซ่อม | POST | /api/v1/repair-requests | 201, 400 |
| รับงาน/อัปเดตสถานะ | PUT | /api/v1/repair-requests/:id | 200, 400, 404 |
| ยกเลิกคำขอ | DELETE | /api/v1/repair-requests/:id | 204, 404, 409 |

## ตัวอย่าง Body สำหรับแจ้งซ่อม
{ "computerId": "LAB2-PC05", "roomId": "LAB2", "reporterId": "tch001", "symptom": "จอฟ้าแล้วรีสตาร์ทเอง" }

## การทดสอบ
นำเข้า docs/postman/Repair-API.postman_collection.json ใน Postman แล้วกด Run collection

## แผนภาพ UML
- docs/uml/usecase.puml (วางที่ plantuml.com เพื่อดูรูป)
- docs/uml/class-diagram.puml
