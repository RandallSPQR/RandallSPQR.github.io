/**
 * Link Icons for Tufte-Jekyll
 * Adds visual indicators to links based on their type and destination
 * Inspired by Gwern.net's comprehensive link icon system
 */

(function() {
  'use strict';

  // File extension to icon mapping
  const FILE_TYPES = {
    'pdf': { icon: 'pdf', name: 'PDF Document' },
    'doc': { icon: 'doc', name: 'Word Document' },
    'docx': { icon: 'doc', name: 'Word Document' },
    'xls': { icon: 'doc', name: 'Excel Spreadsheet' },
    'xlsx': { icon: 'doc', name: 'Excel Spreadsheet' },
    'ppt': { icon: 'doc', name: 'PowerPoint' },
    'pptx': { icon: 'doc', name: 'PowerPoint' },
    'zip': { icon: 'zip', name: 'ZIP Archive' },
    'tar': { icon: 'zip', name: 'TAR Archive' },
    'gz': { icon: 'zip', name: 'GZIP Archive' },
    'jpg': { icon: 'image', name: 'Image' },
    'jpeg': { icon: 'image', name: 'Image' },
    'png': { icon: 'image', name: 'Image' },
    'gif': { icon: 'image', name: 'Image' },
    'webp': { icon: 'image', name: 'Image' },
    'mp4': { icon: 'video', name: 'Video' },
    'webm': { icon: 'video', name: 'Video' },
    'mov': { icon: 'video', name: 'Video' }
  };

  // Special domain classifications
  const SPECIAL_DOMAINS = {
    'wikipedia.org': { icon: 'wikipedia', name: 'Wikipedia' },
    'arxiv.org': { icon: 'arxiv', name: 'arXiv' },
    'archive.org': { icon: 'archive', name: 'Internet Archive' },
    'github.com': { icon: 'github', name: 'GitHub' },
    'pubmed.ncbi.nlm.nih.gov': { icon: 'pubmed', name: 'PubMed' },
    'youtube.com': { icon: 'video', name: 'YouTube' },
    'youtu.be': { icon: 'video', name: 'YouTube' }
  };

  /**
   * Get the file extension from a URL
   */
  function getFileExtension(url) {
    const pathname = new URL(url, window.location.href).pathname;
    const match = pathname.match(/\.([a-z0-9]+)$/i);
    return match ? match[1].toLowerCase() : null;
  }

  /**
   * Check if a link is external
   */
  function isExternalLink(link) {
    try {
      const linkHost = new URL(link.href).host;
      const currentHost = window.location.host;
      return linkHost !== currentHost && linkHost !== '';
    } catch (e) {
      return false;
    }
  }

  /**
   * Get special domain classification
   */
  function getSpecialDomain(url) {
    try {
      const hostname = new URL(url).hostname.toLowerCase();
      for (const [domain, info] of Object.entries(SPECIAL_DOMAINS)) {
        if (hostname.includes(domain)) {
          return info;
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  /**
   * Classify and mark a single link
   */
  function classifyLink(link) {
    // Skip if link has opt-out attribute
    if (link.hasAttribute('data-no-link-icon')) {
      return;
    }

    // Skip if link contains an image
    if (link.querySelector('img')) {
      return;
    }

    // Skip if link is empty or just a hash
    if (!link.href || link.href === '#' || link.href.startsWith('javascript:')) {
      return;
    }

    // Priority 1: File type
    const ext = getFileExtension(link.href);
    if (ext && FILE_TYPES[ext]) {
      link.setAttribute('data-link-type', ext);
      link.setAttribute('data-link-icon', FILE_TYPES[ext].icon);
      link.setAttribute('title', link.getAttribute('title') || FILE_TYPES[ext].name);
      return;
    }

    // Priority 2: Special domains
    const specialDomain = getSpecialDomain(link.href);
    if (specialDomain) {
      link.setAttribute('data-link-domain', 'special');
      link.setAttribute('data-link-icon', specialDomain.icon);
      if (!link.getAttribute('title')) {
        link.setAttribute('title', `${specialDomain.name}: ${link.textContent.trim()}`);
      }
      return;
    }

    // Priority 3: External links
    if (isExternalLink(link)) {
      link.setAttribute('data-link-type', 'external');
      link.setAttribute('data-link-icon', 'external');
      if (!link.getAttribute('title')) {
        link.setAttribute('title', `External link: ${link.textContent.trim()}`);
      }
      return;
    }
  }

  /**
   * Process all links on the page
   */
  function processLinks() {
    // Get all links in the main content area
    const content = document.querySelector('article') || document.body;
    const links = content.querySelectorAll('a[href]');

    links.forEach(link => {
      classifyLink(link);
    });

    console.log(`[Link Icons] Processed ${links.length} links`);
  }

  /**
   * Initialize link icon system
   */
  function init() {
    // Wait for DOM to be ready
    if (document.readyState === 'loading') {
      document.addEventListener('DOMContentLoaded', processLinks);
    } else {
      processLinks();
    }

    // Re-process if new content is loaded dynamically
    // (useful for future enhancements)
    const observer = new MutationObserver((mutations) => {
      mutations.forEach(mutation => {
        mutation.addedNodes.forEach(node => {
          if (node.nodeType === 1 && node.tagName === 'A') {
            classifyLink(node);
          } else if (node.nodeType === 1) {
            node.querySelectorAll('a[href]').forEach(classifyLink);
          }
        });
      });
    });

    // Observe changes to article content
    const article = document.querySelector('article');
    if (article) {
      observer.observe(article, {
        childList: true,
        subtree: true
      });
    }
  }

  init();
})();
