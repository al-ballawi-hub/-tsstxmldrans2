// ميزة الوضع الليلي / النهاري (Dark/Light Mode)
const themeToggleBtn = document.getElementById('theme-toggle');
const body = document.body;

// التحقق مما إذا كان المستخدم قد اختار وضعاً مسبقاً من خلال localStorage
const currentTheme = localStorage.getItem('theme');
if (currentTheme === 'dark') {
    body.classList.add('dark-mode');
    themeToggleBtn.textContent = '☀️ Light Mode';
}

// إضافة حدث النقر لزر التبديل
themeToggleBtn.addEventListener('click', () => {
    body.classList.toggle('dark-mode');
    
    if (body.classList.contains('dark-mode')) {
        localStorage.setItem('theme', 'dark');
        themeToggleBtn.textContent = '☀️ Light Mode';
    } else {
        localStorage.setItem('theme', 'light');
        themeToggleBtn.textContent = '🌙 Dark Mode';
    }
});

// جلب البيانات من PHP API (قاعدة البيانات)
document.addEventListener('DOMContentLoaded', () => {
    fetch('api.php')
        .then(response => response.json())
        .then(data => {
            if (data.error) {
                console.error('Error fetching data:', data.error);
                return;
            }

            // ملء قسم عني (About)
            if (data.about) {
                document.title = data.about.name + " - Portfolio";
                document.getElementById('welcome-text').textContent = "Welcome, I am " + data.about.name;
                document.getElementById('about-bio').textContent = data.about.bio;
                document.getElementById('about-email').textContent = data.about.email;
                document.getElementById('about-phone').textContent = data.about.phone;
                document.getElementById('about-location').textContent = data.about.location;
                document.getElementById('about-linkedin').textContent = data.about.linkedin;
                document.getElementById('footer-name').textContent = data.about.name;
            }

            // ملء قسم المهارات (Skills)
            const skillsContainer = document.getElementById('skills-container');
            if (data.skills) {
                data.skills.forEach(skill => {
                    const card = document.createElement('div');
                    card.className = 'skill-card';
                    card.innerHTML = `<h3>${skill.category}</h3><p>${skill.skill_list}</p>`;
                    skillsContainer.appendChild(card);
                });
            }

            // ملء قسم المشاريع (Projects)
            const projectsContainer = document.getElementById('projects-container');
            if (data.projects) {
                data.projects.forEach(project => {
                    const card = document.createElement('div');
                    card.className = 'project-card';
                    card.innerHTML = `<h3>${project.title}</h3><p>${project.description}</p>`;
                    projectsContainer.appendChild(card);
                });
            }
        })
        .catch(error => console.error('Fetch error:', error));
});
