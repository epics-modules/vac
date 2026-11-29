
# Example modbus setup for Gamma QPC controllers.
dbLoadRecords("db/qpc-modbus-channels.db")

drvAsynIPPortConfigure("IPC", "vacuum-ipc:502", 0, 0, 1)
modbusInterposeConfig("IPC", 0, 2000, 0)

drvModbusAsynConfigure("F4", "IPC", 0, 4, 64, 40, "FLOAT32_BE", 100, "")
drvModbusAsynConfigure("F1", "IPC", 0, 1, 0, 4, 0, 100, "")
drvModbusAsynConfigure("F5", "IPC", 0, 5, 0, 4, 0, 0,   "")


