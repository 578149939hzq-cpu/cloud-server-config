import pathlib
import paramiko
import sys

host = sys.argv[1]
user = sys.argv[2]
password = sys.argv[3]
mode = sys.argv[4]

if mode == "--cmd":
    payload = sys.argv[5]
    use_stdin = False
elif mode == "--script":
    payload = pathlib.Path(sys.argv[5]).read_text(encoding="utf-8")
    use_stdin = True
else:
    raise SystemExit(f"unknown mode: {mode}")

client = paramiko.SSHClient()
client.set_missing_host_key_policy(paramiko.AutoAddPolicy())
client.connect(hostname=host, username=user, password=password, timeout=30, banner_timeout=30, auth_timeout=30)
if use_stdin:
    stdin, stdout, stderr = client.exec_command("bash -s", get_pty=False)
    stdin.write(payload)
    stdin.channel.shutdown_write()
else:
    stdin, stdout, stderr = client.exec_command(payload, get_pty=False)
out = stdout.read()
err = stderr.read()
if out:
    sys.stdout.buffer.write(out)
if err:
    sys.stderr.buffer.write(err)
client.close()
