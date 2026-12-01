const express = require('express');
const router = express.Router();
const controller = require('../controllers/repairRequest.controller');
const { validateCreate, validateUpdate } = require('../middlewares/validateRepairRequest');

router.get('/', controller.getAll);
router.get('/:id', controller.getById);
router.post('/', validateCreate, controller.create);
router.put('/:id', validateUpdate, controller.update);
router.delete('/:id', controller.remove);

module.exports = router;
