document.addEventListener("DOMContentLoaded", () => {
  const toggleBtn = document.getElementById("navToggle");
  const navLinks = document.getElementById("navLinks");

  if (toggleBtn && navLinks) {
    toggleBtn.addEventListener("click", () => {
      const isOpen = navLinks.classList.toggle("open");
      toggleBtn.setAttribute("aria-expanded", String(isOpen));
    });

    navLinks.querySelectorAll("a").forEach((link) => {
      link.addEventListener("click", () => {
        navLinks.classList.remove("open");
        toggleBtn.setAttribute("aria-expanded", "false");
      });
    });
  }

  // Highlight active section in navbar on scroll
  const sections = document.querySelectorAll("main section[id]");
  const anchors = document.querySelectorAll(".nav-links a");

  const updateActiveLink = () => {
    let currentId = "";
    const scrollPos = window.scrollY + 120;

    sections.forEach((section) => {
      if (section.offsetTop <= scrollPos) {
        currentId = section.id;
      }
    });

    anchors.forEach((a) => {
      a.classList.toggle("active", a.getAttribute("href") === `#${currentId}`);
    });
  };

  window.addEventListener("scroll", updateActiveLink, { passive: true });
  updateActiveLink();

  // Populate live GitHub summary from local API/github_profile.json if served over HTTP
  const ghCard = document.getElementById("github-api-preview");
  if (ghCard) {
    fetch("./API/github_profile.json")
      .then((res) => (res.ok ? res.json() : null))
      .then((data) => {
        if (!data || !data.login) return;
        ghCard.innerHTML = `
          <strong>Username:</strong> ${data.login} &nbsp;|&nbsp;
          <strong>Public Repos:</strong> ${data.public_repos ?? 0} &nbsp;|&nbsp;
          <strong>Followers:</strong> ${data.followers ?? 0} &nbsp;|&nbsp;
          <strong>Following:</strong> ${data.following ?? 0}
        `;
      })
      .catch(() => {
        // Keep static verified fallback text when opened via file://
      });
  }
});
