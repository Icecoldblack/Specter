// screen-invest.jsx — "Redeem": portfolio + redemption mechanics
// Exports: InvestScreen
// props: tone, autoInvest, setAutoInvest

function GrowthChart({ color = 'var(--forest)' }) {
  // monthly portfolio values (rising, with the typical wobble)
  const pts = [820, 1010, 980, 1320, 1560, 1490, 1880, 2240, 2390, 2980, 3460, 4182];
  const W = 320, H = 130, pad = 6;
  const min = Math.min(...pts) * 0.9, max = Math.max(...pts) * 1.04;
  const x = i => pad + (i / (pts.length - 1)) * (W - pad * 2);
  const y = v => H - pad - ((v - min) / (max - min)) * (H - pad * 2);
  const line = pts.map((v, i) => `${i === 0 ? 'M' : 'L'} ${x(i).toFixed(1)} ${y(v).toFixed(1)}`).join(' ');
  const area = `${line} L ${x(pts.length - 1).toFixed(1)} ${H} L ${x(0).toFixed(1)} ${H} Z`;
  return (
    <svg width="100%" viewBox={`0 0 ${W} ${H}`} preserveAspectRatio="none" style={{ display: 'block', height: 130 }}>
      <defs>
        <linearGradient id="gfill" x1="0" y1="0" x2="0" y2="1">
          <stop offset="0%" stopColor={color} stopOpacity="0.28" />
          <stop offset="100%" stopColor={color} stopOpacity="0" />
        </linearGradient>
      </defs>
      <path d={area} fill="url(#gfill)" />
      <path d={line} fill="none" stroke={color} strokeWidth="2.5" strokeLinecap="round" strokeLinejoin="round" />
      <circle cx={x(pts.length - 1)} cy={y(pts[pts.length - 1])} r="4.5" fill={color} stroke="var(--paper)" strokeWidth="2.5" />
    </svg>
  );
}

function Holding({ name, ticker, pct, value, color, note }) {
  return (
    <div style={{ display: 'flex', alignItems: 'center', gap: 13, padding: '13px 14px', borderTop: '1px solid var(--paper-edge)' }}>
      <div style={{ width: 38, height: 38, borderRadius: 11, background: color, color: '#fff', display: 'flex', alignItems: 'center', justifyContent: 'center', fontWeight: 800, fontSize: 12, flexShrink: 0, letterSpacing: 0.3 }}>{ticker}</div>
      <div style={{ flex: 1, minWidth: 0 }}>
        <div style={{ fontWeight: 700, fontSize: 14.5 }}>{name}</div>
        <div style={{ fontSize: 12.2, color: 'var(--ink-soft)', marginTop: 1 }}>{note}</div>
      </div>
      <div style={{ textAlign: 'right' }}>
        <div className="mono" style={{ fontWeight: 600, fontSize: 14.5 }}>{money(value)}</div>
        <div style={{ fontSize: 12, color: 'var(--ink-soft)' }}>{pct}%</div>
      </div>
    </div>
  );
}

