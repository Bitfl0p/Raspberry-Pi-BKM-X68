"""BKM-68X rear faceplate v3 - bare 5052 aluminium, four-sided formed tray.
Verified against Martin Hejnfelt's bkm-68x-bracket-3.FCStd / bracket-2.FCStd,
Mariel's Dec 18 Sony BVM-A20 reference photos, bkm-68x-j32moved.kicad_pcb,
and official datasheets (Amphenol 031-71043-1, GCT USB4105-GF-A, Keystone 7794,
Farsince FSP1003 -> Premier Cable PCM-0835 HDMI flange, Adafruit 3319).

Coordinates:
  X: across the 24.80 mm face (0 = PCB-side outer edge, 24.80 = component-side outer edge)
     PCB bottom (B.Cu) = 4.90 mm, PCB top (F.Cu) = 6.50 mm, Face centerline = 12.40 mm
  Y: along the 255.00 mm length (0 = south/J1 end, 255.00 = north/H1 end)
     Board Y_pcb [33.20..266.70] maps to Y_tray = Y_pcb - 22.450 -> [10.75..244.25]
  Z: depth into the monitor (0 = outside front face, T = 1.50 inside face, 16.00 = flange tips)
"""
import math
import cadquery as cq
import ezdxf
from cadquery import Vector, Edge, Wire, Solid

# ---- Sheet metal & envelope (matched to Hejnfelt bkm-68x-bracket-3.FCStd) ----
T = 1.50                # 5052-H32 aluminium thickness (mm)
RI = 1.00               # inside bend radius (standard for 1.5 mm 5052-H32)
RO = RI + T             # 2.50 mm outside bend radius / bend tangent offset
DEPTH = 16.00           # outside flange height on all 4 sides (matches bracket-3 & A20 card)
FACE_W = 24.80          # outer slot width (matches bracket-2 / bracket-3 / hv / xtreme)
L = 255.00              # outer slot length (matches bracket-2 / bracket-3 / Thingiverse #5419645)
K = 0.42                # K-factor for 5052 aluminium
REL = 2.00              # corner bend-relief gap between adjacent flanges
BA = (math.pi / 2.0) * (RI + K * T)
LEG = DEPTH - RO        # 13.50 mm straight flange leg
B0 = LEG + BA           # flat extent of one flange incl. bend allowance

# ---- PCB datum (exact from bkm-68x-bracket-3.FCStd assembly & bkm-68x-j32moved.kicad_pcb) ----
PCB_THICK = 1.60
PCB_BOT_X = 4.90        # X_br = -7.50 -> X_tray = 4.90 (3.40 mm clear of inner wall X=1.50)
PCB_TOP_X = 6.50        # X_br = -5.90 -> X_tray = 6.50
FACE_CX = FACE_W / 2.0  # 12.40 mm

def y_from_pcb(y_pcb: float) -> float:
    """Convert KiCad Y_pcb (Edge.Cuts 33.20..266.70) to tray Y [10.75..244.25]."""
    return y_pcb - 33.200 + 10.750

# Flange spans (leaving corner bend reliefs at all 4 corners)
END_X = (RO + REL, FACE_W - RO - REL)   # (4.50, 20.30) -> 15.80 mm short-end flange
LONG_Y = (RO + REL, L - RO - REL)       # (4.50, 250.50) -> 246.00 mm long-edge flange

# ---- Verified cutout definitions ----
THUMBSCREW_X = FACE_CX                  # 12.40 mm (X_br = 0.00)
THUMBSCREW_YS = (7.00, 248.00)          # 241.00 mm pitch (Y_br = +/-120.50)
THUMBSCREW_D = 4.40                     # M4 Sony captive thumbscrew clearance

H_X = 10.98                             # X_br = -1.42 -> 4.48 mm above PCB top (Keystone 7794)
H2_Y = y_from_pcb(45.000)               # 22.550 mm
H1_Y = y_from_pcb(255.016)              # 232.566 mm
H_D = 4.40                              # Keystone 7794 M4 clearance (matches bracket-3)

BNC_X = 15.00                           # 8.50 mm above PCB top (splits Amphenol 8.60 & TE 8.25)
BNC_YS = [y_from_pcb(y) for y in (60.0, 77.0, 94.0, 111.0)]  # 37.55, 54.55, 71.55, 88.55
BNC_D = 13.40                           # clears 12.70 mm barrel for both Amphenol & TE; covered by 15.9 mm nut

