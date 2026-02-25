---
layout: post
title: "Link Icons Demonstration"
date: 2026-01-06
categories: demo
---

This post demonstrates the comprehensive link icon system integrated into the Tufte-Jekyll theme, inspired by [Gwern.net's design](https://gwern.net/design).

## Link Classification System

Links are automatically classified and marked with visual indicators based on their type and destination. Icons are always visible and become more opaque on hover.

### File Type Links

The system recognizes common file extensions:

- [Sample PDF Document](/assets/sample.pdf)
- [Word Document](/assets/sample.docx)
- [Excel Spreadsheet](/assets/data.xlsx)
- [Image File](/assets/img/photo.jpg)
- [Video File](/assets/video.mp4)
- [ZIP Archive](/assets/archive.zip)

### Academic & Research Sources

Links to academic sources get special treatment:

- [Wikipedia article on Typography](https://en.wikipedia.org/wiki/Typography)
- [arXiv preprint server](https://arxiv.org/)
- [Internet Archive](https://archive.org/)
- [PubMed research database](https://pubmed.ncbi.nlm.nih.gov/)
- [Google Scholar](https://scholar.google.com/)

### Technology & Code

Developer resources are clearly marked:

- [GitHub repository](https://github.com/)
- [Stack Overflow](https://stackoverflow.com/)
- [Medium article](https://medium.com/)

### External Links

Any external link that doesn't match special categories gets a generic external link indicator:

- [Example external site](https://example.com/)
- [Another external link](https://www.random-website.com/)

### Internal Links

Internal links (like [this link to the homepage](/) or [the sparklines demo](/articles/26/sparklines-demo)) don't get icons, maintaining clean navigation.

## Design Philosophy

Following Gwern's hierarchy principle: **file type < domain < organization**. This means:

1. A PDF gets a PDF icon (highest information value)
2. A link to Wikipedia gets the Wikipedia icon (domain-specific)
3. A generic external link gets the external link icon (lowest specificity)

## Visual Behavior

- **Always visible**: All link icons are displayed by default
- **Hover enhancement**: Icons become more opaque when hovering
- **Smooth transitions**: Icons fade gracefully on hover
- **Print-friendly**: Icons are hidden when printing
- **Accessible**: Screen readers ignore the decorative icons

## Examples in Context

In academic writing, you might cite a [research paper (PDF)](#), reference a [Wikipedia article](https://en.wikipedia.org/wiki/Edward_Tufte), link to [code on GitHub](https://github.com/), or point to an [archived version](https://archive.org/) of a webpage.

The visual indicators help readers quickly assess what kind of content they'll find before clicking.

## Customization

To disable link icons on specific links, add the `data-no-link-icon` attribute:

```html
<a href="https://example.com" data-no-link-icon>No icon here</a>
```

## Technical Implementation

The system uses:
- **JavaScript** to classify links based on URLs
- **CSS** with data attributes to display appropriate icons
- **SVG sprites** for crisp, scalable icons
- **YAML database** for easy addition of new domains

All processing happens client-side with minimal performance impact.
