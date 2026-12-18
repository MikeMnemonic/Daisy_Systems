"""build.py: makes the web site in site/ from content/, assets/, pictures/ and the archive's own pictures.

    python build.py            needs Pillow

Only site/ is uploaded. Readers write through the form on sheet 10, which FORM sends to Formspree.
"""
import html, os, re, shutil
from PIL import Image

AUTHOR = 'Mike Walden'                 # <- the name to show; empty: none is shown
FORM = 'https://formspree.io/f/mjyreggd'   # <- where the contact form goes; empty: no form
CONTACT = ''                           # <- an address or link to show as well; empty: none is shown
SITE_URL = 'https://mikemnemonic.github.io/Daisy_Systems/'                      # <- the public address, e.g. https://example.org/daisy/ (for link previews)

HERE = os.path.dirname(os.path.abspath(__file__))
ARCHIVE = os.path.normpath(os.path.join(HERE, '..', '..'))
OUT = os.path.join(HERE, 'site')
DRAWINGS = 'Atari_IC_Design/14_Tools_and_Decoded_Outputs/Decoded_Drawings/'
EMU = 'Daisy_Systems/Maestro_Emulator/emu/'
MANUAL = EMU + 'manual/images/'
Image.MAX_IMAGE_PIXELS = None

# page file, short name in the sheet list, full title
PAGES = [
    ('index', 'Start', 'Reviving the Daisy Logician'),
    ('1-unopenable', 'The files nobody could open', 'The files nobody could open'),
    ('2-format', 'Cracking the format', 'Cracking the drawing format'),
    ('3-symbols', 'The missing symbols', 'The missing symbols'),
    ('4-program', 'Reading the program', 'Reading the program itself'),
    ('5-emulator', 'A Logician in Python', 'A Logician in Python'),
    ('6-toolchain', 'The rest of the toolchain', 'The rest of the toolchain'),
    ('7-maestro', 'The Maestro prompt', 'The Maestro prompt'),
    ('8-dnix', "DNIX, Daisy's Unix", "DNIX, Daisy's own Unix"),
    ('9-corrections', 'Mistakes and open questions', 'Mistakes and open questions'),
    ('10-unexplored', 'What is left on the disks', 'What is left on the disks'),
    ('gallery', 'Drawing gallery', 'Drawing gallery'),
    ('about', 'About', 'About this project'),
]

# name on the site: (source, crop box or None, width or None)
PICTURES = {
    'ded_top_sheet.png': (MANUAL + '36_full_screen.png', (0, 228, 1620, 1284), None),
    'ded_window.png': (MANUAL + '00_live_window.png', (0, 0, 1259, 835), None),
    'dls_micro.png': (MANUAL + '31_dls_micro.png', (0, 0, 1760, 1030), None),
    'dtv_micro.png': (MANUAL + '41_dtv_micro.png', (0, 0, 1760, 1030), None),
    'dls_1983.png': (MANUAL + '42_dls_1983.png', (0, 0, 1760, 1140), None),
    'maestro.png': (MANUAL + '37_maestro_window.png', None, None),
    'tec.png': (MANUAL + '38_maestro_tec.png', None, None),
    'maestro_dls.png': (MANUAL + '40_maestro_dls.png', None, None),
    'dnix_shell.png': ('Daisy_Systems/DNIX_Emulator/shell_501.png', (0, 56, 880, 795), None),
    'ded_501.png': ('Daisy_Systems/DNIX_Emulator/ded_501.png', None, None),
    'amy_top_sheet.png': (DRAWINGS + 'rendered_AMY/AMY_1_1985-05-16.png', None, None),
    'die.jpg': ('Atari_IC_Design/14_Tools_and_Decoded_Outputs/Decoded_Layout/rendered_1984/die_view.png',
                (0, 0, 4000, 2865), 2000),
}

