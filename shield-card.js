const DEFAULT_CARD_PROPS = {
  name: "John Smith",
  score: "78",
  scoreLabel: "Score",
  photoSrc: "./Coach_foto.png",
  flagSrc: "./US.png",
  // Decorative layers (normally unchanged)
  shadowSrc: "./foto_shadow.png",
  backEllipseSrc: "./backelipse.png",
  bottomGradientSrc: "./Bottomgradientellipse.png",
  topBlueLineSrc: "./topblueline.png",
  backLinesSrc: "./back lines.png",
  xevoSrc: "./Xevo.png",
  outlineSrc: "./Shield_outline.svg",
};

function buildCardMarkup(props) {
  return `
    <div class="shield-frame" aria-label="Shield composition">
      <div class="shield-content">
        <div class="layer-base-blue"></div>
        <img src="${props.photoSrc}" alt="" class="layer-coach-photo layer-photo-cutout" />
        <img src="${props.shadowSrc}" alt="" class="layer-photo-shadow layer-photo-cutout" />
        <img src="${props.backEllipseSrc}" alt="" class="layer-back-ellipse" />
        <img src="${props.bottomGradientSrc}" alt="" class="layer-bottom-gradient-ellipse" />
        <img src="${props.topBlueLineSrc}" alt="" class="layer-top-blue-line" />
        <img src="${props.backLinesSrc}" alt="" class="layer-back-lines" />
        <img src="${props.xevoSrc}" alt="" class="layer-xevo-logo" />

        <div class="overlay-score" aria-label="Player score">
          <div class="score-value">${props.score}</div>
          <div class="score-label">${props.scoreLabel}</div>
        </div>

        <div class="overlay-name">${props.name}</div>
        <img src="${props.flagSrc}" alt="Country flag" class="overlay-flag" />
      </div>
      <img src="${props.outlineSrc}" alt="Shield outline" class="shield-outline" />
    </div>
  `;
}

export function renderShieldCard(target, incomingProps = {}) {
  if (!target) return;
  const props = { ...DEFAULT_CARD_PROPS, ...incomingProps };
  target.innerHTML = buildCardMarkup(props);
}

export { DEFAULT_CARD_PROPS };
