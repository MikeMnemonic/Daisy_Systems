# Proposed update to the Wikipedia article "Daisy Systems"

Drafted 21 November 2026 for https://en.wikipedia.org/wiki/Daisy_Systems. The wikitext below is ready to paste. Every
new sentence cites a published source that a Wikipedia reader can check, and all of those sources were read for
this draft (see "Sources checked").

## How to submit it

1. Post the note in "Talk-page message" on the article's talk page, with the draft, and wait a few days for
   comments. Editing the article directly is also allowed, but the talk page lets other editors check the sources
   first.
2. Then replace the article's **Software** section with the **Products** and **Software** sections below, and add the
   two sentences marked for **History**.
3. In the edit summary, write: `Add products, platforms and figures, citing Daisy literature, HP 1989 report, Sandia
   1989 report, EE Journal 2024`.

## What it deliberately leaves out

- **Nothing from our own reverse engineering of DED.** Wikipedia does not accept original research (WP:NOR):
  - not the PL/M-86 code, the colour table, the character-cell display or the screen manager;
  - not the finding that DED 4.05.10 ran on a mailbox-based operating system before DNIX.

  These could be cited only once a reliable source independent of us has published them. A post on our own
  site or repository counts as self-published (WP:SPS) and would not be enough for claims about Daisy.
- **"MAESTRO" as the name of the first Logician operating system.** The only source found is a former Daisy
  engineer's résumé on his own website (cohensw.com, "Design Automation Resume"): "the DAISY Logician (an 8086,
  80286, or 80386 based engineering workstation) with MAESTRO and DAISY-DNIX operating systems; languages used
  were PL/M-86, C, and Metaware PASCAL". It agrees with what the code shows, but a self-published résumé is weak
  for a claim about a third party. It is offered as an optional, attributed sentence below. Better: find MAESTRO
  in a Daisy manual or in the trade press (Electronics, EDN, Computerworld, InfoWorld, 1982–86) and cite that.
- **The sources disagree in three places.** The draft attributes each figure to its source rather than choosing
  between them.
  - **Founding year.** The HP report says 1980. The article says January 1981. Leibson says "1980 or 1981".
  - **1985 revenue.** The HP report's text says "more than $122 million", but its Dataquest table says $134.0
    million.
  - **Operating system of the Logician 386.** The HP report lists SunOS. The Sandia report used one running DNIX
    5.02A.

## Proposed wikitext

### History: add after the paragraph that ends "...known as DAZIX."

```wikitext
Daisy's founders Aryeh Finegold and David Stamm were both former [[Intel]] engineers.<ref name="hp89" /><ref name="leibson" /> According to [[Dataquest]] figures quoted by [[Hewlett-Packard]] in 1989, Daisy's revenue rose from $28.4 million in 1983 to $134.0 million in 1985, then fell to $96.6 million in 1986, and the company had shipped 5,258 workstations by the end of 1987.<ref name="hp89" />
```

### Products: new section, placed before "Software"

```wikitext
== Products ==
Daisy's main product was the '''Logician''', a desktop engineering workstation. Daisy's brochure said it put "the power of a 1 MIPS-class computer on the desktop" of each design engineer, at "an investment as low as $25,000 per engineer".<ref name="brochure" /> Workstations could be linked by [[Ethernet]] into what Daisy called the Daisy Engineering Environment, sharing a hierarchical design database.<ref name="brochure" /> The Logician software included the Daisy Interactive Logic Simulator, Daisy SPICE Circuit Simulator, Daisy Virtual Logic Analyzer, Daisy Timing Verifier and Daisy Modeling System.<ref name="brochure" /> The '''Gatemaster''', built on the Logician, added [[gate array]] design: conversion of conventional logic to gate-array logic, and interactive placement and routing.<ref name="brochure" />

By 1984 the range also included:<ref name="ad1984" />
* the '''Personal Logician''', which combined Daisy's graphics and design-entry hardware with an [[IBM Personal Computer]], from $17,000 (or $12,000 to upgrade an existing [[IBM Personal Computer XT|PC/XT]]);
* the '''MegaLogician''' simulation accelerator, with the PMX (Physical Modeling Extension) for including physical devices in a simulation;
* the '''Chipmaster''' mask-layout system.

Later products included the '''Logician 386''' and '''Personal Logician 386''', based on the [[Intel 80386]]; the '''GigaLogician''' accelerator; Daisy's schematic editor '''ACE''' ("advanced drawing editor"); the Daisy Logic Simulator (DLS); and the Advansys package for the [[Sun386i|Sun 386i]].<ref name="hp89" /><ref name="everts" />
```