# the gallery: heading, note, [(drawing, caption)]
GALLERY = [
    ('AMY', 'The sound chip. The top sheet is dated 16 May 1985; the exponential converter was drawn in 1983 and 1984.', [
        ('rendered_AMY/AMY_1_1985-05-16', 'Top level: every block of the chip'),
        ('rendered_AMY/XROM_1', 'Exponential converter: block diagram'),
        ('rendered_AMY/XROM_2', 'Interpolation ROM and mantissa adder'),
        ('rendered_AMY/XROM_3', 'ROM array: 198 transistors, drawn by hand'),
        ('rendered_AMY/XROM_4', 'Octave shifter and output latches')]),
    ('MARIA', 'The graphics chip of the Atari 7800, drawn between December 1983 and January 1984.', [
        ('rendered_MARIA/MARIA_1', 'Top level'), ('rendered_MARIA/MARIA_CONTROL_1', 'Control'),
        ('rendered_MARIA/MARIA_SYNC_1', 'Horizontal timing'), ('rendered_MARIA/MARIA_SYNC_2', 'Vertical timing'),
        *((f'rendered_MARIA/MARIA_DMA_{n}', f'Display-list DMA, sheet {n} of 7') for n in range(1, 8)),
        *((f'rendered_MARIA/MARIA_LINBUF_{n}', f'Line buffer, sheet {n} of 4') for n in range(1, 5)),
        ('rendered_MARIA/MARIA_LINBUF_LINESEL_1', 'Line select'), ('rendered_MARIA/MARIA_LINBUF_JOG_1', 'JOG block')]),
    ('FREDDIE', 'The memory controller of the Atari XL and XE computers, 1983.', [
        *((f'rendered_FREDDIE/FREDDIE_{n}', f'Schematic, sheet {n} of 4') for n in range(1, 5)),
        ('rendered_FREDDIE/FREDDIE_TIMING', 'Timing diagram, drawn in a schematic editor')]),
    ('TIA-MARIA', 'An unreleased 1984 chip that was to combine MARIA with the TIA and the 6532.', [
        *((f'rendered_BOB/TIA_MARIA_{n}', f'Sheet {n} of 6') for n in range(1, 7)),
        ('rendered_BOB/TIMING_1', 'Timing generator')]),
]


def src(path):
    return os.path.join(ARCHIVE, *path.split('/'))


def size(name):
    with Image.open(os.path.join(OUT, 'img', name)) as i:
        return i.size


