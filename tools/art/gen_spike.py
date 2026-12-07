#!/usr/bin/env python3
"""Spike de arte procedural (ADR 0003, caminho 1). Gera pixel art por código: autoria humana (script + edição).
Uso: python3 tools/art/gen_spike.py   (saída em assets/spike/)
Sem dependência além do Pillow. Determinístico (semente fixa). Nada aqui usa imagem de terceiros."""
import random, os
from PIL import Image, ImageDraw

OUT = os.path.join(os.path.dirname(__file__), "..", "..", "assets", "spike")
os.makedirs(OUT, exist_ok=True)

# Paleta própria (noir de época com acento quente). Cada cor tem nome: facilita variações (palette swap).
P = dict(
    line=(27, 19, 32), skin=(224, 168, 120), skin_d=(184, 122, 86),
    suit=(46, 58, 92), suit_l=(65, 80, 125), shirt=(232, 224, 208), tie=(200, 72, 58),
    hat=(59, 47, 74), hat_band=(200, 72, 58), shoe=(27, 19, 32),
    gun=(60, 60, 68), gun_l=(120, 120, 132), flash=(255, 214, 90), flash_l=(255, 244, 190),
)
RIVAL = dict(P, suit=(92, 62, 40), suit_l=(122, 86, 58), hat=(34, 34, 40), hat_band=(232, 224, 208), tie=(70, 120, 90))

W, H = 36, 48

def rect(d, box, c):  # caixa inclusiva
    d.rectangle(box, fill=c)

def outline(img, c):
    px = img.load(); w, h = img.size
    mark = []
    for y in range(h):
        for x in range(w):
            if px[x, y][3] == 0:
                for dx, dy in ((1,0),(-1,0),(0,1),(0,-1)):
                    nx, ny = x+dx, y+dy
                    if 0 <= nx < w and 0 <= ny < h and px[nx, ny][3] != 0:
                        mark.append((x, y)); break
    for x, y in mark: px[x, y] = c + (255,)
    return img

def figure(pal, pose="idle", step=0):
    """Desenha o personagem virado para a direita. pose: idle|walk|crouch|shoot. step: 0..3 (caminhada)."""
    im = Image.new("RGBA", (W, H), (0, 0, 0, 0)); d = ImageDraw.Draw(im)
    bob = {0: 0, 1: -1, 2: 0, 3: -1}[step] if pose == "walk" else (1 if pose == "idle" and step % 2 else 0)
    top = 0 if pose != "crouch" else 10          # agachado desce o corpo
    y0 = top + bob
    # pernas
    if pose == "walk":
        swing = [(-3, 3), (-1, 1), (3, -3), (1, -1)][step]   # (perna de trás, perna da frente)
        lift = [(0, 1), (0, 0), (1, 0), (0, 0)][step]
    else:
        swing, lift = (0, 0), (0, 0)
    ly = 31 + y0
    legh = 13 if pose != "crouch" else 6
    # perna de trás
    rect(d, (11 + swing[0], ly, 14 + swing[0], ly + legh - lift[0]), pal["suit"])
    rect(d, (10 + swing[0], ly + legh - lift[0], 15 + swing[0], ly + legh + 2 - lift[0]), pal["shoe"])
    # perna da frente
    rect(d, (16 + swing[1], ly, 19 + swing[1], ly + legh - lift[1]), pal["suit_l"])
    rect(d, (16 + swing[1], ly + legh - lift[1], 22 + swing[1], ly + legh + 2 - lift[1]), pal["shoe"])
    # tronco
    ty = 17 + y0 + (4 if pose == "crouch" else 0)
    rect(d, (11, ty, 20, ty + 13 - (4 if pose == "crouch" else 0)), pal["suit"])
    rect(d, (14, ty, 17, ty + 8), pal["shirt"]); rect(d, (15, ty + 1, 16, ty + 7), pal["tie"])
    rect(d, (18, ty, 20, ty + 12 - (4 if pose == "crouch" else 0)), pal["suit_l"])
    # cabeça e chapéu
    hy = 8 + y0 + (6 if pose == "crouch" else 0)
    rect(d, (12, hy, 19, hy + 8), pal["skin"]); rect(d, (12, hy + 6, 19, hy + 8), pal["skin_d"])
    rect(d, (17, hy + 3, 18, hy + 3), pal["line"])                       # olho
    rect(d, (10, hy - 1, 22, hy), pal["hat"])                           # aba
    rect(d, (12, hy - 5, 20, hy - 1), pal["hat"]); rect(d, (12, hy - 2, 20, hy - 2), pal["hat_band"])
    # braço e arma
    ay = ty + 3
    if pose == "shoot":
        rect(d, (19, ay, 27, ay + 2), pal["skin"]); rect(d, (26, ay - 1, 31, ay + 2), pal["gun"]); rect(d, (27, ay - 1, 30, ay - 1), pal["gun_l"])
        rect(d, (32, ay - 2, 34, ay + 2), pal["flash"]); rect(d, (33, ay - 1, 34, ay + 1), pal["flash_l"])
    elif pose == "crouch":
        rect(d, (19, ay, 24, ay + 2), pal["skin"]); rect(d, (23, ay - 1, 27, ay + 2), pal["gun"])
    else:
        rect(d, (19, ay + 2, 23, ay + 4), pal["skin"]); rect(d, (22, ay + 1, 26, ay + 4), pal["gun"])
    return outline(im, pal["line"])

