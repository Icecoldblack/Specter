// shame.jsx — the flagship shame moment.
// LockScreen (push notification mockup) + ShameOverlay (in-app full-screen callout)
// Both restyle by `notifStyle`: 'minimal' | 'haunt' | 'receipt' | 'tabloid'
// Exports: LockScreen, ShameOverlay

// tiny ghost glyph for the app icon
function GhostGlyph({ size = 22, color = '#fff' }) {
  return (
    <svg width={size} height={size} viewBox="0 0 100 116" style={{ display: 'block' }}>
      <path d="M50 8 C 30 8, 14 25, 14 46 L 14 96 Q 23 108, 32 96 Q 41 108, 50 96 Q 59 108, 68 96 Q 77 108, 86 96 L 86 46 C 86 25, 70 8, 50 8 Z" fill={color} />
      <ellipse cx="38" cy="50" rx="6" ry="8" fill="rgba(0,0,0,0.55)" />
      <ellipse cx="62" cy="50" rx="6" ry="8" fill="rgba(0,0,0,0.55)" />
    </svg>
  );
}

function variantTokens(style) {
  switch (style) {
    case 'haunt':
      return { card: 'rgba(24,35,28,0.86)', blur: true, fg: '#F1EEE3', sub: 'rgba(241,238,227,0.6)',
        iconBg: 'linear-gradient(160deg,#4F7A5C,#2A4A37)', iconGhost: '#DCE8D7', bar: 'var(--mint)',
        label: 'SPECTER', mono: false, accent: 'var(--mint)' };
    case 'receipt':
      return { card: '#FBFAF3', blur: false, fg: '#1E2B22', sub: '#7d7a6b',
        iconBg: '#1E2B22', iconGhost: '#F4F1E8', bar: null,
        label: 'SPECTER · RECEIPT', mono: true, accent: 'var(--ink)' };
    case 'tabloid':
      return { card: '#FBFAF3', blur: false, fg: '#1E2B22', sub: '#9a5340',
        iconBg: 'var(--clay)', iconGhost: '#fff', bar: 'var(--clay)',
        label: 'BUSTED', mono: false, accent: 'var(--clay)' };
    default: // minimal
      return { card: 'rgba(251,250,243,0.9)', blur: true, fg: '#1E2B22', sub: '#5A6A5E',
        iconBg: 'linear-gradient(160deg,#4F7A5C,#2A4A37)', iconGhost: '#F4F1E8', bar: null,
        label: 'Specter', mono: false, accent: 'var(--forest)' };
  }
}

// ── push notification card (used on lock screen) ───────────
function PushCard({ txn, tone, notifStyle, delay = 0 }) {
  const v = variantTokens(notifStyle);
  const body = txn.say[tone];

  if (notifStyle === 'receipt') {
    return (
      <div style={{
        background: v.card, borderRadius: 16, padding: '14px 16px 16px',
        border: '1.5px dashed rgba(30,43,34,0.35)', animation: `pushDrop .5s ${delay}s both`,
        fontFamily: "'Spline Sans Mono', monospace",
      }}>
        <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', fontSize: 11, letterSpacing: 1, color: v.sub }}>
          <span>{v.label}</span><span>NOW</span>
        </div>
        <div style={{ borderTop: '1px dashed rgba(30,43,34,0.25)', margin: '10px 0' }} />
        <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: 13.5, color: v.fg, fontWeight: 600 }}>
          <span>{txn.merchant}</span><span>{money(txn.amt)}</span>
        </div>
        <div style={{ fontSize: 13, color: v.fg, marginTop: 10, lineHeight: 1.45 }}>
          <span style={{ color: v.sub }}>VERDICT&nbsp;&gt;&nbsp;</span>{body}
        </div>
      </div>
    );
  }

  return (
    <div style={{
      background: v.card, borderRadius: 22, padding: 14,
      backdropFilter: v.blur ? 'blur(20px) saturate(160%)' : 'none',
      WebkitBackdropFilter: v.blur ? 'blur(20px) saturate(160%)' : 'none',
      boxShadow: '0 8px 30px rgba(0,0,0,0.22)', animation: `pushDrop .5s ${delay}s both`,
      borderTop: v.bar ? `3px solid ${v.bar}` : 'none', overflow: 'hidden',
    }}>
      <div style={{ display: 'flex', gap: 11, alignItems: 'flex-start' }}>
        <div style={{ width: 40, height: 40, borderRadius: 11, background: v.iconBg, display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0 }}>
          <GhostGlyph size={24} color={v.iconGhost} />
        </div>
        <div style={{ flex: 1, minWidth: 0 }}>
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'baseline' }}>
            <span style={{ fontWeight: 800, fontSize: 14, color: v.fg, letterSpacing: notifStyle === 'tabloid' ? 0.5 : 0, textTransform: notifStyle === 'haunt' ? 'uppercase' : 'none' }}>{v.label}</span>
            <span style={{ fontSize: 12, color: v.sub }}>now</span>
          </div>
          <div style={{ fontWeight: 700, fontSize: 14.5, color: v.fg, marginTop: 2 }}>
            {money(txn.amt)} · {txn.merchant}
          </div>
          <div style={{ fontSize: 13.5, color: v.fg, opacity: notifStyle === 'haunt' ? 0.92 : 0.82, marginTop: 3, lineHeight: 1.4 }}>{body}</div>
        </div>
      </div>
    </div>
  );
}

