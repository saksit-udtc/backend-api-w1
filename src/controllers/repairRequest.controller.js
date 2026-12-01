const RepairRequest = require('../models/repairRequest.model');

// แปลง :id จาก URL เป็นตัวเลข และหาข้อมูล ถ้าไม่เจอตอบ 404
const getItemOr404 = (req, res) => {
  const id = Number(req.params.id);
  const item = RepairRequest.findById(id);
  if (!item) {
    res.status(404).json({ success: false, message: `ไม่พบคำขอแจ้งซ่อมรหัส ${req.params.id}` });
    return null;
  }
  return item;
};

// GET /api/v1/repair-requests  (ดูรายการทั้งหมด กรองได้ ?status= &roomId=)
exports.getAll = (req, res) => {
  const data = RepairRequest.findAll(req.query);
  res.status(200).json({ success: true, count: data.length, data });
};

// GET /api/v1/repair-requests/:id  (ดูรายการเดียว)
exports.getById = (req, res) => {
  const item = getItemOr404(req, res);
  if (!item) return;
  res.status(200).json({ success: true, data: item });
};

// POST /api/v1/repair-requests  (แจ้งซ่อมใหม่)
exports.create = (req, res) => {
  const item = RepairRequest.create(req.body);
  res.status(201).json({ success: true, data: item });
};

// PUT /api/v1/repair-requests/:id  (แก้ไข / อัปเดตสถานะ)
exports.update = (req, res) => {
  const item = getItemOr404(req, res);
  if (!item) return;
  const updated = RepairRequest.update(item.requestId, req.body);
  res.status(200).json({ success: true, data: updated });
};

// DELETE /api/v1/repair-requests/:id  (ยกเลิกคำขอ)
exports.remove = (req, res) => {
  const item = getItemOr404(req, res);
  if (!item) return;
  // ขั้นท้าทาย: ช่างรับงานแล้ว ผู้แจ้งยกเลิกไม่ได้
  if (item.technicianId) {
    return res.status(409).json({ success: false, message: 'ช่างรับงานแล้ว ไม่สามารถยกเลิกได้' });
  }
  RepairRequest.remove(item.requestId);
  res.status(204).send();
};