function InvestScreen({ tone, autoInvest, setAutoInvest }) {
  const total = 4182.55;
  const praise = {
    mild: 'See? You can be trusted. Occasionally.',
    spicy: 'Look at you, acting like someone with a future.',
    brutal: 'Finally. The bare minimum. But I’ll allow a nod.',
  }[tone];

  return (
    <div className="noscroll" style={{ height: '100%', overflowY: 'auto', paddingBottom: 120 }}>
      <div style={{ paddingTop: 64 }}>
        <AppHeader subtitle="Redemption" title="Portfolio" />
      </div>

      <div style={{ padding: '0 18px', display: 'flex', flexDirection: 'column', gap: 14 }}>
        {/* value + chart */}
        <Card pad={20}>
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start' }}>
            <div>
              <SectionLabel>Total value</SectionLabel>
              <div className="mono" style={{ fontSize: 38, fontWeight: 600, letterSpacing: -1, marginTop: 6 }}>{money(total)}</div>
              <div style={{ display: 'flex', gap: 8, alignItems: 'center', marginTop: 4 }}>
                <Tag color="var(--forest)" bg="var(--mint-wash)"><Icon name="invest" size={13} sw={2.6} /> +18.4%</Tag>
                <span style={{ fontSize: 12.5, color: 'var(--ink-soft)' }}>all time</span>
              </div>
            </div>
            <Ghost mood="proud" size={66} color="var(--forest)" />
          </div>
          <div style={{ marginTop: 14 }}><GrowthChart /></div>
        </Card>

        {/* specter praise */}
        <div style={{ display: 'flex', gap: 12, alignItems: 'center', background: 'var(--mint-wash)', borderRadius: 'var(--r-md)', padding: '14px 16px' }}>
          <Ghost mood="proud" size={40} float={false} color="var(--forest)" />
          <div style={{ fontSize: 14, fontWeight: 600, color: 'var(--forest-deep)', lineHeight: 1.4 }}>{praise}</div>
        </div>

        {/* guilt invested */}
        <div style={{ display: 'flex', gap: 14 }}>
          <Card pad={16} style={{ flex: 1 }}>
            <SectionLabel style={{ fontSize: 11 }}>Guilt invested</SectionLabel>
            <div className="mono" style={{ fontSize: 24, fontWeight: 600, color: 'var(--forest)', marginTop: 8 }}>{money(247, 0)}</div>
            <div style={{ fontSize: 12, color: 'var(--ink-soft)', marginTop: 2 }}>this month, from shame</div>
          </Card>
          <Card pad={16} style={{ flex: 1 }}>
            <SectionLabel style={{ fontSize: 11 }}>Prompts obeyed</SectionLabel>
            <div className="mono" style={{ fontSize: 24, fontWeight: 600, marginTop: 8 }}>14<span style={{ fontSize: 15, color: 'var(--ink-soft)' }}>/19</span></div>
            <div style={{ fontSize: 12, color: 'var(--ink-soft)', marginTop: 2 }}>74% compliance</div>
          </Card>
        </div>

        {/* auto-invest toggle */}
        <Card pad={16}>
          <div style={{ display: 'flex', alignItems: 'center', gap: 14 }}>
            <div style={{ flex: 1 }}>
              <div style={{ fontWeight: 800, fontSize: 15.5 }}>Shame-to-Invest</div>
              <div style={{ fontSize: 13, color: 'var(--ink-soft)', marginTop: 3, lineHeight: 1.4 }}>Every time you ignore me, I auto-move that amount into your portfolio. You’re welcome.</div>
            </div>
            <button onClick={() => setAutoInvest(!autoInvest)} style={{
              width: 52, height: 31, borderRadius: 999, border: 'none', cursor: 'pointer', flexShrink: 0,
              background: autoInvest ? 'var(--forest)' : 'var(--eggshell-2)', position: 'relative', transition: 'background .2s',
            }}>
              <span style={{ position: 'absolute', top: 3, left: autoInvest ? 24 : 3, width: 25, height: 25, borderRadius: 999, background: '#fff', boxShadow: '0 1px 3px rgba(0,0,0,0.25)', transition: 'left .2s' }} />
            </button>
          </div>
        </Card>

        {/* holdings */}
        <div>
          <SectionLabel style={{ padding: '6px 4px 8px' }}>Holdings</SectionLabel>
          <Card pad={0} style={{ overflow: 'hidden' }}>
            <div style={{ borderTop: 'none' }}>
              <Holding ticker="VTI" name="Total US Market" note="The boring backbone" pct="58" value={2425.88} color="var(--forest)" />
            </div>
            <Holding ticker="VXUS" name="International" note="Hedging your bets" pct="22" value={920.16} color="var(--sage)" />
            <Holding ticker="BND" name="Bonds" note="For when you panic" pct="12" value={501.91} color="var(--ink-soft)" />
            <Holding ticker="SPT" name="The Spite Fund" note="Every skipped latte, compounding" pct="8" value={334.60} color="var(--clay)" />
          </Card>
        </div>
      </div>
    </div>
  );
}

Object.assign(window, { InvestScreen });