USB_X = PCB_TOP_X + 1.73                # 8.23 mm (GCT USB4105 datasheet centerline = 1.73 mm above PCB)
USB_Y = y_from_pcb(136.000)             # 113.550 mm
USB_SLOT_Y = 13.00                      # along Y (clears USB-C overmold width)
USB_SLOT_X = 7.50                       # along X (clears 6.50 mm max overmold height; bottom at 4.48 mm)

HDMI_W_X = 8.00                         # X span [10.10, 18.10] -> 3.60 mm above PCB top (6.50), 4.20 mm to bend tangent 22.30
HDMI_H_Y = 19.30                        # Y span [132.15, 151.45] (Premier Cable PCM-0835 rectangular 2-ear flange)
HDMI_X = 14.10                          # same HDMI center as v3 (was PCB_TOP_X + 15.20 / 2)
HDMI_Y = y_from_pcb(164.250)            # 141.800 mm
HDMI_M3_YS = (HDMI_Y - 13.50, HDMI_Y + 13.50)  # 128.30, 155.30 (27.00 mm pitch, PCM-0835)
HDMI_M3_D = 3.50                        # M3 clearance per PCM-0835 cutout drawing

AUDIO_X = 14.90                         # 8.40 mm above PCB top (clears PCB & inner wall)
AUDIO_Y = y_from_pcb(203.200)           # 180.750 mm (same as v2 py(170.0))
AUDIO_D = 6.50                          # Adafruit 3319 3.5 mm TRS panel mount

# ---- Hard mechanical clearance assertions (fail fast if anything encroaches) ----
FLAT_X0, FLAT_X1 = RO, FACE_W - RO      # 2.50 .. 22.30
FLAT_Y0, FLAT_Y1 = RO, L - RO           # 2.50 .. 252.50

assert PCB_BOT_X - T >= 3.0, "PCB solder-side clearance < 3.0 mm"
assert PCB_BOT_X - FLAT_X0 >= 1.5, "PCB encroaches bend tangent"
for y in THUMBSCREW_YS:
    assert y - THUMBSCREW_D / 2 >= FLAT_Y0 + 1.5 and y + THUMBSCREW_D / 2 <= FLAT_Y1 - 1.5
assert USB_X - USB_SLOT_X / 2 >= FLAT_X0 + 1.5, "USB-C slot too close to PCB-side bend tangent"
assert BNC_X + BNC_D / 2 <= FLAT_X1 - 0.5, "BNC hole too close to component-side bend tangent"
assert HDMI_X - HDMI_W_X / 2 >= PCB_TOP_X - 1e-6, "HDMI cutout collides with PCB!"
assert HDMI_X + HDMI_W_X / 2 <= FLAT_X1 - 0.5, "HDMI cutout too close to component-side bend tangent"

# ---- 3D Solid Construction ----
s2 = math.sqrt(2.0)
cx0, cx1 = RO, FACE_W - RO
cz = RO

def long_channel():
    outer = (cq.Workplane('XZ')
      .moveTo(0, DEPTH).lineTo(0, cz)
      .threePointArc((cx0 - RO / s2, cz - RO / s2), (cx0, 0))
      .lineTo(cx1, 0)
      .threePointArc((cx1 + RO / s2, cz - RO / s2), (FACE_W, cz))
      .lineTo(FACE_W, DEPTH)
      .lineTo(FACE_W - T, DEPTH).lineTo(FACE_W - T, cz)
      .threePointArc((cx1 + RI / s2, cz - RI / s2), (cx1, T))
      .lineTo(cx0, T)
      .threePointArc((cx0 - RI / s2, cz - RI / s2), (T, cz))
      .lineTo(T, DEPTH).close())
    return outer.extrude(-L)

def extrude_profile_along_x(pts_arcs, x0, x1):
    P = lambda p: Vector(x0, p[0], p[1])
    edges = []
    cur = P(pts_arcs[0][1])
    for seg in pts_arcs[1:]:
        if seg[0] == 'L':
            nxt = P(seg[1]); edges.append(Edge.makeLine(cur, nxt)); cur = nxt
        else:
            nxt = P(seg[2]); edges.append(Edge.makeThreePointArc(cur, P(seg[1]), nxt)); cur = nxt
    w = Wire.assembleEdges(edges)
    f = cq.Face.makeFromWires(w)
    s = Solid.extrudeLinear(f, Vector(x1 - x0, 0, 0))
    return cq.Workplane('XY').add(s)

