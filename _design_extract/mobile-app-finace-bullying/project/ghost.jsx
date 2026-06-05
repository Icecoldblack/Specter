// ghost.jsx — Specter mascot. Geometric ghost with expressive moods.
// Exports: Ghost
// Props: mood ('neutral'|'smug'|'proud'|'disappointed'|'furious'),
//        size (px), color (css), float (bool), tilt (deg)

function Ghost({ mood = 'neutral', size = 120, color = 'var(--forest)', face = 'var(--eggshell)', float = true, tilt = 0, style = {} }) {
  const W = 100, H = 116;

  // ── face features per mood ───────────────────────────────
  const eL = 38, eR = 62, eY = 50; // eye anchors
  let eyes, brows = null, mouth = null;

  if (mood === 'neutral') {
    eyes = (
      <>
        <ellipse cx={eL} cy={eY} rx="5.6" ry="7.4" fill={face} />
        <ellipse cx={eR} cy={eY} rx="5.6" ry="7.4" fill={face} />
      </>
    );
  } else if (mood === 'smug') {
    // half-lidded: full eye with a body-colored lid over the top half
    eyes = (
      <>
        <ellipse cx={eL} cy={eY} rx="5.6" ry="7.4" fill={face} />
        <ellipse cx={eR} cy={eY} rx="5.6" ry="7.4" fill={face} />
        <rect x={eL - 7} y={eY - 9} width="14" height="9" fill={color} />
        <rect x={eR - 7} y={eY - 9} width="14" height="9" fill={color} />
      </>
    );
    mouth = <path d="M40 70 q9 7 19 1" fill="none" stroke={face} strokeWidth="3" strokeLinecap="round" />;
  } else if (mood === 'proud') {
    // happy closed arcs ∩ ∩
    eyes = (
      <>
        <path d={`M${eL - 6} ${eY + 1} q6 -8 12 0`} fill="none" stroke={face} strokeWidth="3.4" strokeLinecap="round" />
        <path d={`M${eR - 6} ${eY + 1} q6 -8 12 0`} fill="none" stroke={face} strokeWidth="3.4" strokeLinecap="round" />
      </>
    );
    mouth = <path d="M37 67 q13 10 26 0" fill="none" stroke={face} strokeWidth="3.2" strokeLinecap="round" />;
  } else if (mood === 'disappointed') {
    eyes = (
      <>
        <ellipse cx={eL} cy={eY + 1} rx="4.8" ry="6" fill={face} />
        <ellipse cx={eR} cy={eY + 1} rx="4.8" ry="6" fill={face} />
      </>
    );
    // worried brows (inner ends raised)
    brows = (
      <>
        <path d={`M${eL - 7} ${eY - 11} q7 -3 13 1`} fill="none" stroke={face} strokeWidth="2.6" strokeLinecap="round" />
        <path d={`M${eR + 7} ${eY - 11} q-7 -3 -13 1`} fill="none" stroke={face} strokeWidth="2.6" strokeLinecap="round" />
      </>
    );
    mouth = <path d="M39 72 q11 -8 22 0" fill="none" stroke={face} strokeWidth="3" strokeLinecap="round" />;
  } else if (mood === 'furious') {
    eyes = (
      <>
        <ellipse cx={eL} cy={eY + 1} rx="5" ry="6.4" fill={face} />
        <ellipse cx={eR} cy={eY + 1} rx="5" ry="6.4" fill={face} />
      </>
    );
    // angry brows (inner ends down)
    brows = (
      <>
        <path d={`M${eL - 8} ${eY - 12} l13 7`} fill="none" stroke={face} strokeWidth="3" strokeLinecap="round" />
        <path d={`M${eR + 8} ${eY - 12} l-13 7`} fill="none" stroke={face} strokeWidth="3" strokeLinecap="round" />
      </>
    );
    mouth = <path d="M40 73 q10 -7 20 0" fill="none" stroke={face} strokeWidth="3.2" strokeLinecap="round" />;
  }

  return (
    <div style={{ display: 'inline-block', animation: float ? 'spectreFloat 4.5s ease-in-out infinite' : 'none', ...style }}>
      <svg width={size} height={size * (H / W)} viewBox={`0 0 ${W} ${H}`} style={{ display: 'block', transform: tilt ? `rotate(${tilt}deg)` : undefined, overflow: 'visible' }}>
        {/* soft drop shadow under the ghost */}
        <ellipse cx="50" cy="112" rx="26" ry="5" fill="rgba(30,43,34,0.14)" />
        <path
          d="M50 8 C 30 8, 14 25, 14 46 L 14 96 Q 23 108, 32 96 Q 41 108, 50 96 Q 59 108, 68 96 Q 77 108, 86 96 L 86 46 C 86 25, 70 8, 50 8 Z"
          fill={color}
        />
        {brows}
        {eyes}
        {mouth}
      </svg>
    </div>
  );
}

Object.assign(window, { Ghost });