// ── lock screen mockup ─────────────────────────────────────
function LockScreen({ tone, notifStyle, onDismiss }) {
  const txns = [TRANSACTIONS[0], TRANSACTIONS[1]];
  return (
    <div style={{
      position: 'absolute', inset: 0, zIndex: 70, borderRadius: 48, overflow: 'hidden',
      background: 'radial-gradient(120% 80% at 50% 0%, #2F4A37 0%, #1A2A20 55%, #0E1812 100%)',
      animation: 'overlayIn .35s both',
      display: 'flex', flexDirection: 'column',
    }}>
      {/* status row */}
      <div style={{ paddingTop: 18, color: 'rgba(255,255,255,0.85)' }}>
        <IOSStatusBar dark />
      </div>
      {/* clock */}
      <div style={{ textAlign: 'center', marginTop: 18, color: '#fff' }}>
        <Icon name="lock" size={20} stroke="rgba(255,255,255,0.7)" />
        <div style={{ fontSize: 15, fontWeight: 600, color: 'rgba(255,255,255,0.85)', marginTop: 8 }}>Tuesday, June 3</div>
        <div style={{ fontSize: 78, fontWeight: 700, letterSpacing: -2, lineHeight: 1, marginTop: 2 }}>9:41</div>
      </div>
      {/* notifications */}
      <div style={{ marginTop: 26, padding: '0 14px', display: 'flex', flexDirection: 'column', gap: 10, overflowY: 'auto' }} className="noscroll">
        <div style={{ textAlign: 'center', fontSize: 12.5, color: 'rgba(255,255,255,0.55)', fontWeight: 600, marginBottom: 2 }}>
          Specter has notes. 2 of them.
        </div>
        {txns.map((t, i) => <PushCard key={t.id} txn={t} tone={tone} notifStyle={notifStyle} delay={0.15 + i * 0.12} />)}
      </div>
      <div style={{ flex: 1 }} />
      {/* dismiss */}
      <div style={{ padding: '0 24px 40px', display: 'flex', justifyContent: 'center' }}>
        <button onClick={onDismiss} style={{
          background: 'rgba(255,255,255,0.16)', color: '#fff', border: 'none',
          backdropFilter: 'blur(10px)', padding: '13px 26px', borderRadius: 999,
          fontFamily: 'inherit', fontWeight: 700, fontSize: 15, cursor: 'pointer',
          display: 'flex', alignItems: 'center', gap: 8,
        }}>Open Specter <Icon name="arrowR" size={18} /></button>
      </div>
    </div>
  );
}

