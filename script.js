document.getElementById('year').textContent = new Date().getFullYear();

const cards = document.querySelectorAll('.course-card');
const observer = new IntersectionObserver((entries) => {
  entries.forEach((entry) => {
    if (entry.isIntersecting) entry.target.classList.add('is-visible');
  });
}, { threshold: 0.15 });

cards.forEach((card) => observer.observe(card));
