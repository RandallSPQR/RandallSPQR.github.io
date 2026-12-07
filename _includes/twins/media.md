# Media

Artifacts I have published: interactive pieces, visualizations and tools. Each one opens in the page.
{% for item in site.data.media %}
## {{ item.title }}

{% if forloop.first %}Latest · {% endif %}{{ item.type | capitalize }} · {{ item.date | date: "%Y-%m-%d" }}
{% if item.subtitle %}
*{{ item.subtitle }}*
{% endif %}
{{ item.line }}

- [Open full screen]({{ item.url | absolute_url }})
{%- if item.essay %}
- [Read the essay]({{ item.essay | append: '.md' | absolute_url }})
{%- endif %}
{% endfor %}
