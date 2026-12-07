# usage: python ctl.py PORT "input (\r for Enter)" "pat1|pat2" [timeout_s]
# Types input into console 1, runs until a pattern appears (or timeout), prints new output.
import json, socket, sys
port=int(sys.argv[1]); inp=sys.argv[2].encode().decode('unicode_escape'); pats=sys.argv[3].split('|')
tmo=int(sys.argv[4]) if len(sys.argv)>4 else 600
s=socket.create_connection(("127.0.0.1",port)); f=s.makefile('rwb')
def req(o):
    f.write((json.dumps(o)+"\n").encode()); f.flush()
    while True:
        m=json.loads(f.readline())
        if 'event' not in m: return m
def ev():
    while True:
        m=json.loads(f.readline())
        if m.get('event')=='stopped' or m.get('event')=='exited': return m
start=req({"cmd":"status"})
c={"pattern":pats}
if inp: c["input"]=inp
r=req({"cmd":"run_until","console":c,"timeout_ms":tmo*1000})
off0=r["result"].get("console_offset",0)
e=ev()
d=req({"cmd":"console_read","since":max(0,off0-0),"max":1000000})
sys.stdout.write(d["result"]["data"].replace("\r",""))
print("\n[%s %s]"%(e.get("condition"),e.get("match","")))
