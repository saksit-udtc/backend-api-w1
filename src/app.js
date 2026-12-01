const express = require('express');
const repairRequestRoutes = require('./routes/repairRequest.routes');

const app = express();
app.use(express.json());

// หน้าแรก ใช้เช็กว่าเซิร์ฟเวอร์ทำงาน
app.get('/', (req, res) => {
  res.json({ message: 'Repair API พร้อมใช้งาน', version: 'v1' });
});

app.use('/api/v1/repair-requests', repairRequestRoutes);

// ไม่พบเส้นทาง
app.use((req, res) => {
  res.status(404).json({ success: false, message: 'ไม่พบเส้นทาง ' + req.originalUrl });
});

// JSON ผิดรูปแบบ หรือข้อผิดพลาดอื่น
app.use((err, req, res, next) => {
  if (err.type === 'entity.parse.failed') {
    return res.status(400).json({ success: false, message: 'รูปแบบ JSON ไม่ถูกต้อง' });
  }
  console.error(err);
  res.status(500).json({ success: false, message: 'เกิดข้อผิดพลาดภายในเซิร์ฟเวอร์' });
});

module.exports = app;
