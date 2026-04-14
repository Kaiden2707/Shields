import { renderShieldCard } from "./shield-card.js";

// Edit this object only to swap content safely.
const cardData = {
  name: "John Smith",
  score: "78",
  scoreLabel: "Score",
  photoSrc: "./Coach_foto.png",
  flagSrc: "./US.png",
};

const app = document.getElementById("app");
renderShieldCard(app, cardData);

// Optional helper for quick live tweaks from browser devtools:
// window.updateShieldCard({ name: "New Name", score: "91", photoSrc: "./another-photo.png" });
window.updateShieldCard = (nextData = {}) => {
  renderShieldCard(app, { ...cardData, ...nextData });
};
