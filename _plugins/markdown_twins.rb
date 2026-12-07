# Plain-text twins for agents.
#
# Every post and page is also served as Markdown at the same address plus
# ".md", with the same words people get:
#
#   /articles/25/chestertons-farm  ->  /articles/25/chestertons-farm.md
#   /about/                        ->  /about.md
#   /                              ->  /index.md
#
# A post or page written in Markdown is served as its own source, with the
# front matter reduced to title, date and canonical link. A page built from
# a template (the home page, the archive, the media page) names a twin
# template in its front matter, `twin: home`, kept in _includes/twins/.
#
# The address of each twin is stored on its page as `md_twin`, which the
# head uses for <link rel="alternate" type="text/markdown">.

module MarkdownTwins
  MARKDOWN_EXT = %w[.md .markdown .mkdown .mkdn .mkd].freeze

  def self.twin_url(url)
    return "/index.md" if url == "/"
    return url.sub(%r{/index\.html\z}, ".md") if url.end_with?("/index.html")
    return url.chomp("/") + ".md" if url.end_with?("/")
    url.sub(/\.html\z/, "") + ".md"
  end

  # A page whose output is written as-is to an address ending in .md.
  class TwinPage < Jekyll::PageWithoutAFile
    def initialize(site, twin_url, content, data)
      dir = File.dirname(twin_url)
      super(site, site.source, dir, File.basename(twin_url, ".md") + ".twin")
      self.content = content
      self.data = data.merge("layout" => nil, "permalink" => twin_url, "sitemap" => false)
    end
  end

  class Generator < Jekyll::Generator
    safe true
    priority :lowest

    def generate(site)
      twins = []

      site.posts.docs.each do |doc|
        twins << source_twin(site, doc, File.read(doc.path, encoding: "utf-8"))
      end

      site.pages.each do |page|
        next if page.is_a?(TwinPage)
        if page.data["twin"]
          twins << template_twin(site, page)
        elsif MARKDOWN_EXT.include?(page.ext) && page.data["layout"]
          twins << source_twin(site, page, File.read(page.path, encoding: "utf-8"))
        end
      end

      site.pages.concat(twins)
    end

    private

    def canonical(site, url)
      "#{site.config['url']}#{site.config['baseurl']}#{url.sub(/index\.html\z/, '')}"
    end

    def header(site, doc)
      lines = ["---", "title: #{doc.data['title'].to_s.strip.inspect}"]
      lines << "date: #{doc.data['date'].strftime('%Y-%m-%d')}" if doc.respond_to?(:date) && doc.data["date"]
      lines << "canonical: #{canonical(site, doc.url)}"
      lines << "---"
      lines.join("\n") + "\n"
    end

    # The document's own source, front matter reduced. Not run through Liquid.
    def source_twin(site, doc, source)
      body = source.sub(/\A---\s*\n.*?\n---\s*\n/m, "")
      url = MarkdownTwins.twin_url(doc.url)
      doc.data["md_twin"] = url
      TwinPage.new(site, url, header(site, doc) + body, "render_with_liquid" => false)
    end

    # A Markdown template from _includes/twins/, rendered with the page's own
    # front matter so that it lists what the page lists.
    def template_twin(site, page)
      url = MarkdownTwins.twin_url(page.url)
      page.data["md_twin"] = url
      content = header(site, page) + "{% include twins/#{page.data['twin']}.md %}\n"
      data = page.data.reject { |key, _| %w[layout permalink md_twin].include?(key) }
      TwinPage.new(site, url, content, data)
    end
  end
end