def pictures():
    for name, (path, box, width) in PICTURES.items():
        im = Image.open(src(path)).convert('RGB')
        if box:
            im = im.crop(box)
        if width:
            im = im.resize((width, im.height * width // im.width), Image.LANCZOS)
        if name.endswith('.jpg'):
            im.save(os.path.join(OUT, 'img', name), quality=82, optimize=True, progressive=True)
        else:
            im.quantize(128, dither=Image.Dither.NONE).save(os.path.join(OUT, 'img', name), optimize=True)
    for name in os.listdir(os.path.join(HERE, 'pictures')):
        shutil.copyfile(os.path.join(HERE, 'pictures', name), os.path.join(OUT, 'img', name))
    top = Image.open(os.path.join(OUT, 'img', 'ded_top_sheet.png')).convert('RGB')
    top.crop((0, 100, 1620, 950)).resize((1200, 630), Image.LANCZOS).save(os.path.join(OUT, 'img', 'card.png'), optimize=True)


def figure(m):
    """[[name.png | alternative text | caption | class]]"""
    name, alt, cap, *cls = [p.strip() for p in m[1].split('|')]
    w, h = size(name)
    c = (' ' + cls[0]) if cls else ''
    return (f'<figure class="plate{c}"><a href="img/{name}"><img src="img/{name}" width="{w}" height="{h}" '
            f'alt="{html.escape(alt)}" loading="lazy"></a><figcaption>{cap}</figcaption></figure>')


def gallery():
    out = []
    for head, note, items in GALLERY:
        out.append(f'<section><h2 id="{head.lower()}">{head}</h2><p>{note}</p><ul class="sheets">')
        for path, cap in items:
            base = os.path.basename(path)
            svg = open(src(DRAWINGS + path + '.svg'), encoding='utf-8').read()
            title = html.escape(f'{head}: {cap}')
            svg, n = re.subn(r'<title>.*?</title>', f'<title>{title}</title>', svg, count=1, flags=re.S)
            assert n == 1, path
            open(os.path.join(OUT, 'sheets', base + '.svg'), 'w', encoding='utf-8', newline='\n').write(svg)
            im = Image.open(src(DRAWINGS + path + '.png')).convert('L')
            im.thumbnail((560, 400), Image.LANCZOS)
            im.quantize(16).save(os.path.join(OUT, 'sheets', base + '.png'), optimize=True)
            out.append(f'<li><a class="sheet" href="sheets/{base}.svg" data-title="{title}"><img src="sheets/{base}.png" '
                       f'width="{im.width}" height="{im.height}" alt="{title}" loading="lazy"><span>{html.escape(cap)}</span></a></li>')
        out.append('</ul></section>')
    return '\n'.join(out)


def contact():
    """The sentence that tells readers where to write; nothing while FORM and CONTACT are empty."""
    if not CONTACT:
        return ' You can <a href="10-unexplored.html#contact">write to me here</a>.' if FORM else ''
    c = html.escape(CONTACT)
    href = c if c.startswith('http') else 'mailto:' + c
    return f' Contact: <a href="{href}">{c}</a>.'


def form():
    """The contact form: plain HTML that posts to FORM, so it works without scripts. Formspree mails each message to the
    owner of the form, and shows the sender a page of its own. _subject is the mail's subject; _gotcha is a trap for
    robots: people don't see the field, and Formspree drops messages that have it filled in."""
    if not FORM:
        return ''
    return f'''<form class="contact" id="contact" action="{html.escape(FORM)}" method="POST">
<h2>Write to me</h2>
<input type="hidden" name="_subject" value="Reviving the Daisy Logician: a message from the site">
<p class="trap" aria-hidden="true"><label>Leave this empty <input type="text" name="_gotcha" tabindex="-1" autocomplete="off"></label></p>
<p><label for="c-name">Your name <small>(optional)</small></label>
<input type="text" id="c-name" name="name" autocomplete="name"></p>
<p><label for="c-email">Your email address</label>
<input type="email" id="c-email" name="email" autocomplete="email" required></p>
<p><label for="c-about">What is it about?</label>
<select id="c-about" name="about">
<option>Disks, tapes or drawings I have</option>
<option>A Logician, a manual or photographs</option>
<option>Memories of using or building Daisy systems</option>
<option>A mistake on this site</option>
<option>Rights in something shown here</option>
<option>Something else</option>
</select></p>
<p><label for="c-message">Your message</label>
<textarea id="c-message" name="message" rows="8" required></textarea></p>
<p><button type="submit">Send</button></p>
<p class="small">The message reaches me by email through <a href="https://formspree.io/legal/privacy-policy">Formspree</a>, a form service. I use your address only to answer you.</p>
</form>'''


def page(k):
    name, short, title = PAGES[k]
    text = open(os.path.join(HERE, 'content', name + '.html'), encoding='utf-8').read()
    desc, text = text.split('\n', 1)
    if '{{GALLERY}}' in text:
        text = text.replace('{{GALLERY}}', gallery())
    text = text.replace('{{AUTHOR}}', html.escape(AUTHOR or 'the author')).replace('{{CONTACT}}', contact()).replace('{{FORM}}', form())
    text = re.sub(r'\[\[(.*?)\]\]', figure, text, flags=re.S)
    nav = ''.join(f'<li><a href="{n}.html"{" aria-current=page" if j == k else ""}><b>{j if n[0].isdigit() else ""}</b>{s}</a></li>'
                  for j, (n, s, _) in enumerate(PAGES))
    prev = f'<a rel="prev" href="{PAGES[k-1][0]}.html"><small>Previous sheet</small>{PAGES[k-1][1]}</a>' if k else '<span></span>'
    nxt = f'<a rel="next" href="{PAGES[k+1][0]}.html"><small>Next sheet</small>{PAGES[k+1][1]}</a>' if k + 1 < len(PAGES) else '<span></span>'
    full = title if k == 0 else f'{title} · Reviving the Daisy Logician'
    card = SITE_URL + 'img/card.png'
    return f'''<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{full}</title>
<meta name="description" content="{html.escape(desc)}">
<meta property="og:title" content="{title}">
<meta property="og:description" content="{html.escape(desc)}">
<meta property="og:image" content="{card}">
<meta name="twitter:card" content="summary_large_image">
<link rel="icon" href="assets/icon.svg">
<link rel="stylesheet" href="assets/style.css">
<script src="assets/site.js" defer></script>
</head>
<body class="{'home' if k == 0 else 'chapter'}">
<a class="skip" href="#main">Skip to the text</a>
<div class="sheetframe">
<nav class="index" aria-label="Sheets"><details open><summary>Sheets</summary><ol>{nav}</ol></details></nav>
<main id="main">
{text}
</main>
<footer>
<div class="turn">{prev}{nxt}</div>
<div class="titleblock">
<div class="notes"><small>Notes</small>Drawings © Atari. Workstation software © Daisy Systems. Shown for historical interest;
rights remain with their present owners. <a href="about.html#copyright">More</a></div>
{f'<div><small>Author</small>{html.escape(AUTHOR)}</div>' if AUTHOR else ''}
<div><small>Sheet</small>{k + 1} of {len(PAGES)}</div>
</div>
</footer>
</div>
</body>
</html>
'''


def main():
    shutil.rmtree(OUT, ignore_errors=True)
    for d in ('img', 'sheets', 'assets', 'film'):
        os.makedirs(os.path.join(OUT, d))
    for f in os.listdir(os.path.join(HERE, 'assets')):
        shutil.copyfile(os.path.join(HERE, 'assets', f), os.path.join(OUT, 'assets', f))
    shutil.copyfile(src(EMU + 'videos/ls290_drawing.mp4'), os.path.join(OUT, 'film', 'ded_drawing.mp4'))
    pictures()
    for k in range(len(PAGES)):
        with open(os.path.join(OUT, PAGES[k][0] + '.html'), 'w', encoding='utf-8', newline='\n') as f:
            f.write(page(k))
    total = sum(os.path.getsize(os.path.join(r, f)) for r, _, fs in os.walk(OUT) for f in fs)
    if not AUTHOR or not (FORM or CONTACT):
        print('Not ready to publish: set AUTHOR, and FORM or CONTACT (see the top of build.py)')
    print(f'{len(PAGES)} pages, {total / 1e6:.1f} MB in {OUT}')


if __name__ == '__main__':
    main()
