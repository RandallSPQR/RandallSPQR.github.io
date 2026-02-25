---
layout: post
title: "Sparklines Demonstration"
date: 2026-01-06
categories: demo
---

This post demonstrates the sparkline functionality integrated into the Tufte-Jekyll theme.

## Inline Sparklines

Sparklines can be embedded directly in text. For example, here is a sales trend {::nomarkdown}{% sparkline 'line' '5,8,12,9,15,18' 'width:100' 'height:20' 'colors:#DA6D2D' 'stroke-width:2' %}{:/} showing growth over six months.

Temperature fluctuations {::nomarkdown}{% sparkline 'bar' '14,19,7,9,18,20,17' 'width:120' 'height:30' 'colors:#4A644D' %}{:/} can also be shown inline with bar charts.

## Different Chart Types

### Bar Charts

{% sparkline 'bar' '14,19,7,9,18,20,17,12,15,8' 'width:300' 'height:80' 'colors:#DA6D2D,#4A644D,#1D2716' 'gap:8' %}

Bar charts are useful for discrete data points with clear categories.

### Line Charts

{% sparkline 'line' '3,8,0,14,11,0,7,1,15,15,20,12,8,13,13,5,1,12,1,11' 'width:300' 'height:80' 'colors:#DA6D2D' 'stroke-width:3' %}

Line charts show continuous trends and are ideal for time-series data.

### Pie Charts

{% sparkline 'pie' '20,44,23' 'width:100' 'height:100' 'colors:#DA6D2D,#4A644D,#1D2716' %}

Pie charts display proportional data. Hover over segments to see percentages.

### Stacked Bar Charts

{% sparkline 'stacked' '33,23,44' 'width:300' 'height:40' 'colors:#DA6D2D,#4A644D,#1D2716' 'gap:5' %}

Stacked charts show composition of a whole across categories.

## Color Scheme Integration

Sparklines use the color palette from the current theme:

- Swatch 1 (Forest): {::nomarkdown}{% sparkline 'bar' '10,15,8,20,12' 'width:100' 'height:30' 'colors:#DA6D2D' %}{:/}
- With secondary color: {::nomarkdown}{% sparkline 'line' '5,10,15,20,15,10' 'width:100' 'height:30' 'colors:#4A644D' 'stroke-width:2' %}{:/}

Try toggling the theme with the button in the header to see how sparklines adapt!

## Practical Examples

### Stock Price Movement

The stock closed at $142, showing {::nomarkdown}{% sparkline 'line' '135,138,142,140,145,148,142' 'width:120' 'height:25' 'colors:#DA6D2D' 'stroke-width:2' %}{:/} volatility throughout the week.

### Website Traffic

Daily visitors {::nomarkdown}{% sparkline 'bar' '245,289,312,298,356,401,378,423' 'width:200' 'height:40' 'colors:#4A644D' %}{:/} show steady growth in December.

### Survey Results

Survey responses were divided: {::nomarkdown}{% sparkline 'pie' '45,30,25' 'width:60' 'height:60' 'colors:#1D2716,#4A644D,#DA6D2D' %}{:/} representing Agree, Neutral, and Disagree.

## Usage

To use sparklines in your posts, use the Liquid tag syntax:

```liquid
{% raw %}{% sparkline 'type' 'points' 'width:value' 'height:value' 'colors:value' %}{% endraw %}
```

Available chart types:
- `bar` - Vertical bar chart
- `line` - Continuous line chart
- `pie` - Circular pie chart
- `stacked` - Horizontal stacked bar

All sparklines are responsive and adapt to mobile screens automatically.