### Software: replace the first paragraph of the existing section

Current text: "Daisy applications ran on the Daisy-DNIX operating system, a Unix-like operating system running on Intel
80286 and later processors."

```wikitext
Until 1988 Daisy's applications ran on its own workstations and operating systems rather than on standard platforms.<ref name="hp89" /> Later Logicians ran [[DNIX|Daisy-DNIX]], a [[Unix-like]] operating system; a 1989 [[Sandia National Laboratories]] study used Daisy's tools on a Logician 386 and a MegaLogician running DNIX 5.02A.<ref name="everts" /> In 1988 Daisy moved its applications to standard platforms, choosing the Sun 386i running [[SunOS]], with the [[X Window System]] and [[Internet protocol suite|TCP/IP]] networking.<ref name="hp89" />
```

Optional, if the editors accept the résumé as a source (it should stay attributed, not stated as fact):

```wikitext
A former Daisy software engineer describes the Logician as "an 8086, 80286, or 80386 based engineering workstation" running the MAESTRO and DAISY-DNIX operating systems, with software written in [[PL/M]]-86, C and Pascal.<ref name="cohen" />
```

### References: add these definitions where each name is first used, or in the reference list

```wikitext
<ref name="brochure">{{cite web |title=The Daisy LOGICIAN Engineering Workstation; Daisy GATEMASTER Gate Array Development System |publisher=Daisy Systems Corporation |date=c. 1983 |type=Sales brochure |url=http://bitsavers.org/pdf/daisy/brochures/Daisy_Logician_and_Gatemaster_Brochure.pdf |via=bitsavers.org |access-date=2026-11-21}}</ref>

<ref name="ad1984">{{cite web |title=Four reasons why the Personal LOGICIAN is the ideal personal CAE workstation |publisher=Daisy Systems Corporation |year=1984 |type=Advertisement |url=http://bitsavers.org/pdf/daisy/brochures/daisy_ad_1984.pdf |via=bitsavers.org |access-date=2026-11-21}}</ref>

<ref name="hp89">{{cite report |title=Daisy/Cadnetix vs HP EE DesignCenter: Competitive Report |publisher=[[Hewlett-Packard]] |date=April 1989 |pages=5, 9, 12, 15, 22 |url=https://www.bitsavers.org/pdf/hp/9000_hpux/egs/sales/Daisy_Cadnetix_vs_HP_Design_Center_Competitive_Report_Apr89.pdf |via=bitsavers.org |access-date=2026-11-21}}</ref>

<ref name="everts">{{cite report |last=Everts |first=J. |title=CAE (computer-aided engineering) tools' limitations case study: An SSI (small scale integrated) design to an ASIC (application specific integrated circuit) |publisher=[[Sandia National Laboratories]] |year=1989 |id=SAND-89-2712; CONF-900146-1 |osti=5280675 |url=https://www.osti.gov/biblio/5280675 |access-date=2026-11-21}}</ref>

<ref name="leibson">{{cite web |last=Leibson |first=Steven |title=A Brief and Personal History of EDA, Part 3: Daisy, Valid, and Mentor Graphics – the CAE Era |work=EE Journal |date=8 April 2024 |url=https://www.eejournal.com/article/a-brief-and-personal-history-of-eda-part-3-daisy-valid-and-mentor-graphics-the-cae-era/ |access-date=2026-11-21}}</ref>

<ref name="cohen">{{cite web |last=Cohen |first=Howard J. |title=Design Automation Resume |publisher=Cohen Software Consulting |url=http://www.cohensw.com/EDA_res.html |access-date=2026-11-21}}</ref>
```