def end_flange_low(x0, x1):
    c = RO
    pts = [('S', (0, DEPTH)), ('L', (0, c)),
           ('A', (c - RO / s2, c - RO / s2), (c, 0)),
           ('L', (c, T)),
           ('A', (c - RI / s2, c - RI / s2), (T, c)),
           ('L', (T, DEPTH)), ('L', (0, DEPTH))]
    return extrude_profile_along_x(pts, x0, x1)

def end_flange_high(x0, x1):
    c = L - RO
    pts = [('S', (L, DEPTH)), ('L', (L, RO)),
           ('A', (c + RO / s2, RO - RO / s2), (c, 0)),
           ('L', (c, T)),
           ('A', (c + RI / s2, RO - RI / s2), (L - T, RO)),
           ('L', (L - T, DEPTH)), ('L', (L, DEPTH))]
    return extrude_profile_along_x(pts, x0, x1)

solid = long_channel()
solid = solid.union(end_flange_low(*END_X))
solid = solid.union(end_flange_high(*END_X))

# Corner bend reliefs: cut long-edge flanges + bends back to LONG_Y at both ends
yl0, yl1 = LONG_Y
for (y0, y1) in ((-1.0, yl0), (yl1, L + 1.0)):
    for (x0, x1) in ((-1.0, RO), (FACE_W - RO, FACE_W + 1.0)):
        box = cq.Workplane('XY', origin=(x0, y0, -1.0)).box(x1 - x0, y1 - y0, DEPTH + 2.0, centered=False)
        solid = solid.cut(box)

# ---- Cutouts ----
def cut_through(wp): return wp.extrude(T + 2.0)

cuts = []
for y in THUMBSCREW_YS:
    cuts.append(cq.Workplane('XY', origin=(THUMBSCREW_X, y, -1.0)).circle(THUMBSCREW_D / 2.0))
for y in (H2_Y, H1_Y):
    cuts.append(cq.Workplane('XY', origin=(H_X, y, -1.0)).circle(H_D / 2.0))
for y in BNC_YS:
    cuts.append(cq.Workplane('XY', origin=(BNC_X, y, -1.0)).circle(BNC_D / 2.0))
cuts.append(cq.Workplane('XY', origin=(USB_X, USB_Y, -1.0)).slot2D(USB_SLOT_Y, USB_SLOT_X, 90))
cuts.append(cq.Workplane('XY', origin=(HDMI_X, HDMI_Y, -1.0)).rect(HDMI_W_X, HDMI_H_Y))
for y in HDMI_M3_YS:
    cuts.append(cq.Workplane('XY', origin=(HDMI_X, y, -1.0)).circle(HDMI_M3_D / 2.0))
cuts.append(cq.Workplane('XY', origin=(AUDIO_X, AUDIO_Y, -1.0)).circle(AUDIO_D / 2.0))

for c in cuts:
    solid = solid.cut(cut_through(c))

solid = solid.clean()
cq.exporters.export(solid, 'bkm68-tray-faceplate-5052al.step')
bb = solid.val().BoundingBox()
print(f"STEP bbox: {bb.xlen:.3f} x {bb.ylen:.3f} x {bb.zlen:.3f} mm (Z={bb.zmin:.3f}..{bb.zmax:.3f})")
print(f"STEP valid={solid.val().isValid()}, solids={len(solid.solids().vals())}, faces={len(solid.faces().vals())}, vol={solid.val().Volume():.1f} mm^3")
assert len(solid.solids().vals()) == 1 and solid.val().isValid()
assert abs(bb.xlen - FACE_W) < 1e-3 and abs(bb.ylen - L) < 1e-3 and abs(bb.zlen - DEPTH) < 1e-3

# ---- Flat-Pattern DXF ----
doc = ezdxf.new('R2010', setup=True)
doc.units = 4  # mm
msp = doc.modelspace()
for name, col in [('OUTLINE', 7), ('CUTOUTS', 7), ('BEND_LINES', 1), ('LABELS', 3)]:
    doc.layers.add(name, color=col)

# Flat coordinates: u along tray Y (length), v along tray X (width)
U0 = B0
V0 = B0
FU = lambda y: y + U0
FV = lambda x: x + V0
UT = L + 2.0 * B0
VT = FACE_W + 2.0 * B0
xa0, xa1 = END_X

