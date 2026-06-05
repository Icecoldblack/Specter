// screen-home.jsx — the "Haunt" dashboard with your Specter Score
// Exports: HomeScreen
// props: tone, score, setTab, openShame(txn), openLock

function ScoreRing({ score, mood }) {
  const R = 86, C = 2 * Math.PI * R;
  const pct = score / 100;
  const accent = score < 40 ? 'var(--clay)' : 'var(--accent, var(--forest))';
  return (
    <div style={{ position: 'relative', width: 210, height: 210, margin: '0 auto' }}>
      <svg width="210" height="210" viewBox="0 0 210 210" style={{ transform: 'rotate(-90deg)' }}>
        <circle cx="105" cy="105" r={R} fill="none" stroke="var(--mint-wash)" strokeWidth="14" />
        <circle cx="105" cy="105" r={R} fill="none" stroke={accent} strokeWidth="14" strokeLinecap="round"
          strokeDasharray={C} strokeDashoffset={C * (1 - pct)} style={{ transition: 'stroke-dashoffset 1s ease' }} />
      </svg>
      <div style={{ position: 'absolute', inset: 0, display: 'flex', flexDirection: 'column', alignItems: 'center', justifyContent: 'center' }}>
        <Ghost mood={mood} size={92} color={score < 40 ? 'var(--clay)' : 'var(--forest)'} />
      </div>
    </div>
  );
}

