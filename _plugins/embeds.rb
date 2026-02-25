module Jekyll
  module Embeds
    # YouTube embed tag
    # Usage: {% youtube VIDEO_ID %}
    # Usage: {% youtube VIDEO_ID 'fullwidth' %}
    class YouTubeTag < Liquid::Tag
      def initialize(tag_name, text, tokens)
        super
        @text = text.strip
      end

      def render(context)
        parts = @text.split(/\s+/)
        video_id = parts[0]
        fullwidth = parts.include?('fullwidth')

        return "Error: No YouTube video ID provided" if video_id.nil? || video_id.empty?

        wrapper_class = fullwidth ? 'embed-container fullwidth' : 'embed-container'

        <<~HTML
          <div class="#{wrapper_class}">
            <iframe src="https://www.youtube-nocookie.com/embed/#{video_id}"
                    frameborder="0"
                    allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture"
                    allowfullscreen>
            </iframe>
          </div>
        HTML
      end
    end

    # Twitter/X embed tag
    # Usage: {% tweet TWEET_URL %}
    # Usage: {% tweet TWEET_URL 'margin' %}
    class TweetTag < Liquid::Tag
      def initialize(tag_name, text, tokens)
        super
        @text = text.strip
      end

      def render(context)
        parts = @text.split(/\s+/)
        tweet_url = parts[0]
        margin = parts.include?('margin')

        return "Error: No tweet URL provided" if tweet_url.nil? || tweet_url.empty?

        # Convert x.com to twitter.com for compatibility
        tweet_url = tweet_url.gsub('x.com', 'twitter.com')

        wrapper_class = margin ? 'tweet-embed margin-embed' : 'tweet-embed'

        <<~HTML
          <div class="#{wrapper_class}">
            <blockquote class="twitter-tweet" data-dnt="true" data-theme="light" data-width="550" data-conversation="none">
              <a href="#{tweet_url}">View tweet</a>
            </blockquote>
          </div>
          <script>
            if (window.twttr && window.twttr.widgets) {
              window.twttr.widgets.load();
            }
          </script>
        HTML
      end
    end

    # Substack embed tag
    # Note: Substack blocks iframe embeds, so this creates a styled link card instead
    # Usage: {% substack POST_URL %}
    # Usage: {% substack POST_URL 'TITLE' %}
    class SubstackTag < Liquid::Tag
      def initialize(tag_name, text, tokens)
        super
        @text = text.strip
      end

      def render(context)
        parts = @text.split(/\s+'/)
        post_url = parts[0].strip.gsub("'", "")

        # Try to extract title from the rest if provided
        title = parts[1..-1].join(" ").strip.gsub("'", "") if parts.length > 1

        # Extract slug from URL for default title
        slug = post_url.split('/p/').last if post_url.include?('/p/')
        title ||= slug&.gsub('-', ' ')&.capitalize || "Read on Substack"

        return "Error: No Substack URL provided" if post_url.nil? || post_url.empty?

        <<~HTML
          <div class="substack-embed">
            <a href="#{post_url}" target="_blank" rel="noopener noreferrer" class="substack-link">
              <div class="substack-card">
                <div class="substack-icon">
                  <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="currentColor">
                    <path d="M22.539 8.242H1.46V5.406h21.08v2.836zM1.46 10.812V24L12 18.11 22.54 24V10.812H1.46zM22.54 0H1.46v2.836h21.08V0z"/>
                  </svg>
                </div>
                <div class="substack-content">
                  <div class="substack-title">#{title}</div>
                  <div class="substack-url">#{post_url.gsub('https://', '')}</div>
                </div>
                <div class="substack-arrow">→</div>
              </div>
            </a>
          </div>
        HTML
      end
    end

    # Generic iframe embed tag for other services
    # Usage: {% iframe URL %}
    # Usage: {% iframe URL 'fullwidth' %}
    # Usage: {% iframe URL 'height:400' %}
    class IframeTag < Liquid::Tag
      def initialize(tag_name, text, tokens)
        super
        @text = text.strip
      end

      def render(context)
        parts = @text.split(/\s+/)
        url = parts[0]
        fullwidth = parts.include?('fullwidth')

        # Extract custom height if provided
        height_match = parts.find { |p| p.start_with?('height:') }
        height = height_match ? height_match.split(':')[1] : '400'

        return "Error: No URL provided" if url.nil? || url.empty?

        wrapper_class = fullwidth ? 'embed-container fullwidth' : 'embed-container'

        <<~HTML
          <div class="#{wrapper_class}" style="--embed-height: #{height}px;">
            <iframe src="#{url}"
                    frameborder="0"
                    scrolling="auto">
            </iframe>
          </div>
        HTML
      end
    end
  end
end

Liquid::Template.register_tag('youtube', Jekyll::Embeds::YouTubeTag)
Liquid::Template.register_tag('tweet', Jekyll::Embeds::TweetTag)
Liquid::Template.register_tag('substack', Jekyll::Embeds::SubstackTag)
Liquid::Template.register_tag('iframe', Jekyll::Embeds::IframeTag)
