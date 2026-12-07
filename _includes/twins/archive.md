{%- include essays.html -%}
{%- assign all_essays = essays -%}
{%- if page.area -%}
  {%- assign essays = all_essays | where_exp: "p", "p.categories.first == page.area" -%}
{%- endif -%}
{%- assign by_year = essays | group_by_exp: "p", "p.date | date: '%Y'" -%}
# Writing

{{ essays.size }} essay{% if essays.size != 1 %}s{% endif %}{% if essays.size > 0 %} since {{ essays.last.date | date: "%Y" }}, newest first. Essays per year: {% for y in by_year reversed %}{{ y.name }}: {{ y.size }}{% unless forloop.last %}, {% endunless %}{% endfor %}.{% else %}.{% endif %}

Areas:

- {% if page.area %}[All · {{ all_essays.size }}]({{ '/archive.md' | absolute_url }}){% else %}**All · {{ all_essays.size }}**{% endif %}
{%- assign filter_areas = site.data.areas | sort: "archive_order" %}
{%- for area in filter_areas %}
{%- assign n = all_essays | where_exp: "p", "p.categories.first == area.slug" | size %}
- {% if page.area == area.slug %}**{{ area.short }} · {{ n }}**{% else %}[{{ area.short }} · {{ n }}]({{ '/category/' | append: area.slug | append: '.md' | absolute_url }}){% endif %}
{%- endfor %}
{% for year in by_year %}
## {{ year.name }}

{{ year.size }} essay{% if year.size != 1 %}s{% endif %}
{% for post in year.items %}{% assign area = site.data.areas | where: "slug", post.categories.first | first %}
- {{ post.date | date: "%m-%d" }} [{{ post.title | strip }}]({{ post.url | append: '.md' | absolute_url }}) · {{ area.short }}
{%- endfor %}
{% endfor %}
