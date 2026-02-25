/**
 * Theme Switcher for Tufte-Jekyll
 * Toggles between Swatch 1 (Forest/Academic) and Swatch 2 (Warm/Natural)
 * Stores user preference in localStorage
 */

(function() {
  'use strict';

  const THEME_KEY = 'tufte-theme';
  const THEME_SWATCH1 = 'swatch1';
  const THEME_SWATCH2 = 'swatch2';

  /**
   * Get the current theme from localStorage or system preference
   */
  function getCurrentTheme() {
    const storedTheme = localStorage.getItem(THEME_KEY);
    if (storedTheme) {
      return storedTheme;
    }

    // Default to swatch1 (no data-theme attribute needed for default)
    return THEME_SWATCH1;
  }

  /**
   * Apply theme to the document
   */
  function applyTheme(theme) {
    const html = document.documentElement;

    if (theme === THEME_SWATCH2) {
      html.setAttribute('data-theme', 'swatch2');
    } else {
      html.removeAttribute('data-theme');
    }

    localStorage.setItem(THEME_KEY, theme);
  }

  /**
   * Toggle between themes
   */
  function toggleTheme() {
    const currentTheme = getCurrentTheme();
    const newTheme = currentTheme === THEME_SWATCH1 ? THEME_SWATCH2 : THEME_SWATCH1;
    applyTheme(newTheme);
    updateToggleButton(newTheme);
  }

  /**
   * Update the toggle button text/aria-label
   */
  function updateToggleButton(theme) {
    const button = document.getElementById('theme-toggle');
    if (!button) return;

    const label = button.querySelector('.theme-label');
    if (label) {
      label.textContent = theme === THEME_SWATCH1 ? 'Forest' : 'Warm';
    }

    button.setAttribute('aria-label', `Switch to ${theme === THEME_SWATCH1 ? 'warm' : 'forest'} color scheme`);
  }

  /**
   * Initialize theme switcher
   */
  function init() {
    // Remove preload class to enable transitions after page load
    setTimeout(() => {
      document.body.classList.remove('preload');
    }, 100);

    // Set up toggle button
    const button = document.getElementById('theme-toggle');
    if (button) {
      button.addEventListener('click', toggleTheme);
      updateToggleButton(getCurrentTheme());
    }

    // Allow keyboard shortcut: Alt+T to toggle theme
    document.addEventListener('keydown', function(e) {
      if (e.altKey && e.key === 't') {
        e.preventDefault();
        toggleTheme();
      }
    });
  }

  // Initialize when DOM is ready
  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();
