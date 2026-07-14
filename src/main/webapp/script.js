document.addEventListener("DOMContentLoaded", () => {
  const menuButton = document.querySelector(".menu-toggle");
  const navLinks = document.querySelector(".nav-links");

  if (menuButton && navLinks) {
    menuButton.addEventListener("click", () => {
      navLinks.classList.toggle("open");
    });
  }

  const lessonSelect = document.getElementById("lessonSelect");
  if (lessonSelect) {
    const lessonNameInput = document.getElementById("lessonName");
    const lessonPriceInput = document.getElementById("lessonPrice");
    const lessonLabel = document.getElementById("lessonLabel");
    const lessonPriceLabel = document.getElementById("lessonPriceLabel");

    const syncLessonSelection = () => {
      const selectedOption = lessonSelect.options[lessonSelect.selectedIndex];
      const lessonName = selectedOption.dataset.lessonName || selectedOption.value;
      const lessonPrice = selectedOption.dataset.lessonPrice || "";

      if (lessonNameInput) {
        lessonNameInput.value = lessonName;
      }

      if (lessonPriceInput) {
        lessonPriceInput.value = lessonPrice;
      }

      if (lessonLabel) {
        lessonLabel.textContent = lessonName;
      }

      if (lessonPriceLabel) {
        lessonPriceLabel.textContent = lessonPrice;
      }
    };

    syncLessonSelection();
    lessonSelect.addEventListener("change", syncLessonSelection);
  }
});
