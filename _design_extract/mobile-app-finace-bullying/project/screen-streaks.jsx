// screen-streaks.jsx — discipline streaks + (dubious) achievements
// Exports: StreaksScreen
// props: tone

function Badge({ icon, name, desc, earned, shameful }) {
  const ring = shameful ? 'var(--clay)' : 'var(--forest)';
  return (
    <div style={{
      background: earned ? 'var(--paper)' : 'var(--eggshell-2)',
      border: `1px solid ${earned ? 'var(--paper-edge)' : 'transparent'}`,
      borderRadius: 'var(--r-md)', padding: '16px 14px', textAlign: 'center',
      opacity: earned ? 1 : 0.55, boxShadow: earned ? 'var(--shadow-card)' : 'none',
    }}>
      <div style={{
        width: 52, height: 52, borderRadius: 999, margin: '0 auto',
        background: earned ? (shameful ? 'var(--clay-wash)' : 'var(--mint-wash)') : 'rgba(0,0,0,0.05)',
        display: 'flex', alignItems: 'center', justifyContent: 'center',
        color: earned ? ring : 'var(--ink-soft)',
      }}>
        {earned ? <Icon name={icon} size={26} sw={2.2} /> : <Icon name="lock" size={22} />}
      </div>
      <div style={{ fontWeight: 800, fontSize: 13.5, marginTop: 10, letterSpacing: -0.2 }}>{name}</div>
      <div style={{ fontSize: 11.5, color: 'var(--ink-soft)', marginTop: 3, lineHeight: 1.35 }}>{desc}</div>
    </div>
  );
}

function StreaksScreen({ tone }) {
  const days = [
    { d: 'M', ok: true }, { d: 'T', ok: true }, { d: 'W', ok: true },
    { d: 'T', ok: false }, { d: 'F', ok: true }, { d: 'S', ok: true }, { d: 'S', ok: true },
  ];
  const taunt = {
    mild: 'Twelve days. A respectable little streak. Don’t get cocky.',
    spicy: 'Twelve days clean. I almost don’t recognize you. Almost.',
    brutal: 'Twelve days. One latte and we’re back to zero. No pressure.',
  }[tone];

  return (
    <div className="noscroll" style={{ height: '100%', overflowY: 'auto', paddingBottom: 120 }}>
      <div style={{ paddingTop: 64 }}>
        <AppHeader subtitle="Discipline" title="Streaks" />
      </div>

      <div style={{ padding: '0 18px', display: 'flex', flexDirection: 'column', gap: 14 }}>
        {/* streak hero */}
        <Card pad={22} style={{ textAlign: 'center', background: 'linear-gradient(160deg, var(--forest-deep), #20382B)', border: 'none' }}>
          <Ghost mood="proud" size={84} color="var(--mint)" style={{ margin: '0 auto' }} />
          <div style={{ display: 'flex', alignItems: 'baseline', justifyContent: 'center', gap: 8, marginTop: 6 }}>
            <Icon name="bolt" size={30} stroke="var(--gold)" />
            <span className="mono" style={{ fontSize: 54, fontWeight: 600, color: '#fff', lineHeight: 1 }}>12</span>
          </div>
          <div style={{ color: '#fff', fontWeight: 800, fontSize: 17, marginTop: 4 }}>days without a stupid purchase</div>
          <div style={{ color: 'rgba(255,255,255,0.62)', fontSize: 13, marginTop: 6, lineHeight: 1.4, maxWidth: 280, marginInline: 'auto' }}>{taunt}</div>

          {/* week dots */}
          <div style={{ display: 'flex', justifyContent: 'center', gap: 10, marginTop: 18 }}>
            {days.map((dd, i) => (
              <div key={i} style={{ textAlign: 'center' }}>
                <div style={{
                  width: 30, height: 30, borderRadius: 999, display: 'flex', alignItems: 'center', justifyContent: 'center',
                  background: dd.ok ? 'var(--mint)' : 'rgba(176,86,59,0.9)', color: dd.ok ? 'var(--forest-deep)' : '#fff',
                }}>
                  {dd.ok ? <Icon name="check" size={16} sw={3} /> : <Icon name="x" size={14} sw={3} />}
                </div>
                <div style={{ fontSize: 11, color: 'rgba(255,255,255,0.55)', marginTop: 5, fontWeight: 700 }}>{dd.d}</div>
              </div>
            ))}
          </div>
        </Card>

        {/* best streak / saved */}
        <div style={{ display: 'flex', gap: 14 }}>
          <Card pad={16} style={{ flex: 1 }}>
            <SectionLabel style={{ fontSize: 11 }}>Longest streak</SectionLabel>
            <div className="mono" style={{ fontSize: 24, fontWeight: 600, marginTop: 8 }}>21 <span style={{ fontSize: 14, color: 'var(--ink-soft)' }}>days</span></div>
          </Card>
          <Card pad={16} style={{ flex: 1 }}>
            <SectionLabel style={{ fontSize: 11 }}>Resisted</SectionLabel>
            <div className="mono" style={{ fontSize: 24, fontWeight: 600, color: 'var(--forest)', marginTop: 8 }}>{money(612, 0)}</div>
          </Card>
        </div>

        {/* achievements */}
        <SectionLabel style={{ padding: '6px 4px 2px' }}>Trophies & accusations</SectionLabel>
        <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 12 }}>
          <Badge icon="check" name="Latte Abstainer" desc="7 days, no café" earned />
          <Badge icon="bolt" name="Impulse Slayer" desc="Killed 5 carts mid-checkout" earned />
          <Badge icon="invest" name="The Spite Fund" desc="$300 invested out of spite" earned />
          <Badge icon="skull" name="The Coward" desc="Ignored 3 of my prompts" earned shameful />
          <Badge icon="streak" name="30-Day Monk" desc="A full month of restraint" earned={false} />
          <Badge icon="card" name="Cold Turkey" desc="Freeze all cards for a week" earned={false} />
        </div>

        <div style={{ textAlign: 'center', fontSize: 12, color: 'var(--ink-soft)', padding: '4px 0 8px', fontWeight: 600 }}>
          Specter awards trophies grudgingly.
        </div>
      </div>
    </div>
  );
}

Object.assign(window, { StreaksScreen });
