"""Decode Flutter's AssetManifest.bin (StandardMessageCodec) to sorted lines: key -> [variants].

usage: python3 -I decode_manifest.py <AssetManifest.bin>
"""
import json
import struct
import sys


class R:
    def __init__(self, b):
        self.b, self.i = b, 0

    def u8(self):
        v = self.b[self.i]; self.i += 1; return v

    def size(self):
        v = self.u8()
        if v < 254:
            return v
        if v == 254:
            v = struct.unpack_from('<H', self.b, self.i)[0]; self.i += 2; return v
        v = struct.unpack_from('<I', self.b, self.i)[0]; self.i += 4; return v

    def align(self, n):
        m = self.i % n
        if m:
            self.i += n - m

    def value(self):
        t = self.u8()
        if t == 0: return None
        if t == 1: return True
        if t == 2: return False
        if t == 3:
            v = struct.unpack_from('<i', self.b, self.i)[0]; self.i += 4; return v
        if t == 4:
            v = struct.unpack_from('<q', self.b, self.i)[0]; self.i += 8; return v
        if t == 6:
            self.align(8); v = struct.unpack_from('<d', self.b, self.i)[0]; self.i += 8; return v
        if t == 7:
            n = self.size(); v = self.b[self.i:self.i + n].decode('utf-8'); self.i += n; return v
        if t == 12:
            return [self.value() for _ in range(self.size())]
        if t == 13:
            n = self.size(); d = {}
            for _ in range(n):
                k = self.value(); d[k] = self.value()
            return d
        raise ValueError('unsupported StandardMessageCodec type %d at %d' % (t, self.i - 1))


m = R(open(sys.argv[1], 'rb').read()).value()
for k in sorted(m):
    print('%s -> [%s]' % (k, ', '.join(sorted(json.dumps(v, sort_keys=True) for v in m[k]))))
