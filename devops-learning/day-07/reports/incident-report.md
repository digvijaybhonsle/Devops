
# Linux Application Incident Report

## Incident 1: Application Permission Failure

### Symptom
The systemd service failed to start.

### Root Cause
The application file had permissions 000.
The service user could not read the Python file.

### Investigation
- Checked systemctl status.
- Inspected journalctl logs.
- Checked file permissions using ls -l.

### Fix
Executed chmod 644 on app.py.

### Verification
- Restarted systemd service.
- Checked service status.
- Tested application using curl.

### Result
Application successfully started.

---

## Incident 2: Missing Executable

### Symptom
Service failed during startup.

### Root Cause
Incorrect Python executable path in ExecStart.

### Fix
Restored /usr/bin/python3.

### Verification
Service started successfully and HTTP request returned 200.

---

## Incident 3: Port Conflict

### Symptom
Application could not bind to port 8081.

### Root Cause
Another process was already listening on port 8081.

### Investigation
Used ss -ltnp.

### Fix
Stopped the conflicting test server.

### Verification
Application successfully started and accepted HTTP requests.

---

## Incident 4: Environment Configuration Failure

### Symptom
Application exited during startup.

### Root Cause
APP_MODE environment variable was missing.

### Fix
Configured APP_MODE=production in systemd service.

### Verification
Restarted service and verified HTTP response.

