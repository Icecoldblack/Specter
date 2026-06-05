// app.jsx — Specter shell: navigation, overlays, tweaks
const TWEAK_DEFAULTS = /*EDITMODE-BEGIN*/{
  "tone": "spicy",
  "notifStyle": "haunt",
  "score": 38,
  "accent": "#3F6B4F"
}/*EDITMODE-END*/;

const TONE_TO_LABEL = { mild: 'Gentle', spicy: 'Sarcastic', brutal: 'Brutal' };
const LABEL_TO_TONE = { Gentle: 'mild', Sarcastic: 'spicy', Brutal: 'brutal' };
const NS_TO_LABEL = { minimal: 'Minimal', haunt: 'Haunt', receipt: 'Receipt', tabloid: 'Tabloid' };
const LABEL_TO_NS = { Minimal: 'minimal', Haunt: 'haunt', Receipt: 'receipt', Tabloid: 'tabloid' };

function App() {
  const [t, setTweak] = useTweaks(TWEAK_DEFAULTS);

  const [onboarded, setOnboarded] = React.useState(() => localStorage.getItem('spectre_onboarded') === '1');
  const [tab, setTab] = React.useState(() => localStorage.getItem('spectre_tab') || 'home');
  const [overlay, setOverlay] = React.useState(null); // { txn }
  const [showLock, setShowLock] = React.useState(false);
  const [autoInvest, setAutoInvest] = React.useState(true);
  const [onbKey, setOnbKey] = React.useState(0);

  React.useEffect(() => { localStorage.setItem('spectre_tab', tab); }, [tab]);
  React.useEffect(() => { localStorage.setItem('spectre_onboarded', onboarded ? '1' : '0'); }, [onboarded]);

  const setTone = v => setTweak('tone', v);
  const openShame = txn => setOverlay({ txn });
  const firstSin = TRANSACTIONS.find(x => !x.good);

  // Navigation hook for PPTX export / external driving
  React.useEffect(() => {
    window.__specter = {
      screen: (name) => { setOverlay(null); setShowLock(false); setOnboarded(true); setTab(name); },
      onboarding: () => { setOverlay(null); setShowLock(false); setOnbKey(k => k + 1); setOnboarded(false); },
      shame: () => { setShowLock(false); setOnboarded(true); setOverlay({ txn: firstSin }); },
      lock: () => { setOverlay(null); setOnboarded(true); setShowLock(true); },
    };
  }, [firstSin]);

  const screens = {
    home: <HomeScreen tone={t.tone} score={t.score} setTab={setTab} openShame={openShame} openLock={() => setShowLock(true)} />,
    feed: <FeedScreen tone={t.tone} openShame={openShame} />,
    invest: <InvestScreen tone={t.tone} autoInvest={autoInvest} setAutoInvest={setAutoInvest} />,
    streaks: <StreaksScreen tone={t.tone} />,
  };

  return (
    <div style={{ '--accent': t.accent, position: 'relative' }}>
      <div id="specter-frame" style={{ width: 402, height: 874 }}>
      <IOSDevice>
        <div style={{ position: 'absolute', inset: 0, background: 'var(--eggshell)', overflow: 'hidden' }}>
          {!onboarded ? (
            <Onboarding key={onbKey} tone={t.tone} setTone={setTone} onDone={() => { setOnboarded(true); setTab('home'); }} />
          ) : (
            <>
              <div key={tab} style={{ height: '100%', animation: 'fadeUp .35s both' }}>
                {screens[tab]}
              </div>
              <TabBar tab={tab} setTab={setTab} />
            </>
          )}

          {showLock && (
            <LockScreen tone={t.tone} notifStyle={t.notifStyle} onDismiss={() => setShowLock(false)} />
          )}
          {overlay && (
            <ShameOverlay txn={overlay.txn} tone={t.tone} notifStyle={t.notifStyle}
              onInvest={() => { setOverlay(null); setOnboarded(true); setTab('invest'); }}
              onDismiss={() => setOverlay(null)} />
          )}
        </div>
      </IOSDevice>
      </div>

      <TweaksPanel>
        <TweakSection label="Personality" />
        <TweakRadio label="Shame level" value={TONE_TO_LABEL[t.tone]} options={['Gentle', 'Sarcastic', 'Brutal']}
          onChange={v => setTweak('tone', LABEL_TO_TONE[v])} />
        <TweakSlider label="Specter Score" value={t.score} min={0} max={100} step={1}
          onChange={v => setTweak('score', v)} />

        <TweakSection label="Notification style" />
        <TweakSelect label="Style" value={NS_TO_LABEL[t.notifStyle]} options={['Minimal', 'Haunt', 'Receipt', 'Tabloid']}
          onChange={v => setTweak('notifStyle', LABEL_TO_NS[v])} />
        <TweakButton label="Trigger a shame moment" onClick={() => { setOnboarded(true); setOverlay({ txn: firstSin }); }} />
        <TweakButton label="Preview lock screen" onClick={() => { setOnboarded(true); setShowLock(true); }} secondary />

        <TweakSection label="Theme" />
        <TweakColor label="Accent" value={t.accent}
          options={['#3F6B4F', '#2A4A37', '#6E9B79', '#4F7A5C']}
          onChange={v => setTweak('accent', v)} />

        <TweakSection label="Flow" />
        <TweakButton label="Replay onboarding" secondary
          onClick={() => { setOverlay(null); setShowLock(false); setOnbKey(k => k + 1); setOnboarded(false); }} />
      </TweaksPanel>
    </div>
  );
}

ReactDOM.createRoot(document.getElementById('root')).render(<App />);
