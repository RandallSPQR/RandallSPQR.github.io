module Jekyll
  class RenderSparklineTag < Liquid::Tag

    require "shellwords"

    def initialize(tag_name, text, tokens)
      super
      @text = text.shellsplit
    end

    def render(context)
      # Default values
      type = 'bar'
      points = ''
      width = '100'
      height = '30'
      colors = 'gray'
      gap = '5'
      stroke_width = '2'

      # Parse arguments
      # Expected format: {% sparkline 'type' 'points' 'key:value' 'key:value' ... %}
      # Example: {% sparkline 'bar' '14,19,7,9,18' 'width:200' 'height:50' 'colors:#DA6D2D,#4A644D' %}

      @text.each_with_index do |arg, index|
        if index == 0
          # First argument is the chart type
          type = arg
        elsif index == 1
          # Second argument is the points
          points = arg
        else
          # Remaining arguments are key:value pairs
          if arg.include?(':')
            key, value = arg.split(':', 2)
            case key
            when 'width'
              width = value
            when 'height'
              height = value
            when 'colors', 'color'
              colors = value
            when 'gap'
              gap = value
            when 'stroke-width', 'strokeWidth', 'stroke_width'
              stroke_width = value
            end
          end
        end
      end

      # Generate the HTML span with data attributes (span for inline display)
      html = "<span data-sparkline=\"true\""
      html += " data-type=\"#{type}\""
      html += " data-points=\"#{points}\""
      html += " data-width=\"#{width}\""
      html += " data-height=\"#{height}\""
      html += " data-colors=\"#{colors}\""

      # Only add gap for bar and stacked charts
      if type == 'bar' || type == 'stacked'
        html += " data-gap=\"#{gap}\""
      end

      # Only add stroke-width for line charts
      if type == 'line'
        html += " data-stroke-width=\"#{stroke_width}\""
      end

      html += "></span>"

      html
    end
  end
end

Liquid::Template.register_tag('sparkline', Jekyll::RenderSparklineTag)
