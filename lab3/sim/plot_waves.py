"""Рендер осцилограм SPI з VCD (GHDL)."""
import sys, os
from vcdvcd import VCDVCD
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

VCD = sys.argv[1] if len(sys.argv) > 1 else "tb_spi.vcd"
OUT = sys.argv[2] if len(sys.argv) > 2 else "../img"
NO_TITLE = os.environ.get("NO_TITLE") == "1"
os.makedirs(OUT, exist_ok=True)
v = VCDVCD(VCD)
FS = float(v.timescale["factor"])

BG, GRID, WAVE, BUS, TXT, MARK, ANN = "#fafdff", "#cfe3f4", "#0b3c5d", "#2e7d32", "#0b3c5d", "#d81b60", "#6a1b9a"


def tv(name):
    return [(t * FS * 1e6, val) for t, val in v[name].tv]


def at(name, t_us):
    last = None
    for t, val in tv(name):
        if t > t_us:
            break
        last = val
    return last


def fmt(val, kind):
    if val is None or any(c in val for c in "xXzZuU-"):
        return "X"
    n = int(val, 2)
    if kind == "bus8":
        return f"{n:02X}"
    if kind == "bus7":
        return f"{n:02X}"
    if kind == "txst":
        return TX_ST[n]
    if kind == "rxst":
        return RX_ST[n]
    return str(n)


def rising(name, t0=0, t1=1e18):
    out, prev = [], None
    for t, val in tv(name):
        if prev in ("0",) and val == "1" and t0 <= t <= t1:
            out.append(t)
        prev = val
    return out


def plot(signals, t0, t1, fname, title, markers=(), ann=None):
    n = len(signals)
    fig, ax = plt.subplots(figsize=(13.5, 0.68 * n + 1.1), dpi=130)
    fig.patch.set_facecolor(BG)
    ax.set_facecolor(BG)
    for i, (label, name, kind) in enumerate(signals):
        y = n - 1 - i
        seg = [(t0, at(name, t0))] + [(t, val) for t, val in tv(name) if t0 < t <= t1]
        seg.append((t1, seg[-1][1]))
        if kind == "bit":
            xs, ys = [], []
            for (ta, va), (tb, _) in zip(seg[:-1], seg[1:]):
                lvl = 0.75 if va == "1" else (0.05 if va == "0" else 0.4)
                xs += [ta, tb]
                ys += [y + lvl, y + lvl]
            ax.plot(xs, ys, color=WAVE, lw=1.6)
        else:
            for (ta, va), (tb, _) in zip(seg[:-1], seg[1:]):
                if tb <= ta:
                    continue
                d = min((tb - ta) * 0.15, (t1 - t0) * 0.004)
                ax.plot([ta, ta + d, tb - d, tb, tb - d, ta + d, ta],
                        [y + .4, y + .75, y + .75, y + .4, y + .05, y + .05, y + .4], color=BUS, lw=1.3)
                txt = fmt(va, kind)
                if (tb - ta) > (t1 - t0) * 0.022 * max(1, len(txt) / 2.5):
                    ax.text((ta + tb) / 2, y + .4, txt, color=TXT, fontsize=7.5,
                            ha="center", va="center", family="monospace")
        ax.text(t0 - (t1 - t0) * 0.005, y + .4, label, color=TXT, fontsize=9,
                ha="right", va="center", fontweight="bold")
        pass
    for (tm, lab) in markers:
        ax.axvline(tm, color=MARK, lw=1.0, ls="-", alpha=0.55)
        if lab:
            ax.text(tm, n + 0.05, lab, color=MARK, fontsize=8, ha="center", va="bottom")
    if ann:
        row, items = ann
        for tc, lab in items:
            ax.text(tc, n - 1 - row + 0.4, lab, color=ANN, fontsize=7.5, ha="center", va="center",
                    fontweight="bold")
    ax.set_xlim(t0, t1)
    ax.set_ylim(-0.3, n + 0.6)
    ax.set_yticks([])
    ax.tick_params(colors=TXT, labelsize=8)
    for s in ax.spines.values():
        s.set_color("#999999")
    ax.set_xlabel("час, мкс", color=TXT, fontsize=9)
    ax.minorticks_on(); ax.set_yticks([], minor=True)
    ax.grid(axis="x", which="major", color="#9cc3e6", lw=0.8)
    ax.grid(axis="x", which="minor", color=GRID, lw=0.4)
    if not NO_TITLE:
        ax.set_title(title, color=TXT, fontsize=11, loc="left")
    plt.subplots_adjust(left=0.13, right=0.99, top=0.95 if NO_TITLE else 0.9,
                        bottom=0.12 if n > 6 else 0.2)
    fig.savefig(f"{OUT}/{fname}", facecolor=BG)
    plt.close(fig)
    print("saved", fname)