The page numbers in `hp89` are the PDF's page numbers.

## Talk-page message

```wikitext
== Proposed additions: products, platforms, figures ==
I'd like to add a Products section and expand Software and History, citing:
* Daisy's own c. 1983 Logician/Gatemaster brochure and 1984 Personal Logician advertisement (both on bitsavers.org; used only for the company's own product descriptions and prices, per [[WP:ABOUTSELF]]);
* Hewlett-Packard's April 1989 competitive report on Daisy/Cadnetix, which quotes Dataquest revenue and shipment figures;
* a 1989 Sandia National Laboratories report (OSTI 5280675) on Daisy tools running DNIX 5.02A;
* Steven Leibson's 2024 EE Journal history.
The draft is below. Where sources disagree (founding year 1980 vs 1981; 1985 revenue $122M vs $134M), it attributes each figure rather than choosing. Comments welcome before I edit. ~~~~
```

## Sources checked

| Source | What it supports | Exact wording relied on |
|---|---|---|
| Daisy brochure, c. 1983 (bitsavers, page 2) | 1 MIPS, price, Ethernet, tool names, Gatemaster | "puts the power of a 1 MIPS-class computer on the desktop of each design engineer"; "With an investment as low as $25,000 per engineer"; "an expandable system of Ethernet-linked engineering workstations"; "the Daisy Interactive Logic Simulator, Daisy SPICE Circuit Simulator, Daisy Virtual Logic Analyzer, Daisy Timing Verifier, and Daisy Modeling System"; Gatemaster "adds software for conversion of conventional logic to gate array logic, for interactive placement and routing" |
| Daisy advertisement, 1984 (bitsavers, pages 1–3) | Personal Logician, prices, MegaLogician/PMX, Chipmaster | "Integration of Daisy CAE technology and the IBM personal computer"; "You can start with a single $17,000 system. (You can even upgrade your existing PC/XT for $12,000.)"; "The PMX (Physical Modeling Extension)"; "CHIPMASTER: Next-generation mask layout" |
| HP competitive report, April 1989 (bitsavers) | founders, 1988 move to Sun 386i, Dataquest tables, product names, ACE | p. 5: "founded in 1980 by Aryeh Finegold and David Stamm, both former Intel engineers"; "It was only in 1988 that Daisy finally made the transition to standard operating systems on standard platforms. Daisy chose the Sun 386i platform"; "primarily the SunOS version of UNIX with graphics users accessing applications via the X Windows system and networking via TCP/IP, NFS, and Ethernet". p. 9: Table 1, total shipped to date 5,258 (1987), source Dataquest July 1988. p. 12: Table 3, total revenues 28.4 / 81.5 / 134.0 / 96.6 / 103.5 ($M, 1983–87). p. 15: "Logician 386 with Intel 80386 microprocessor"; "ACE - advanced drawing editor"; "GigaLogician". p. 22: "ACE, Daisy's schematic editor" |
| Everts, Sandia, 1989 (OSTI 5280675, abstract) | DNIX 5.02A on Logician 386 | "the Daisy Systems suite of digital design tools (on a Logician 386 and a PKK386 MegaLogician, running DNIX 5.02A)" |
| Leibson, EE Journal, 2024 | founders were Intel engineers | "Two Intel engineers, Aryeh Finegold and David Stamm, founded Daisy Systems in 1980 or 1981" |
| Cohen résumé (self-published) | optional MAESTRO sentence only | quoted in full above |
