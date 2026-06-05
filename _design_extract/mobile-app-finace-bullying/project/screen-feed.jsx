// screen-feed.jsx — spending feed, every transaction judged
// Exports: FeedScreen
// props: tone, openShame(txn)

function FeedCard({ txn, tone, openShame }) {
  const angry = txn.mood === 'furious';
  const accent = txn.good ? 'var(--forest)' : (angry ? 'var(--clay)' : 'var(--forest)');
  return (
    <Card pad={0} style={{ overflow: 'hidden' }}>
      <div style={{ padding: '15px 16px 14px' }}>
        <div style={{ display: 'flex', gap: 12, alignItems: 'flex-start' }}>
          <div style={{ width: 46, height: 46, borderRadius: 13, background: txn.good ? 'var(--mint-wash)' : 'var(--eggshell-2)', flexShrink: 0, display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
            <Ghost mood={txn.mood} size={32} float={false} color={accent} />
          </div>
          <div style={{ flex: 1, minWidth: 0 }}>
            <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'baseline', gap: 8 }}>
              <span style={{ fontWeight: 800, fontSize: 16, letterSpacing: -0.3 }}>{txn.merchant}</span>
              <span className="mono" style={{ fontWeight: 600, fontSize: 16, color: txn.good ? 'var(--forest)' : 'var(--ink)' }}>{txn.good ? '' : '−'}{money(txn.amt)}</span>
            </div>
            <div style={{ display: 'flex', gap: 8, alignItems: 'center', marginTop: 6 }}>
              <Tag color={txn.good ? 'var(--forest)' : (angry ? 'var(--clay)' : 'var(--forest)')} bg={txn.good ? 'var(--mint-wash)' : (angry ? 'var(--clay-wash)' : 'var(--mint-wash)')}>{txn.cat}</Tag>
              <span style={{ fontSize: 12, color: 'var(--ink-soft)' }}>{txn.time}</span>
            </div>
          </div>
        </div>

        {/* commentary speech */}
        <div style={{
          marginTop: 12, background: txn.good ? 'var(--mint-wash)' : 'var(--eggshell-2)',
          borderRadius: 14, padding: '11px 14px', position: 'relative',
        }}>
          <div style={{ fontSize: 14, lineHeight: 1.45, color: 'var(--ink)', textWrap: 'pretty' }}>
            <span style={{ fontWeight: 800, color: accent }}>Specter:</span> {txn.say[tone]}
          </div>
        </div>
      </div>

      {/* footer action */}
      {!txn.good && (
        <button onClick={() => openShame(txn)} style={{
          width: '100%', border: 'none', borderTop: '1px solid var(--paper-edge)', cursor: 'pointer',
          background: 'transparent', fontFamily: 'inherit', padding: '12px 16px',
          display: 'flex', alignItems: 'center', justifyContent: 'space-between',
        }}>
          <span style={{ fontSize: 12.5, color: 'var(--ink-soft)', fontWeight: 600, whiteSpace: 'nowrap' }}>
            → <span className="mono" style={{ color: accent, fontWeight: 600 }}>{money(txn.future, 0)}</span> by 2056
          </span>
          <span style={{ display: 'inline-flex', alignItems: 'center', gap: 5, color: accent, fontWeight: 800, fontSize: 13 }}>
            Atone <Icon name="arrowR" size={16} sw={2.4} />
          </span>
        </button>
      )}
    </Card>
  );
}

function FeedScreen({ tone, openShame }) {
  const judged = TRANSACTIONS.filter(t => !t.good).reduce((s, t) => s + t.amt, 0);
  return (
    <div className="noscroll" style={{ height: '100%', overflowY: 'auto', paddingBottom: 120 }}>
      <div style={{ paddingTop: 64 }}>
        <AppHeader subtitle="Every swipe, witnessed" title="The Feed" />
      </div>

      <div style={{ padding: '0 18px', display: 'flex', flexDirection: 'column', gap: 14 }}>
        {/* tally banner */}
        <div style={{
          background: 'var(--forest-deep)', borderRadius: 'var(--r-md)', padding: '16px 18px',
          display: 'flex', alignItems: 'center', gap: 14,
        }}>
          <Ghost mood="smug" size={48} float={false} color="var(--mint)" />
          <div style={{ flex: 1 }}>
            <div style={{ color: 'rgba(255,255,255,0.65)', fontSize: 12.5, fontWeight: 700, letterSpacing: 0.4, textTransform: 'uppercase' }}>Judged this week</div>
            <div className="mono" style={{ color: '#fff', fontSize: 28, fontWeight: 600, marginTop: 2 }}>{money(judged)}</div>
          </div>
          <div style={{ textAlign: 'right', color: 'rgba(255,255,255,0.55)', fontSize: 12, lineHeight: 1.4, maxWidth: 96 }}>
            6 crimes, 1 act of decency
          </div>
        </div>

        {TRANSACTIONS.map(t => <FeedCard key={t.id} txn={t} tone={tone} openShame={openShame} />)}

        <div style={{ textAlign: 'center', fontSize: 12, color: 'var(--ink-soft)', padding: '4px 0 8px' }}>
          Specter reviewed 7 transactions. It has opinions on all of them.
        </div>
      </div>
    </div>
  );
}

Object.assign(window, { FeedScreen });
