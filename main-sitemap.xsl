<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:html="http://www.w3.org/TR/REC-html40"
  xmlns:sitemap="http://www.sitemaps.org/schemas/sitemap/0.9"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" version="1.0" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/">
    <html xmlns="http://www.w3.org/1999/xhtml" lang="en">
      <head>
        <title>XML Sitemap | PlayUnblocked</title>
        <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <style type="text/css">
          * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
          }
          body {
            background-color: #f8fafc;
            color: #1e293b;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            font-size: 14px;
            line-height: 1.5;
            padding: 30px 20px;
          }
          .container {
            max-width: 1080px;
            margin: 0 auto;
            background: #ffffff;
            border-radius: 14px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05), 0 2px 4px -2px rgba(0, 0, 0, 0.05);
            overflow: hidden;
            padding: 32px;
          }
          .header {
            margin-bottom: 24px;
            border-bottom: 1px solid #f1f5f9;
            padding-bottom: 20px;
          }
          .site-title {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 8px;
          }
          .logo-badge {
            background: #2563eb;
            color: #ffffff;
            font-weight: 800;
            font-size: 13px;
            padding: 4px 10px;
            border-radius: 6px;
            letter-spacing: 0.5px;
            text-transform: uppercase;
          }
          h1 {
            font-size: 24px;
            font-weight: 700;
            color: #0f172a;
          }
          .intro {
            color: #64748b;
            font-size: 14px;
            line-height: 1.6;
            margin-top: 6px;
          }
          .intro a {
            color: #2563eb;
            text-decoration: none;
          }
          .intro a:hover {
            text-decoration: underline;
          }
          .nav-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            padding: 12px 18px;
            margin-bottom: 24px;
          }
          .back-link {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            color: #2563eb;
            font-weight: 600;
            text-decoration: none;
            font-size: 13px;
            padding: 6px 12px;
            background: #ffffff;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            transition: all 0.2s;
          }
          .back-link:hover {
            background: #f1f5f9;
            border-color: #94a3b8;
          }
          .stats-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 13px;
            color: #334155;
            font-weight: 500;
          }
          .count-pill {
            background: #dbeafe;
            color: #1e40af;
            font-weight: 700;
            padding: 2px 8px;
            border-radius: 9999px;
            font-size: 12px;
          }
          .table-wrapper {
            overflow-x: auto;
            border-radius: 8px;
            border: 1px solid #e2e8f0;
          }
          table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
            font-size: 13px;
          }
          th {
            background-color: #f8fafc;
            color: #475569;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 11px;
            letter-spacing: 0.05em;
            padding: 12px 16px;
            border-bottom: 1px solid #e2e8f0;
          }
          td {
            padding: 12px 16px;
            border-bottom: 1px solid #f1f5f9;
            color: #334155;
            vertical-align: middle;
          }
          tr:last-child td {
            border-bottom: none;
          }
          tr:nth-child(even) td {
            background-color: #fbfcfe;
          }
          tr:hover td {
            background-color: #f1f5f9;
          }
          td.url-cell {
            word-break: break-all;
            font-weight: 500;
          }
          td.url-cell a {
            color: #2563eb;
            text-decoration: none;
          }
          td.url-cell a:hover {
            color: #1d4ed8;
            text-decoration: underline;
          }
          .badge {
            display: inline-block;
            padding: 2px 8px;
            border-radius: 6px;
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.02em;
          }
          .badge-high {
            background: #dcfce7;
            color: #15803d;
          }
          .badge-mid {
            background: #fef9c3;
            color: #854d0e;
          }
          .badge-low {
            background: #f1f5f9;
            color: #475569;
          }
          .badge-freq {
            background: #f1f5f9;
            color: #334155;
            text-transform: capitalize;
            font-weight: 500;
          }
          .date-cell {
            color: #64748b;
            white-space: nowrap;
            font-size: 12px;
          }
          .footer {
            margin-top: 30px;
            text-align: center;
            font-size: 12px;
            color: #94a3b8;
            border-top: 1px solid #f1f5f9;
            padding-top: 20px;
          }
          .footer a {
            color: #64748b;
            text-decoration: none;
          }
          .footer a:hover {
            text-decoration: underline;
          }
        </style>
      </head>
      <body>
        <div class="container">
          <div class="header">
            <div class="site-title">
              <span class="logo-badge">PlayUnblocked</span>
              <h1>XML Sitemap</h1>
            </div>
            <p class="intro">
              This XML Sitemap is generated by <strong>PlayUnblocked</strong> to make your content visible and crawlable for search engines (Google, Bing, Yahoo).
              Find more information about XML sitemaps on <a href="https://www.sitemaps.org" target="_blank" rel="noopener noreferrer">sitemaps.org</a>.
            </p>
          </div>

          <xsl:choose>
            <!-- SITEMAP INDEX VIEW -->
            <xsl:when test="sitemap:sitemapindex | sitemapindex">
              <div class="nav-bar">
                <div class="stats-badge">
                  Hierarchical Sitemap Index: <span class="count-pill"><xsl:value-of select="count(sitemap:sitemapindex/sitemap:sitemap | sitemapindex/sitemap)"/> Sitemaps</span>
                </div>
                <div class="stats-badge">
                  Format: <strong>XML Index 0.9</strong>
                </div>
              </div>

              <div class="table-wrapper">
                <table>
                  <thead>
                    <tr>
                      <th style="width: 70%;">Sitemap</th>
                      <th style="width: 30%;">Last Modified</th>
                    </tr>
                  </thead>
                  <tbody>
                    <xsl:for-each select="sitemap:sitemapindex/sitemap:sitemap | sitemapindex/sitemap">
                      <tr>
                        <td class="url-cell">
                          <xsl:variable name="sitemapUrl" select="sitemap:loc | loc"/>
                          <a href="{$sitemapUrl}">
                            <xsl:value-of select="sitemap:loc | loc"/>
                          </a>
                        </td>
                        <td class="date-cell">
                          <xsl:value-of select="sitemap:lastmod | lastmod"/>
                        </td>
                      </tr>
                    </xsl:for-each>
                  </tbody>
                </table>
              </div>
            </xsl:when>

            <!-- URLSET VIEW (SUB-SITEMAP) -->
            <xsl:otherwise>
              <div class="nav-bar">
                <a href="/sitemap.xml" class="back-link">
                  &#8592; Back to Sitemap Index
                </a>
                <div class="stats-badge">
                  Number of URLs: <span class="count-pill"><xsl:value-of select="count(sitemap:urlset/sitemap:url | urlset/url)"/></span>
                </div>
              </div>

              <div class="table-wrapper">
                <table>
                  <thead>
                    <tr>
                      <th style="width: 55%;">URL</th>
                      <th style="width: 15%;">Priority</th>
                      <th style="width: 15%;">Change Freq</th>
                      <th style="width: 15%;">Last Modified</th>
                    </tr>
                  </thead>
                  <tbody>
                    <xsl:for-each select="sitemap:urlset/sitemap:url | urlset/url">
                      <tr>
                        <td class="url-cell">
                          <xsl:variable name="itemUrl" select="sitemap:loc | loc"/>
                          <a href="{$itemUrl}">
                            <xsl:value-of select="sitemap:loc | loc"/>
                          </a>
                        </td>
                        <td>
                          <xsl:variable name="p" select="sitemap:priority | priority"/>
                          <xsl:choose>
                            <xsl:when test="$p &gt;= 0.8">
                              <span class="badge badge-high"><xsl:value-of select="$p"/></span>
                            </xsl:when>
                            <xsl:when test="$p &gt;= 0.5">
                              <span class="badge badge-mid"><xsl:value-of select="$p"/></span>
                            </xsl:when>
                            <xsl:otherwise>
                              <span class="badge badge-low"><xsl:value-of select="$p"/></span>
                            </xsl:otherwise>
                          </xsl:choose>
                        </td>
                        <td>
                          <span class="badge badge-freq">
                            <xsl:value-of select="sitemap:changefreq | changefreq"/>
                          </span>
                        </td>
                        <td class="date-cell">
                          <xsl:value-of select="sitemap:lastmod | lastmod"/>
                        </td>
                      </tr>
                    </xsl:for-each>
                  </tbody>
                </table>
              </div>
            </xsl:otherwise>
          </xsl:choose>

          <div class="footer">
            Generated with SEO optimization for <a href="/">PlayUnblocked</a> &#8226; Compatible with Google Search Console &amp; Bing Webmaster Tools
          </div>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>

