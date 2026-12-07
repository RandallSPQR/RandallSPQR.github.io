{%- include essays.html -%}
# Randall Bennington

## The question

How will people agree on what to believe when AI shapes what they see and know?

{% include bio.md %}

## What I write about
{% for area in site.data.areas %}
- [{{ area.name }}]({{ '/category/' | append: area.slug | append: '.md' | absolute_url }}): {{ area.line }}
{%- endfor %}

## Trust in Society

My research program on trust between people, between people and machines, and between machines. One mark for each study so far. A square is Terminus and a circle is Fides. Half green is in progress. Full green is completed. Purple is closed: it did not work. An open mark, used elsewhere on this page, is writing that has not been tested.

Studies, newest first:
{% for study in site.data.studies %}
- {% if study.url and study.url != "" %}[{{ study.title }}]({{ study.url }}){% else %}{{ study.title }}{% endif %}. {{ study.project | capitalize }}, {% case study.status %}{% when "progress" %}in progress{% when "done" %}completed{% when "closed" %}closed, it did not work{% endcase %}.
{%- endfor %}

**Terminus.** The project on AI governance and control. An agent can read a boundary. Does it keep it?

**Fides.** The project on trust, deception, language and trust geometry.

[{{ site.record_label }}]({{ site.record_url }})

## Featured writing
{% for slug in site.featured %}{% for post in essays %}{% assign post_slug = post.url | split: "/" | last %}{% if post_slug == slug %}
- [{{ post.title | strip }}]({{ post.url | append: '.md' | absolute_url }})
{%- endif %}{% endfor %}{% endfor %}

## Recent
{% for post in essays limit: 4 %}
- {{ post.date | date: "%Y-%m-%d" }} [{{ post.title | strip }}]({{ post.url | append: '.md' | absolute_url }})
{%- endfor %}

[All articles]({{ '/archive.md' | absolute_url }})

## Media

Artifacts I have published: interactive pieces, visualizations and tools.
{% for item in site.data.media limit: 3 %}
- [{{ item.title }}]({{ item.url | absolute_url }}): {{ item.line }}
{%- endfor %}

## Subscribe to Trust in Society

Essays on trust, AI and cultural patterns, by email. [Subscribe on Substack]({{ site.substack_url }}/subscribe)

---

{{ site.author }} · © {{ site.time | date: '%Y' }}
{% for entry in site.data.social %}
- [{{ entry.name }}]({% if entry.link contains ':' %}{{ entry.link }}{% else %}{{ entry.link | absolute_url }}{% endif %})
{%- endfor %}