// ── in-app full-screen shame callout ───────────────────────
function ShameOverlay({ txn, tone, notifStyle, onInvest, onDismiss }) {
  const v = variantTokens(notifStyle);
  const dark = notifStyle === 'haunt';
  const bg = dark
    ? 'radial-gradient(120% 90% at 50% 12%, #2F4A37, #141F18 70%)'
    : 'var(--eggshell)';
  const fg = dark ? '#F1EEE3' : 'var(--ink)';
  const sub = dark ? 'rgba(241,238,227,0.65)' : 'var(--ink-soft)';
  const ghostColor = notifStyle === 'tabloid' ? 'var(--clay)' : (dark ? 'var(--mint)' : 'var(--forest)');
  const body = txn.say[tone];
  const diff = txn.amt;

  return (
    <div style={{
      position: 'absolute', inset: 0, zIndex: 70, borderRadius: 48, overflow: 'hidden',
      background: bg, animation: 'overlayIn .3s both',
      display: 'flex', flexDirection: 'column',
    }}>
      <div style={{ paddingTop: 18 }}><IOSStatusBar dark={dark} /></div>

      <div style={{ flex: 1, display: 'flex', flexDirection: 'column', justifyContent: 'center', padding: '0 30px', textAlign: 'center' }}>
        <div style={{ animation: 'spectreShudder .6s .1s both' }}>
          <Ghost mood={txn.mood === 'proud' ? 'smug' : txn.mood} size={150} color={ghostColor} float={false} style={{ margin: '0 auto' }} />
        </div>

        <div style={{
          marginTop: 18, alignSelf: 'center',
          fontSize: 12.5, fontWeight: 800, letterSpacing: 2, textTransform: 'uppercase',
          color: notifStyle === 'tabloid' ? 'var(--clay)' : (dark ? 'var(--mint)' : 'var(--forest)'),
        }}>{notifStyle === 'tabloid' ? 'Caught red-handed' : 'Specter is watching'}</div>

        <div className={notifStyle === 'receipt' ? 'mono' : ''} style={{
          marginTop: 12, fontSize: notifStyle === 'tabloid' ? 30 : 25, fontWeight: notifStyle === 'receipt' ? 600 : 800,
          letterSpacing: notifStyle === 'tabloid' ? -1 : -0.5, lineHeight: 1.22, color: fg, textWrap: 'pretty',
        }}>{body}</div>

        <div style={{ marginTop: 22, display: 'flex', justifyContent: 'center', gap: 10, flexWrap: 'wrap' }}>
          <div style={{ background: dark ? 'rgba(255,255,255,0.08)' : 'var(--paper)', border: dark ? '1px solid rgba(255,255,255,0.12)' : '1px solid var(--paper-edge)', borderRadius: 14, padding: '10px 16px' }}>
            <div style={{ fontSize: 11, color: sub, fontWeight: 700, letterSpacing: 0.5 }}>SPENT</div>
            <div className="mono" style={{ fontSize: 20, fontWeight: 600, color: fg }}>{money(diff)}</div>
          </div>
          <div style={{ background: dark ? 'rgba(255,255,255,0.08)' : 'var(--paper)', border: dark ? '1px solid rgba(255,255,255,0.12)' : '1px solid var(--paper-edge)', borderRadius: 14, padding: '10px 16px' }}>
            <div style={{ fontSize: 11, color: sub, fontWeight: 700, letterSpacing: 0.5 }}>IF INVESTED · 30Y</div>
            <div className="mono" style={{ fontSize: 20, fontWeight: 600, color: notifStyle === 'tabloid' ? 'var(--clay)' : (dark ? 'var(--mint)' : 'var(--forest)') }}>{money(txn.future, 0)}</div>
          </div>
        </div>
      </div>

      <div style={{ padding: '0 26px 40px', display: 'flex', flexDirection: 'column', gap: 11 }}>
        <Btn variant={notifStyle === 'tabloid' ? 'danger' : (dark ? 'soft' : 'primary')} size="lg" full
          onClick={onInvest} icon={<Icon name="invest" size={20} sw={2.4} />}>
          Invest {money(diff)} instead
        </Btn>
        <button onClick={onDismiss} style={{
          background: 'transparent', border: 'none', cursor: 'pointer', fontFamily: 'inherit',
          color: sub, fontWeight: 700, fontSize: 14.5, padding: 6,
        }}>Ignore it (cowardly)</button>
      </div>
    </div>
  );
}

Object.assign(window, { LockScreen, ShameOverlay, GhostGlyph, variantTokens, PushCard });
