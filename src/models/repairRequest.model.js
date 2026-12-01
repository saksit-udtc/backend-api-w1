// เก็บข้อมูลจำลองไว้ในหน่วยความจำ (หายเมื่อปิดเซิร์ฟเวอร์)
const STATUSES = ['รอดำเนินการ', 'กำลังซ่อม', 'รออะไหล่', 'ซ่อมเสร็จ'];

let repairRequests = [
  {
    requestId: 1,
    computerId: 'LAB1-PC01',
    roomId: 'LAB1',
    reporterId: 'std001',
    technicianId: null,
    symptom: 'เปิดเครื่องไม่ติด',
    status: 'รอดำเนินการ',
    resultNote: '',
    createdAt: new Date().toISOString(),
    completedAt: null
  }
];
let nextId = 2;

const findAll = (filter = {}) =>
  repairRequests.filter(r =>
    (!filter.status || r.status === filter.status) &&
    (!filter.roomId || r.roomId === filter.roomId));

const findById = (id) => repairRequests.find(r => r.requestId === id);

const create = (data) => {
  const item = {
    requestId: nextId++,
    computerId: data.computerId,
    roomId: data.roomId,
    reporterId: data.reporterId,
    technicianId: null,
    symptom: data.symptom,
    status: 'รอดำเนินการ',
    resultNote: '',
    createdAt: new Date().toISOString(),
    completedAt: null
  };
  repairRequests.push(item);
  return item;
};

const update = (id, data) => {
  const item = findById(id);
  if (!item) return null;
  const fields = ['computerId', 'roomId', 'symptom', 'status', 'technicianId', 'resultNote'];
  fields.forEach(f => { if (data[f] !== undefined) item[f] = data[f]; });
  item.completedAt = item.status === 'ซ่อมเสร็จ' ? new Date().toISOString() : null;
  return item;
};

const remove = (id) => {
  const index = repairRequests.findIndex(r => r.requestId === id);
  if (index === -1) return false;
  repairRequests.splice(index, 1);
  return true;
};

module.exports = { STATUSES, findAll, findById, create, update, remove };