P = [
    (FU(yl0), 0), (FU(yl1), 0),
    (FU(yl1), V0 - RO), (FU(L), V0 - RO),
    (FU(L), FV(xa0)), (UT, FV(xa0)), (UT, FV(xa1)), (FU(L), FV(xa1)),
    (FU(L), VT - (V0 - RO)), (FU(yl1), VT - (V0 - RO)),
    (FU(yl1), VT), (FU(yl0), VT),
    (FU(yl0), VT - (V0 - RO)), (FU(0), VT - (V0 - RO)),
    (FU(0), FV(xa1)), (0, FV(xa1)), (0, FV(xa0)), (FU(0), FV(xa0)),
    (FU(0), V0 - RO), (FU(yl0), V0 - RO),
]
msp.add_lwpolyline(P, close=True, dxfattribs={'layer': 'OUTLINE'})

BL = {'layer': 'BEND_LINES'}
for vb in (LEG + BA / 2.0, VT - (LEG + BA / 2.0)):
    msp.add_line((FU(yl0), vb), (FU(yl1), vb), dxfattribs=BL)
for ub in (LEG + BA / 2.0, UT - (LEG + BA / 2.0)):
    msp.add_line((ub, FV(xa0)), (ub, FV(xa1)), dxfattribs=BL)

C = {'layer': 'CUTOUTS'}
for y in THUMBSCREW_YS:
    msp.add_circle((FU(y), FV(THUMBSCREW_X)), THUMBSCREW_D / 2.0, dxfattribs=C)
for y in (H2_Y, H1_Y):
    msp.add_circle((FU(y), FV(H_X)), H_D / 2.0, dxfattribs=C)
for y in BNC_YS:
    msp.add_circle((FU(y), FV(BNC_X)), BNC_D / 2.0, dxfattribs=C)

# USB-C rounded-end stadium slot (length USB_SLOT_Y along u, width USB_SLOT_X along v)
r_usb = USB_SLOT_X / 2.0
half_flat = (USB_SLOT_Y - USB_SLOT_X) / 2.0  # 2.75 mm
u_lo, u_hi = FU(USB_Y - half_flat), FU(USB_Y + half_flat)
v_lo, v_hi = FV(USB_X - r_usb), FV(USB_X + r_usb)
msp.add_lwpolyline(
    [(u_lo, v_lo, 0, 0, 0), (u_hi, v_lo, 0, 0, 1), (u_hi, v_hi, 0, 0, 0), (u_lo, v_hi, 0, 0, 1)],
    format='xyseb', close=True, dxfattribs=C
)

u0, u1 = FU(HDMI_Y - HDMI_H_Y / 2.0), FU(HDMI_Y + HDMI_H_Y / 2.0)
v0, v1 = FV(HDMI_X - HDMI_W_X / 2.0), FV(HDMI_X + HDMI_W_X / 2.0)
msp.add_lwpolyline([(u0, v0), (u1, v0), (u1, v1), (u0, v1)], close=True, dxfattribs=C)
for y in HDMI_M3_YS:
    msp.add_circle((FU(y), FV(HDMI_X)), HDMI_M3_D / 2.0, dxfattribs=C)
msp.add_circle((FU(AUDIO_Y), FV(AUDIO_X)), AUDIO_D / 2.0, dxfattribs=C)

# ---- Dark laser-marked port labels (LABELS layer - DO NOT CUT) ----
LB = {'layer': 'LABELS'}
def add_label(text, x, y, h=1.6):
    msp.add_text(text, dxfattribs={**LB, 'height': h}).set_placement(
        (FU(y), FV(x)), align=ezdxf.enums.TextEntityAlignment.MIDDLE_CENTER
    )

add_label('M4', 5.40, THUMBSCREW_YS[0], 1.4)
add_label('M4', 5.40, THUMBSCREW_YS[1], 1.4)
add_label('H2 (M4)', 5.40, H2_Y, 1.4)
add_label('H1 (M4)', 5.40, H1_Y, 1.4)
for txt, y in zip(['PR / R', 'Y / G', 'PB / B', 'EXT. SYNC'], BNC_YS):
    add_label(txt, 5.40, y, 1.6)
add_label('USB-C 5V/5A', 17.00, USB_Y, 1.6)
add_label('HDMI', 4.50, HDMI_Y, 1.6)
add_label('AUDIO OUT', 5.40, AUDIO_Y, 1.6)

doc.saveas('bkm68-tray-faceplate-flat-and-labels.dxf')
print(f"DXF flat blank: {UT:.3f} x {VT:.3f} mm (B0={B0:.3f}, BA={BA:.3f}, LEG={LEG:.3f})")
print(f"End flange X={END_X}, Long flange Y={LONG_Y}")