def bit_ann(t_ss, byte):
    """Підписи бітів над лінією даних: по одному на кожен фронт SCK у кадрі."""
    rises = rising("tb_spi.sck", t_ss, t_ss + 11.5)
    half = 0.31
    return [(t - half, f"b{7 - i}={(byte >> (7 - i)) & 1}") for i, t in enumerate(rises)]


ss_falls = [t for t, val in tv("tb_spi.ss_n") if val == "0"]
t_end = tv("tb_spi.ss_n")[-1][0] + 3

# 1. Загальний вигляд
plot([("tx_data", "tb_spi.tx_data[7:0]", "bus8"), ("start", "tb_spi.start", "bit"),
      ("busy", "tb_spi.busy", "bit"), ("ss_n", "tb_spi.ss_n", "bit"), ("sck", "tb_spi.sck", "bit"),
      ("mosi", "tb_spi.mosi", "bit"), ("miso", "tb_spi.miso", "bit"),
      ("slave_rx", "tb_spi.s_rx_byte[7:0]", "bus8"), ("rx_data", "tb_spi.rx_data[7:0]", "bus8"),
      ("rx_valid", "tb_spi.rx_valid", "bit")],
     0, t_end, "01_overview.png",
     "Рис. 1. Загальний вигляд (режим 3): 4 кадри MOSI, 4 кадри MISO, повнодуплексний кадр")

# 2. Дільник частоти (всередині кадру)
tq = [t for t in rising("tb_spi.dut.u_clk.half_tick") if t > ss_falls[0] + 2][0]
plot([("clk", "tb_spi.clk", "bit"), ("CLKGEN:cnt", "tb_spi.dut.u_clk.cnt", "int"),
      ("half_tick", "tb_spi.dut.u_clk.half_tick", "bit"), ("SCK", "tb_spi.sck", "bit")],
     tq - 0.4, tq + 0.4, "02_clk_divider.png",
     "Рис. 2. CLK 32 МГц і дільник: half_tick кожні 20 тактів (0,625 мкс), SCK = 800 кГц")

# 3. Передача 0x5A (MOSI)
t0 = ss_falls[1]
plot([("mosi", "tb_spi.mosi", "bit"), ("sck", "tb_spi.sck", "bit"), ("ss_n", "tb_spi.ss_n", "bit"),
      ("TX:shreg", "tb_spi.dut.u_tx.shreg[7:0]", "bus8"), ("TX:edge_cnt", "tb_spi.dut.u_tx.edge_cnt", "int"),
      ("TX:sample", "tb_spi.dut.u_tx.sample", "bit"), ("done", "tb_spi.done", "bit"),
      ("slave_rx", "tb_spi.s_rx_byte[7:0]", "bus8")],
     t0 - 1.2, t0 + 12, "03_tx_91.png",
     "Рис. 3. Передача 0x91 = 1001_0001b по MOSI (режим 3: біт по спаду SCK, вибірка по фронту)",
     ann=(0, bit_ann(t0, 0x91)))

# 4. Прийом 0x3E (MISO)
t0 = ss_falls[5]
samples = [t for t in rising("tb_spi.dut.u_tx.sample", t0, t0 + 12)]
plot([("miso", "tb_spi.miso", "bit"), ("sck", "tb_spi.sck", "bit"), ("ss_n", "tb_spi.ss_n", "bit"),
      ("RX:miso_sync", "tb_spi.dut.u_rx.miso_sync", "bit"), ("RX:shreg", "tb_spi.dut.u_rx.shreg[7:0]", "bus8"),
      ("RX:bit_cnt", "tb_spi.dut.u_rx.bit_cnt", "int"), ("rx_data", "tb_spi.rx_data[7:0]", "bus8"),
      ("rx_valid", "tb_spi.rx_valid", "bit")],
     t0 - 1.2, t0 + 12, "04_rx_B7.png",
     "Рис. 4. Прийом 0xB7 = 1011_0111b по MISO: малинові лінії - моменти вибірки (фронт SCK)",
     markers=[(s, "") for s in samples], ann=(0, bit_ann(t0, 0xB7)))

# 5. Повний дуплекс 0x69 <-> 0x96
t0 = ss_falls[8]
plot([("sck", "tb_spi.sck", "bit"), ("ss_n", "tb_spi.ss_n", "bit"), ("mosi", "tb_spi.mosi", "bit"),
      ("miso", "tb_spi.miso", "bit"), ("slave_rx", "tb_spi.s_rx_byte[7:0]", "bus8"),
      ("rx_data", "tb_spi.rx_data[7:0]", "bus8")],
     t0 - 1.2, t0 + 12, "05_duplex.png",
     "Рис. 5. Повнодуплексний кадр: MOSI = 0x8F (1000_1111b), MISO = 0x71 (0111_0001b)",
     ann=(2, bit_ann(t0, 0x8F)))