function HauntRow({ txn, tone, onClick }) {
  return (
    <button onClick={onClick} style={{
      width: '100%', textAlign: 'left', cursor: 'pointer', fontFamily: 'inherit',
      display: 'flex', gap: 13, alignItems: 'center', padding: '13px 14px',
      background: 'transparent', border: 'none', borderTop: '1px solid var(--paper-edge)',
    }}>
      <div style={{ width: 42, height: 42, borderRadius: 12, background: txn.good ? 'var(--mint-wash)' : 'var(--eggshell-2)', flexShrink: 0, display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
        <Ghost mood={txn.mood} size={30} float={false} color={txn.good ? 'var(--forest)' : (txn.mood === 'furious' ? 'var(--clay)' : 'var(--forest)')} />
      </div>
      <div style={{ flex: 1, minWidth: 0 }}>
        <div style={{ display: 'flex', justifyContent: 'space-between', gap: 8 }}>
          <span style={{ fontWeight: 700, fontSize: 14.5 }}>{txn.merchant}</span>
          <span className="mono" style={{ fontWeight: 600, fontSize: 14.5, color: txn.good ? 'var(--forest)' : 'var(--ink)' }}>{txn.good ? '' : '−'}{money(txn.amt)}</span>
        </div>
        <div style={{ fontSize: 12.8, color: 'var(--ink-soft)', marginTop: 2, lineHeight: 1.35, overflow: 'hidden', textOverflow: 'ellipsis', display: '-webkit-box', WebkitLineClamp: 1, WebkitBoxOrient: 'vertical' }}>{txn.say[tone]}</div>
      </div>
    </button>
  );
}

function HomeScreen({ tone, score, setTab, openShame, openLock }) {
  const mood = moodForScore(score);
  const verdict = homeVerdict(tone);
  const wasted = 247;
  const ifInvested = 18420;
  const haunts = [TRANSACTIONS[0], TRANSACTIONS[2], TRANSACTIONS[5]];

  return (
    <div className="noscroll" style={{ height: '100%', overflowY: 'auto', paddingBottom: 120 }}>
      <div style={{ paddingTop: 64 }}>
        <AppHeader subtitle="Tuesday, June 3" title="Good morning."
          right={
            <button onClick={openLock} style={{ background: 'var(--paper)', border: '1px solid var(--paper-edge)', borderRadius: 14, padding: '8px 12px', cursor: 'pointer', fontFamily: 'inherit', display: 'flex', alignItems: 'center', gap: 6, color: 'var(--ink-soft)', fontWeight: 700, fontSize: 12.5 }}>
              <Icon name="bell" size={16} /> Lock screen
            </button>
          } />
      </div>

      <div style={{ padding: '0 18px', display: 'flex', flexDirection: 'column', gap: 14 }}>
        {/* score card */}
        <Card pad={22} style={{ textAlign: 'center', animation: 'fadeUp .5s both' }}>
          <SectionLabel>Your Specter Score</SectionLabel>
          <ScoreRing score={score} mood={mood} />
          <div style={{ display: 'flex', alignItems: 'baseline', justifyContent: 'center', gap: 6, marginTop: -6 }}>
            <span className="mono" style={{ fontSize: 40, fontWeight: 600, color: score < 40 ? 'var(--clay)' : 'var(--forest-deep)' }}>{score}</span>
            <span style={{ fontSize: 16, color: 'var(--ink-soft)', fontWeight: 600 }}>/ 100</span>
          </div>
          <div style={{ fontSize: 18.5, fontWeight: 800, letterSpacing: -0.4, marginTop: 10, lineHeight: 1.25, textWrap: 'pretty' }}>{verdict.line}</div>
          <div style={{ fontSize: 13.5, color: 'var(--ink-soft)', marginTop: 5 }}>{verdict.sub}</div>
        </Card>

        {/* waste -> invest */}
        <div style={{ display: 'flex', gap: 14 }}>
          <Card pad={16} style={{ flex: 1 }}>
            <SectionLabel style={{ fontSize: 11 }}>Wasted this week</SectionLabel>
            <div className="mono" style={{ fontSize: 26, fontWeight: 600, color: 'var(--clay)', marginTop: 8 }}>{money(wasted)}</div>
            <div style={{ fontSize: 12, color: 'var(--ink-soft)', marginTop: 2 }}>on things you forgot already</div>
          </Card>
          <Card pad={16} style={{ flex: 1 }}>
            <SectionLabel style={{ fontSize: 11 }}>Had you invested</SectionLabel>
            <div className="mono" style={{ fontSize: 26, fontWeight: 600, color: 'var(--forest)', marginTop: 8 }}>{money(ifInvested, 0)}</div>
            <div style={{ fontSize: 12, color: 'var(--ink-soft)', marginTop: 2 }}>by 2056, at 7% / yr</div>
          </Card>
        </div>

        {/* redemption CTA */}
        <Card pad={18} style={{ background: 'linear-gradient(150deg, var(--forest), var(--forest-deep))', border: 'none' }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: 14 }}>
            <div style={{ flex: 1 }}>
              <div style={{ color: '#fff', fontWeight: 800, fontSize: 17, letterSpacing: -0.3 }}>Redeem yourself.</div>
              <div style={{ color: 'rgba(255,255,255,0.72)', fontSize: 13.5, marginTop: 3, lineHeight: 1.35 }}>Move this week’s waste into your portfolio. I’ll stop glaring.</div>
            </div>
          </div>
          <Btn variant="soft" full size="md" style={{ marginTop: 14 }} onClick={() => setTab('invest')} icon={<Icon name="invest" size={19} sw={2.4} />}>
            Invest {money(wasted)} now
          </Btn>
        </Card>

        {/* latest hauntings */}
        <div>
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', padding: '6px 4px 8px' }}>
            <SectionLabel>Latest hauntings</SectionLabel>
            <button onClick={() => setTab('feed')} style={{ background: 'none', border: 'none', cursor: 'pointer', fontFamily: 'inherit', color: 'var(--forest)', fontWeight: 700, fontSize: 13 }}>See all</button>
          </div>
          <Card pad={0} style={{ overflow: 'hidden' }}>
            {haunts.map((t, i) => (
              <div key={t.id} style={{ borderTop: i === 0 ? 'none' : undefined }}>
                <HauntRow txn={t} tone={tone} onClick={() => openShame(t)} />
              </div>
            ))}
          </Card>
          <div style={{ textAlign: 'center', fontSize: 12, color: 'var(--ink-soft)', marginTop: 10, fontWeight: 600 }}>
            Tap a haunting to face Specter →
          </div>
        </div>
      </div>
    </div>
  );
}

Object.assign(window, { HomeScreen });
