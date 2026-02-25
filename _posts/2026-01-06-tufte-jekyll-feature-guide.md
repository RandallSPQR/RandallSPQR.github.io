---
layout: post
title: "Tufte-Jekyll Feature Guide"
date: 2026-01-06
categories: guide reference
subtitle: "Complete reference for writing posts with all available features"
---

<p class="dropcap">This guide provides a complete reference for creating posts in your Tufte-Jekyll site. It covers both the required basic structure and all the enhanced features available to you.</p>

## Basic Post Structure

Every post **must** have proper YAML frontmatter at the top:

```yaml
---
layout: post
title: "Your Post Title"
date: 2026-01-06
categories: category1 category2
subtitle: "Optional subtitle"
---
```

### Required Fields

- `layout: post` - Always use this layout for blog posts
- `title:` - Your post title (use quotes if it contains special characters)
- `date:` - Format: YYYY-MM-DD

### Optional Fields

- `categories:` - Space-separated categories (e.g., `philosophy design`)
- `subtitle:` - Appears below the title

### Basic Writing

After the frontmatter, write in standard Markdown:

**Syntax:**
```markdown
## Headers

Use `##` for main sections, `###` for subsections.

**Bold text** and _italic text_ work as expected.

[Links work normally](https://example.com)

> Blockquotes for longer quotations
```

**Renders as:**

**Bold text** and _italic text_ work as expected. [Links work normally](https://example.com).

> Blockquotes have a subtle left border and are styled for longer quotations or attributed text.

---

## Enhanced Features

Below are all the special features available in your Tufte-Jekyll site, organized by category.

## Typography Enhancements

### Dropcaps

Add a decorative first letter to important paragraphs:

**Syntax:**
```html
<p class="dropcap">Your first paragraph with a decorative capital letter that draws the eye.</p>
```

**Renders as:**

<p class="dropcap">Your first paragraph with a decorative capital letter that draws the eye and signals the start of important content. Notice how the first letter is enlarged and colored with the accent color.</p>

**When to use:** Opening paragraphs, major section starts, important transitions.

**Alternative style:**

**Syntax:**
```html
<p class="dropcap-simple">Alternative dropcap with simpler styling.</p>
```

**Renders as:**

<p class="dropcap-simple">Alternative dropcap with simpler styling provides a more restrained decorative approach while still drawing attention to paragraph beginnings.</p>

### Emphasis Hierarchy

Four levels of emphasis for different purposes:

**Syntax:**
```html
<!-- Level 1: Bold (strongest emphasis) -->
<span class="emphasis-1">Primary emphasis</span>

<!-- Level 2: Small caps (technical terms, moderate emphasis) -->
<span class="emphasis-2">Technical Term</span>

<!-- Level 3: Italic (subtle emphasis) -->
<span class="emphasis-3">subtle point</span>

<!-- Level 4: Accent underline (special highlighting) -->
<span class="emphasis-4">key concept</span>
```

**Renders as:**

Compare the four levels: <span class="emphasis-1">Level 1 is bold and strong</span>, <span class="emphasis-2">Level 2 Uses Small Caps</span>, <span class="emphasis-3">Level 3 is italic and subtle</span>, and <span class="emphasis-4">Level 4 has an accent underline</span>.

**When to use:**
- Level 1: Most important points, key takeaways
- Level 2: Technical terms, proper names, concepts being defined
- Level 3: Subtle emphasis, foreign words, internal thoughts
- Level 4: Critical warnings, unique insights, "aha" moments

### Smallcaps and Acronyms

Proper smallcaps improve readability:

**Syntax:**
```html
<!-- General smallcaps -->
<span class="smallcaps">Small Caps Text</span>

<!-- Specifically for acronyms -->
<span class="acronym">HTML</span>, <span class="acronym">CSS</span>, <span class="acronym">API</span>
```

**Renders as:**

General smallcaps: <span class="smallcaps">This Text Uses Smallcaps Styling</span>

For acronyms: The <span class="acronym">W3C</span> recommends using <span class="acronym">HTML</span> and <span class="acronym">CSS</span> for web development, along with <span class="acronym">API</span> integrations.

**When to use:** Multi-letter acronyms (HTML, CSS, W3C), technical abbreviations, stylistic emphasis.

---

## Tufte-Specific Features

### Sidenotes

Sidenotes are the signature Tufte feature - marginal notes that don't interrupt reading flow:

**Syntax:**
```liquid
Main text here{% raw %}{% sidenote 'sn-id' 'This appears in the margin as a sidenote.' %}{% endraw %} continues here.
```

**Renders as:**

This is the main text flow that continues without interruption{% sidenote 'guide-sn-1' 'This note appears in the right margin with a superscript number. On mobile devices, it becomes a toggleable footnote.' %} and readers can follow the primary argument while having access to additional context in the margin.

**Rules:**
- Each sidenote needs a **unique ID** (e.g., `'sn-1'`, `'sn-intro'`, `'sn-conclusion'`)
- Use single quotes for the ID
- Use single quotes for the content (escape internal quotes with `\'`)
- IDs must be unique across the entire post

**When to use:**
- Tangential information
- Citations and references
- Asides and commentary
- Additional context that would interrupt main flow

### Margin Notes

Like sidenotes but without a number:

**Syntax:**
```liquid
{% raw %}{% marginnote 'mn-id' 'This appears in the margin without a number.' %}{% endraw %}
```

**Renders as:**

{% marginnote 'guide-mn-1' 'Notice: no superscript number, just a marginal note appearing alongside the text.' %}Margin notes appear alongside text without any numbering system, making them ideal for parallel commentary or visual annotations.

**When to use:**
- Visual cues or icons
- Short asides
- Parallel commentary

### Margin Figures

Images that appear in the margin:

**Syntax:**
```liquid
{% raw %}{% marginfigure 'mf-id' '/assets/img/diagram.png' 'Caption for the diagram' %}{% endraw %}
```

**Renders as:** _(See the demo posts for visual examples of margin figures)_

**Rules:**
- Unique ID required
- Image path should start with `/assets/img/`
- Images should be relatively small (work well in margin)

**When to use:**
- Diagrams that complement text
- Small charts or graphs
- Icons or symbols
- Portraits or headshots

### Full-Width Figures

Large images that span the full content width:

**Syntax:**
```liquid
{% raw %}{% fullwidth 'assets/img/wide-image.jpg' 'Caption for full-width image' %}{% endraw %}
```

**Renders as:** _(See the demo posts for visual examples of full-width figures)_

**When to use:**
- Panoramic images
- Wide charts or graphs
- Screenshots
- Any image that needs maximum detail

---

## Progressive Disclosure

### Collapsible Sections

Hide lengthy content that readers can expand on demand:

**Syntax:**
```liquid
{% raw %}{% collapse "Section Title" %}
Content that can be quite long...
Can include multiple paragraphs, lists, code blocks, etc.
{% endcollapse %}{% endraw %}
```

**Renders as:**

{% collapse "Example Collapsible Section" %}
This content is hidden by default and can be expanded by clicking the triangle icon.

Collapsible sections can contain:
- Multiple paragraphs
- Lists and formatted text
- Code blocks
- Any markdown content

They're perfect for hiding implementation details, tangential discussions, or optional background information that would otherwise interrupt the main narrative flow.
{% endcollapse %}

**When to use:**
- Technical implementation details
- Long tangents or digressions
- Optional deep dives
- Background information
- Appendix-style content

**Best practices:**
- Use descriptive titles ("Technical Implementation" not "Details")
- Don't nest critical information too deep
- Always expanded on mobile devices

---

## Visual Elements

### Pull Quotes

Highlight important excerpts:

**Syntax:**
```html
<div class="pullquote">
Effective typography creates invisible architecture that guides the reader's eye.
</div>
```

**Renders as:**

<div class="pullquote">
Effective typography creates invisible architecture that guides the reader's eye through complex information hierarchies without conscious awareness.
</div>

**When to use:**
- Key insights worth highlighting
- Memorable quotes
- Thesis statements
- Important conclusions

### Reading Notes

Highlighted notes for reader guidance:

**Syntax:**
```html
<div class="reading-note">
💡 <strong>Reading Note:</strong> This section requires understanding of the previous concept. Review "Basic Concepts" if needed.
</div>
```

**Renders as:**

<div class="reading-note">
💡 <strong>Reading Note:</strong> This section requires understanding of the previous concept. Review "Basic Concepts" if needed.
</div>

**When to use:**
- Prerequisites or dependencies
- Navigation hints
- Clarifications
- Meta-commentary about the text

### Highlighting

Inline text highlighting:

**Syntax:**
```html
This is <mark>highlighted text</mark> in the paragraph.
```

**Renders as:**

This is a sentence with <mark>highlighted text</mark> that draws the eye to specific terms or phrases within the flowing paragraph.

**When to use:** Drawing attention to specific terms, emphasizing key phrases inline.

### Keyboard Shortcuts

Styled keyboard input:

**Syntax:**
```html
Press <kbd>Cmd+K</kbd> to open the command palette.
```

**Renders as:**

Press <kbd>Cmd+K</kbd> to open the command palette, or use <kbd>Alt+T</kbd> to toggle the color theme.

**When to use:** Documenting keyboard shortcuts, command-line inputs, hotkeys.

---

## Data Visualization

### Sparklines

Inline data visualizations:

**Syntax:**
```liquid
Sales over 7 days {% raw %}{% sparkline 'bar' '14,19,7,9,18,20,17' 'width:200' 'height:50' 'colors:#DA6D2D,#4A644D' %}{% endraw %}
```

**Parameters:**
1. Type: `'bar'`, `'line'`, `'pie'`, or `'stacked'`
2. Data: Comma-separated numbers as string
3. Width: `'width:200'` (pixels)
4. Height: `'height:50'` (pixels)
5. Colors: `'colors:#DA6D2D,#4A644D'` (optional, comma-separated hex codes)

**Renders as:**

Bar chart showing weekly sales {% sparkline 'bar' '14,19,7,9,18,20,17' 'width:200' 'height:50' 'colors:#DA6D2D,#4A644D' %} trending upward.

Line chart of growth over six months {% sparkline 'line' '10,12,8,14,16,13' 'width:200' 'height:50' 'colors:#DA6D2D' %} with fluctuations.

Pie chart of market share {% sparkline 'pie' '30,25,20,25' 'width:80' 'height:80' 'colors:#1D2716,#4A644D,#DA6D2D,#E9E9E5' %} distribution.

**When to use:**
- Inline data trends
- Quick visual comparisons
- Embedding simple metrics in prose
- Performance indicators

---

## Code and Technical Content

### Inline Code

Use backticks for inline code:

**Syntax:**
```markdown
The `const theme = 'forest'` variable controls the color scheme.
```

**Renders as:**

The `const theme = 'forest'` variable controls the color scheme and the `applyTheme()` function applies it to the document.

### Code Blocks

Use triple backticks with language identifier:

**Syntax:**
````markdown
```javascript
function calculateTotal(items) {
  return items.reduce((sum, item) => sum + item.price, 0);
}
```
````

**Renders as:**

```javascript
function calculateTotal(items) {
  return items.reduce((sum, item) => sum + item.price, 0);
}
```

**Supported languages:** javascript, python, ruby, css, html, bash, etc.

---

## Embeds (YouTube, Tweets, Substack)

Embed external content with consistent styling.

### YouTube Videos

**Syntax:**
```liquid
{% raw %}{% youtube dQw4w9WgXcQ %}{% endraw %}
```

Displays a responsive 16:9 video player.

**Full-width option:**
```liquid
{% raw %}{% youtube dQw4w9WgXcQ 'fullwidth' %}{% endraw %}
```

**Note:** Use the video ID from the URL: `youtube.com/watch?v=VIDEO_ID`

### Twitter/X Posts

**Syntax:**
```liquid
{% raw %}{% tweet https://twitter.com/username/status/1234567890 %}{% endraw %}
```

**Margin placement (like a sidenote):**
```liquid
{% raw %}{% tweet https://twitter.com/username/status/1234567890 'margin' %}{% endraw %}
```

**Note:** Works with both twitter.com and x.com URLs. The Twitter widget sometimes has loading issues - if tweets don't render, try refreshing the page or checking your browser console.

### Substack Posts

**Note:** Substack blocks iframe embeds for security, so this creates a styled link card instead.

**Syntax:**
```liquid
{% raw %}{% substack https://example.substack.com/p/post-slug %}{% endraw %}
```

**With custom title:**
```liquid
{% raw %}{% substack https://example.substack.com/p/post-slug 'Custom Article Title' %}{% endraw %}
```

### Generic iFrame

For other embeddable content:

**Syntax:**
```liquid
{% raw %}{% iframe https://example.com/embed %}{% endraw %}
```

**Custom height:**
```liquid
{% raw %}{% iframe https://example.com/embed 'height:600' %}{% endraw %}
```

**Full-width with custom height:**
```liquid
{% raw %}{% iframe https://example.com/embed 'fullwidth' 'height:600' %}{% endraw %}
```

### Live Examples

**YouTube video (standard):**

{% youtube j0wJBEZdwLs %}

**Tweet (margin placement):**

{% tweet https://x.com/dccommonsense/status/2008592090062876724 'margin' %}

The margin placement for tweets works like sidenotes - on wide screens the tweet appears in the right margin, while on mobile it displays inline. This is perfect for adding context or commentary without interrupting the main narrative flow.

**Substack post embed:**

{% substack https://trustinsociety.substack.com/p/the-dawn-of-death-and-dogs %}

---

## Enhanced Lists

### Definition Lists

For terminology and concepts:

```markdown
Progressive Disclosure
: A design pattern that sequences information, revealing only what's necessary at each step

Data-Ink Ratio
: Edward Tufte's principle that most ink should present data rather than decoration

Collapsible Section
: An interface element that hides and reveals content on demand
```

**Renders as:**

Progressive Disclosure
: A design pattern that sequences information, revealing only what's necessary at each step

Data-Ink Ratio
: Edward Tufte's principle that most ink should present data rather than decoration

Collapsible Section
: An interface element that hides and reveals content on demand

---

## Tables

Tables use lighter borders for better data-ink ratio:

```markdown
| Metric | Value | Notes |
|--------|-------|-------|
| Posts | 36 | Including demos |
| Features | 15+ | Core + enhanced |
| Color Scheme | Warm | Dark green & orange |
```

**Renders as:**

| Metric | Value | Notes |
|--------|-------|-------|
| Posts | 36 | Including demos |
| Features | 15+ | Core + enhanced |
| Color Scheme | Warm | Dark green & orange |

---

## Color Scheme

Your site uses a warm, natural color palette:

**Color Palette:**
- Dark green text (#4F5F39)
- Swamp green navigation (#4A644D)
- Orange accent for links (#DD6439)
- White background (#FFFFFF)
- Light green secondary tones (#DDC46E)

The color scheme is designed for excellent readability while maintaining a warm, approachable aesthetic that complements the Tufte typography.

---

## Link Icons

Links automatically get icons based on their destination:

**File types:** PDF, DOC, XLS, ZIP, etc. get appropriate icons

**External links:** Show external link indicator

**Special domains:** Wikipedia, arXiv, GitHub, Archive.org get custom icons

**Syntax:**
```markdown
[Sample PDF](/assets/sample.pdf)
[External article](https://example.com)
[Wikipedia article](https://en.wikipedia.org/wiki/Typography)
```

**Renders as:**

Here are some example links: [External article](https://example.com), [Wikipedia on Typography](https://en.wikipedia.org/wiki/Typography), and [arXiv preprint](https://arxiv.org/abs/1234.5678). Notice the subtle icons that appear after each link indicating the link type.

**Implementation:** Automatic! Just use normal markdown links and icons appear automatically.

---

## Best Practices

### Combining Features

Features work together. For example:

```html
<p class="dropcap">The concept of <span class="emphasis-2">Progressive Disclosure</span> suggests hiding complexity until needed.</p>
```

```liquid
{% raw %}This is the main argument{% sidenote 'sn-1' 'See <span class="emphasis-2">Tufte</span> (2006) for more detail' %} that supports our thesis.{% endraw %}
```

### Content Organization

**For long posts:**
1. Start with dropcap on first paragraph
2. Use collapsible sections for tangents
3. Put supplementary details in sidenotes
4. Use marginfigures for supporting visuals
5. Add pull quotes for key insights

**For technical posts:**
1. Use emphasis-2 for technical terms on first use
2. Define terms in definition lists
3. Put implementation details in collapsible sections
4. Use code blocks with proper syntax highlighting
5. Add reading notes for prerequisites

**For data-heavy posts:**
1. Use sparklines for inline trends
2. Use tables for structured data
3. Put full datasets in collapsible sections
4. Use marginfigures for small charts
5. Use fullwidth for large visualizations

---

## Common Patterns

### Academic Writing

```markdown
<p class="dropcap">The primary hypothesis establishes...</p>

Key findings include:
1. <span class="emphasis-2">Reduced Bounce Rates</span> (32% improvement)
2. <span class="emphasis-2">Increased Engagement</span> (47% increase)
3. <span class="emphasis-2">Better Retention</span> (23% improvement)
```

```liquid
{% raw %}{% sidenote 'sn-method' 'Methodology derived from Smith et al. (2023)' %}{% endraw %}
```

### Tutorial Content

```markdown
## Installation

{% raw %}{% collapse "Detailed Setup Instructions" %}
Step-by-step installation process...
{% endcollapse %}{% endraw %}

<div class="reading-note">
💡 <strong>Prerequisite:</strong> You need Node.js 18+ installed.
</div>
```

### Essay Writing

```html
<p class="dropcap">Once upon a time...</p>

<div class="pullquote">
The most important insights often hide in plain sight.
</div>
```

```liquid
{% raw %}The main narrative continues{% sidenote 'sn-aside' 'This reminds me of a story...' %} without interruption.{% endraw %}
```

### Media-Rich Posts

```liquid
## Video Analysis

{% raw %}{% youtube dQw4w9WgXcQ %}{% endraw %}

The video demonstrates{% raw %}{% sidenote 'sn-timestamp' 'See timestamp 2:45 for the key moment' %}{% endraw %} the core concept.

## Related Discussion

{% raw %}{% tweet https://twitter.com/username/status/1234567890 'margin' %}{% endraw %}

This sparked an interesting debate about...
```

---

## Template: Complete Post

Here's a template showing many features together:

````markdown
---
layout: post
title: "Sample Post with All Features"
date: 2026-01-06
categories: example template
subtitle: "Demonstrating the full feature set"
---

<p class="dropcap">This opening paragraph uses a dropcap to draw the eye and signal the start of the main content.</p>

## Main Section

The concept of <span class="emphasis-2">Progressive Disclosure</span> is fundamental{% raw %}{% sidenote 'sn-1' 'First introduced by <span class="emphasis-2">Jakob Nielsen</span> in the 1990s' %}{% endraw %} to modern interface design.

{% raw %}{% marginfigure 'mf-diagram' '/assets/img/disclosure-diagram.png' 'Visual representation of progressive disclosure' %}{% endraw %}

Here's some data showing the impact {% raw %}{% sparkline 'line' '10,12,15,18,22,28' 'width:150' 'height:40' 'colors:#DA6D2D' %}{% endraw %} over six months.

{% raw %}{% collapse "Technical Implementation Details" %}
The implementation uses CSS custom properties...

```javascript
function applyTheme(theme) {
  document.documentElement.setAttribute('data-theme', theme);
}
```
{% endcollapse %}{% endraw %}

<div class="pullquote">
The best design is invisible. Typography should serve content, never overshadow it.
</div>

## Key Concepts

Progressive Disclosure
: A design pattern that sequences information and actions across screens

Data-Ink Ratio
: Tufte's principle maximizing the proportion of ink devoted to data

<div class="reading-note">
💡 <strong>Note:</strong> These concepts build on each other. Master progressive disclosure before moving to advanced patterns.
</div>

## Conclusion

The integration of <span class="emphasis-4">all these features</span> creates a <mark>powerful writing environment</mark> for long-form content.
````

---

## Quick Reference

| Feature | Syntax | Use Case |
|---------|--------|----------|
| Dropcap | `<p class="dropcap">` | Opening paragraphs |
| Sidenote | `{% raw %}{% sidenote 'id' 'text' %}{% endraw %}` | Marginal notes |
| Collapse | `{% raw %}{% collapse "Title" %}{% endraw %}` | Hide long content |
| Sparkline | `{% raw %}{% sparkline 'type' 'data' %}{% endraw %}` | Inline data viz |
| Emphasis-2 | `<span class="emphasis-2">` | Technical terms |
| Pullquote | `<div class="pullquote">` | Highlight insights |
| Marginfigure | `{% raw %}{% marginfigure 'id' 'path' 'caption' %}{% endraw %}` | Margin images |
| Reading Note | `<div class="reading-note">` | Reader guidance |

---

## Resources

- [Original demo posts](/tufte-jekyll/articles/26/) - See features in action
- [Tufte CSS](https://edwardtufte.github.io/tufte-css/) - Original Tufte CSS documentation
- [Gwern.net](https://gwern.net/design) - Design inspiration
- Migration scripts in `scripts/` directory

---

This guide itself demonstrates many of the features. View the source markdown to see exactly how each element is implemented.
