<?xml version="1.0" encoding="UTF-8"?>
<!-- Shows feed.xml as a page of the blog when opened in a browser; feed readers ignore it. -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" doctype-system="about:legacy-compat" />

  <xsl:template match="/rss/channel">
    <html lang="en">
    <head>
      <meta charset="utf-8" />
      <title>RSS feed | Posterior thoughts</title>
      <meta name="viewport" content="width=device-width, initial-scale=1" />
      <link rel="stylesheet" href="style/style.css" />
      <link rel="icon" type="image/png" href="style/favicon.png" />
    </head>
    <body>

      <!-- banner + profile + nav -->
      <div class="header-container" data-nosnippet="">
        <div class="banner"></div>

        <div class="profile-row container">
          <img src="style/profile.jpg" alt="Jesús Rubio" class="profile-pic" />
          <div class="profile-text">
            <h1>Posterior thoughts</h1>
            <p>
              Dr Jesús Rubio's blog.
              Understanding is the work; creating is the joy.
            </p>
          </div>
        </div>

        <nav>
          <ul>
            <li><a href="index.html">Recent</a></li>
            <li><a href="archive.html">Archive</a></li>
            <li><a href="https://www.rubiojimenez.com/">Website</a></li>
          </ul>
        </nav>
      </div>

      <!-- feed -->
      <main class="container" data-nosnippet="">

        <section id="feed">
          <h3>RSS feed</h3>

          <p>
            To be notified of new posts, copy this address into a feed reader:
          </p>

          <p>
            <code><xsl:value-of select="atom:link/@href" xmlns:atom="http://www.w3.org/2005/Atom" /></code>
          </p>

          <p>
            If you do not have one,
            <a href="https://www.thunderbird.net/">Thunderbird</a>
            works well.
          </p>
        </section>

      </main>

      <!-- footer -->
      <div class="footer-wrap" data-nosnippet="">
        <footer>
          &#169; Jesús Rubio
          &#183;&#160;<a href="mailto:jesus@rubiojimenez.com">Email</a>
          &#160;&#183;&#160;<a href="https://arxiv.org/a/rubiojimenez_j_1">arXiv</a>
          &#160;&#183;&#160;<a href="https://github.com/rubiojimenez">GitHub</a>
          &#160;&#183;&#160;<a href="https://www.posteriorthoughts.com/feed.xml">RSS</a>
        </footer>
      </div>

    </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