def sheet(pal, name):
    frames = [figure(pal, "idle", 0), figure(pal, "idle", 1)] + [figure(pal, "walk", i) for i in range(4)] \
        + [figure(pal, "crouch"), figure(pal, "shoot")]
    s = Image.new("RGBA", (W * len(frames), H), (0, 0, 0, 0))
    for i, f in enumerate(frames): s.paste(f, (i * W, 0))
    s.save(os.path.join(OUT, name)); return s

def crate():
    im = Image.new("RGBA", (32, 32), (0, 0, 0, 0)); d = ImageDraw.Draw(im)
    wood, wood_d, wood_l = (146, 98, 60), (104, 66, 40), (178, 128, 82)
    rect(d, (1, 1, 30, 30), wood)
    for y in (1, 11, 21):
        rect(d, (1, y, 30, y + 1), wood_l); rect(d, (1, y + 8, 30, y + 9), wood_d)
    rect(d, (1, 1, 4, 30), wood_d); rect(d, (27, 1, 30, 30), wood_d)           # ripas laterais
    for i in range(1, 30):                                                     # diagonais
        d.point((i, i), fill=wood_d); d.point((31 - i, i), fill=wood_d)
    for x, y in ((3, 3), (28, 3), (3, 28), (28, 28)): d.point((x, y), fill=(220, 210, 190))
    return outline(im, P["line"])

def counter():
    im = Image.new("RGBA", (64, 32), (0, 0, 0, 0)); d = ImageDraw.Draw(im)
    rect(d, (0, 2, 63, 7), (120, 82, 58)); rect(d, (0, 2, 63, 3), (170, 122, 86))        # tampo
    rect(d, (2, 8, 61, 30), (70, 44, 54))                                                  # frente
    for x in range(4, 60, 14): rect(d, (x, 11, x + 10, 27), (92, 58, 70)); rect(d, (x, 11, x + 10, 12), (120, 80, 94))
    return outline(im, P["line"])

def wall_tile():
    rnd = random.Random(7)
    im = Image.new("RGBA", (32, 32), (74, 52, 66, 255)); d = ImageDraw.Draw(im)
    for row in range(4):
        y = row * 8; off = 0 if row % 2 == 0 else 8
        for x in range(-16 + off, 32, 16):
            tone = rnd.choice(((92, 64, 76), (84, 58, 70), (100, 70, 82)))
            rect(d, (x + 1, y + 1, x + 14, y + 6), tone)
    return im

def skyline(wd=320, ht=96, seed=11):
    rnd = random.Random(seed)
    im = Image.new("RGBA", (wd, ht), (0, 0, 0, 0)); d = ImageDraw.Draw(im)
    x = 0
    while x < wd:
        bw = rnd.randint(18, 38); bh = rnd.randint(30, ht - 8)
        rect(d, (x, ht - bh, x + bw, ht), (36, 30, 52))
        for wy in range(ht - bh + 4, ht - 4, 8):
            for wx in range(x + 3, x + bw - 3, 6):
                if rnd.random() < 0.4: rect(d, (wx, wy, wx + 2, wy + 3), (232, 190, 96))
        x += bw + rnd.randint(0, 3)
    return im

def contact(sheets, props):
    scale = 4
    sw = max(s.width for s in sheets)
    tot_h = sum(s.height for s in sheets) + 40 + 32
    bg = Image.new("RGBA", (sw, 48 + 48 + 40 + 32 + 4), (150, 140, 160, 255))
    y = 0
    for s in sheets: bg.paste(s, (0, y), s); y += s.height
    x = 0
    for p in props: bg.paste(p, (x, y + 4), p); x += p.width + 8
    return bg.resize((bg.width * scale, bg.height * scale), Image.NEAREST)

if __name__ == "__main__":
    a = sheet(P, "heroi_sheet.png"); b = sheet(RIVAL, "rival_sheet.png")
    c = crate(); c.save(os.path.join(OUT, "caixote.png"))
    k = counter(); k.save(os.path.join(OUT, "balcao.png"))
    t = wall_tile(); t.save(os.path.join(OUT, "parede_tile.png"))
    s = skyline(); s.save(os.path.join(OUT, "skyline.png"))
    contact([a, b], [c, k, t]).save(os.path.join(OUT, "preview_4x.png"))
    skyline().resize((320 * 3, 96 * 3), Image.NEAREST).save(os.path.join(OUT, "skyline_preview_3x.png"))
    print("ok:", sorted(os.listdir(OUT)))
