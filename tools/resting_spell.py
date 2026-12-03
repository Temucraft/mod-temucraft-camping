#!/usr/bin/env python3
"""The "Resting" buff shown while you rest at a camp (TemucraftCamping.cpp, Temucraft.Camping.RestingAura): spell
95019, a harmless dummy aura with the campfire icon, made from Cozy (95020, mod-temucraft-travel) as a model.

usage: resting_spell.py <client Spell.dbc> [--sql <out.sql>]

The row is added to (or replaced in) the client's Spell.dbc in place (in the Temucraft release: patch-T.MPQ, PTR first;
pack it back into the MPQ afterwards). With --sql the same row is written as the server's spell_dbc SQL
(data/sql/db-world/base/mod_temucraft_camping_resting_dbc.sql). Running it again is safe."""
import struct, sys

SPELL, MODEL = 95019, 95020
NAME = 'Resting'
DESC = 'Resting by a campfire. The camp features around the fire renew their benefits every minute you stay.'
AURA = 'Resting by the campfire.'
F_EFFECT_AURA, F_BASE_POINTS, F_DURATION, F_ICON = 95, 80, 40, 133   # Spell.dbc 3.3.5 field numbers
F_NAME, F_RANK, F_DESC, F_AURA_DESC = 136, 153, 170, 187
AURA_DUMMY, DURATION_30_SEC, ICON_CAMPFIRE = 4, 9, 11
FLOATS = {47, 77, 78, 79, 101, 102, 103, 119, 120, 121, 216, 217, 218, 229, 230, 231}
SIGNED = {68, 74, 75, 76, 80, 81, 82}
STRINGS = set(range(136, 152)) | set(range(153, 169)) | set(range(170, 186)) | set(range(187, 203))


def main():
    if len(sys.argv) < 2:
        raise SystemExit(__doc__)
    path = sys.argv[1]
    sql = sys.argv[sys.argv.index('--sql') + 1] if '--sql' in sys.argv else None
    d = bytearray(open(path, 'rb').read())
    assert d[:4] == b'WDBC'
    n, f, rs, ss = struct.unpack_from('<4I', d, 4)
    records = bytearray(d[20:20 + n * rs])
    strings = bytearray(d[20 + n * rs:])

    def text(o):
        return strings[o:strings.index(b'\0', o)].decode('utf-8')

    def add(t):
        raw = t.encode('utf-8') + b'\0'
        at = strings.find(b'\0' + raw)
        if at >= 0:
            return at + 1
        at = len(strings)
        strings.extend(raw)
        return at

    rows = {struct.unpack_from('<I', records, i * rs)[0]: i for i in range(n)}
    r = list(struct.unpack_from('<%dI' % f, records, rows[MODEL] * rs))
    r[0] = SPELL
    r[F_EFFECT_AURA] = AURA_DUMMY
    r[F_BASE_POINTS] = 0
    r[F_DURATION] = DURATION_30_SEC
    r[F_ICON] = ICON_CAMPFIRE
    r[F_NAME], r[F_DESC], r[F_AURA_DESC] = add(NAME), add(DESC), add(AURA)
    packed = struct.pack('<%dI' % f, *r)
    if SPELL in rows:
        records[rows[SPELL] * rs:(rows[SPELL] + 1) * rs] = packed
    else:
        records.extend(packed)
        n += 1
    out = bytearray(d[:20]) + records + strings
    struct.pack_into('<4I', out, 4, n, f, rs, len(strings))
    open(path, 'wb').write(out)
    print('%s %d in %s' % ('replaced' if SPELL in rows else 'added', SPELL, path))

    if sql:
        vals = []
        for i, v in enumerate(r):
            if i in STRINGS:
                vals.append("'%s'" % text(v).replace("\\", "\\\\").replace("'", "\\'") if v else "''")
            elif i in FLOATS:
                vals.append(repr(struct.unpack('<f', struct.pack('<I', v))[0]))
            elif i in SIGNED:
                vals.append(str(v - (1 << 32) if v >= 1 << 31 else v))
            else:
                vals.append(str(v))
        with open(sql, 'w', newline='\n') as o:
            o.write('-- mod-temucraft-camping: the "Resting" buff shown while resting at a camp (spell %d, made by\n' % SPELL)
            o.write('-- tools/resting_spell.py; the client has the same row in patch-T). Re-runnable.\n')
            o.write('DELETE FROM `spell_dbc` WHERE `ID` = %d;\n' % SPELL)
            o.write('INSERT INTO `spell_dbc` VALUES\n(%s);\n' % ','.join(vals))
        print('wrote', sql)


if __name__ == '__main__':
    main()
