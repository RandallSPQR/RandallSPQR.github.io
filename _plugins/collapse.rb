module Jekyll
  class RenderCollapseTag < Liquid::Block

    require "shellwords"

    def initialize(tag_name, text, tokens)
      super
      @text = text.shellsplit
      @title = @text[0] || "Details"
    end

    def render(context)
      # Generate unique ID for this collapse section
      id = "collapse-#{rand(100000)}"

      # Get the content between the tags
      content = super

      # Render the collapsible section with checkbox hack
      # This works without JavaScript but can be enhanced with JS
      html = <<~HTML
        <div class="collapse-section">
          <input type="checkbox" id="#{id}" class="collapse-toggle" />
          <label for="#{id}" class="collapse-header">
            <span class="collapse-icon">▶</span>
            <span class="collapse-title">#{@title}</span>
          </label>
          <div class="collapse-content">
            #{content}
          </div>
        </div>
      HTML

      html
    end
  end
end

Liquid::Template.register_tag('collapse', Jekyll::RenderCollapseTag)
