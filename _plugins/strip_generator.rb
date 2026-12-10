# Keep the Jekyll version out of the published site.
#
# jekyll-seo-tag always emits <meta name="generator" content="Jekyll vX.Y.Z" />
# and jekyll-feed always emits <generator ... version="X.Y.Z">Jekyll</generator>
# in feed.xml; neither plugin has an option to turn these off, so strip them
# after rendering. Covers pages, posts, paginated/archive pages and the feed.
Jekyll::Hooks.register [:pages, :documents], :post_render do |doc|
  next if doc.output.nil?

  doc.output = doc.output
    .gsub(%r{[ \t]*<meta name="generator" content="Jekyll[^"]*"\s*/?>\n?}, "")
    .gsub(%r{[ \t]*<generator\b[^>]*>Jekyll</generator>\n?}, "")
end
