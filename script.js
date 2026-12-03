const menuButton = document.querySelector('.menu-button');
const nav = document.querySelector('.nav');
if (menuButton && nav) {
  menuButton.addEventListener('click', () => {
    const isOpen = nav.classList.toggle('open');
    menuButton.setAttribute('aria-expanded', String(isOpen));
    menuButton.setAttribute('aria-label', isOpen ? 'Close menu' : 'Open menu');
  });
  nav.querySelectorAll('a').forEach(link => link.addEventListener('click', () => {
    nav.classList.remove('open');
    menuButton.setAttribute('aria-expanded', 'false');
    menuButton.setAttribute('aria-label', 'Open menu');
  }));
}
// If the optional portrait image is not uploaded with the site, show a deliberate fallback.
document.querySelectorAll('.portrait-photo img, .about-visual img').forEach(img => {
  img.addEventListener('error', () => {
    const parent = img.parentElement;
    img.remove();
    parent.classList.add('photo-fallback');
    if (!parent.querySelector('.photo-initials')) {
      const initials = document.createElement('span');
      initials.className = 'photo-initials';
      initials.textContent = 'ZI';
      parent.appendChild(initials);
    }
  });
});
const year = document.getElementById('year');
if (year) year.textContent = new Date().getFullYear();
