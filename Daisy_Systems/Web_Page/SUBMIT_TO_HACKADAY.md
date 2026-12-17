# Publishing the page and telling Hackaday

Hackaday writes its own short article and links to a public page. So the page goes online first, then you send a tip.
Your own introduction is separate from this site and is not mentioned in it.

## 1. Before it goes online

1. In `build.py`, set these lines:
   - `FORM` is already set to your Formspree form. Page 10 asks people with Daisy disks to write to you, and this form is
     how they do it. Formspree mails you each message; your address is not on the site.
   - `CONTACT` can stay empty. An email address or web link set here is shown on the About page instead of a link to the form.
   - `SITE_URL`: the public address, ending in `/`. It makes the picture appear when somebody shares the link.
   - `AUTHOR` is already set to Mike Walden.
2. Run `python build.py` (needs Pillow). It rewrites `site/`.
3. Open `site/index.html` and read every page once. They are written as you, in the first person.

## 2. Put it online

Upload the contents of `site/` (about 20 MB, half of it the film) and nothing else. Any host of plain files will do.
Two free ones:

- **GitHub Pages:** make a public repository, upload the contents of `site/`, then choose Settings, Pages, and the branch.
- **Netlify Drop** (app.netlify.com/drop): drag the `site` folder onto the page.

Open the public address on a phone and on a computer, and play the film, before sending the tip.

**Send yourself a message through the form on page 10** from the public address, and check that it arrives. Formspree may
ask you to confirm the form first. Check also how many messages a month your Formspree plan allows: a Hackaday article can
bring many readers.

The drawings are Atari's and the software Daisy's. The page says so and offers to take things down, but that is not
permission. Whether to publish them is your decision.

## 3. Send the tip

Form: https://hackaday.com/submit-a-tip/

Their advice (https://hackaday.com/2021/04/27/how-best-to-get-your-project-on-hackaday) is to have one good picture and to
say what it is, why you did it and how.

**Title**

> Reviving a 1985 Daisy Logician to read Atari's lost sound chip schematics

**Text**

> Atari's AMY was a 64-oscillator sound chip that never shipped. Some of its schematics survive, but in the format of a
> Daisy Logician, a 1980s CAD workstation, and I found nothing that could open them.
>
> I worked out the format from the bytes, then took apart Daisy's own schematic editor from floppy images on bitsavers.
> The editor now runs in an emulator: Unicorn for the CPU, and Python in place of the operating system. So do the
> netlist tools, the logic simulator and the Maestro command shell. One simulation matches, row for row, the results
> file Daisy left on the floppy.
>
> The story, with the mistakes, a film of the editor drawing a schematic, and zoomable drawings of AMY, MARIA and FREDDIE:
> (your address)
>
> I am also looking for Daisy disks and drawings. The shell of Daisy's Unix-like DNIX now runs too, but some of its
> floppies are missing. If any of your readers used one of these machines, I would love to hear from them.

**Picture:** `site/img/ded_top_sheet.png`, the AMY top sheet in Daisy's editor.

## 4. What readers will probably ask

- **"Where is the source?"** The site offers no downloads. If you want to publish the decoder and the emulator, do it
  without Daisy's programs and Atari's files, and link to bitsavers for the floppies.
- **"How did you do it, and what tools did you use?"** The site names Unicorn, Capstone and Ghidra. Have an answer ready
  for anything else you are asked about.
- **"Does it boot?"** No. The shell and the programs are Daisy's code; the kernel underneath is Python. Page 7 says so.

If Hackaday does not pick it up, https://hackaday.io hosts project pages that anyone can create.
