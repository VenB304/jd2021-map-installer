import pefile
pe = pefile.PE('c:/jd21/jd21/engine/ua_engine.exe')
offset = pe.get_offset_from_rva(0x00e996e0)
print('Offset:', hex(offset))
with open('c:/jd21/jd21/engine/ua_engine.exe', 'rb') as f:
    f.seek(offset)
    print('Bytes:', f.read(32).hex())
