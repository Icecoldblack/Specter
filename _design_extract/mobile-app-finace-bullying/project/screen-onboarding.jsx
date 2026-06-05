// screen-onboarding.jsx — link spending + set shame sensitivity
// Exports: Onboarding
// props: tone, setTone, onDone

function OnbDots({ step, total }) {
  return (
    <div style={{ display: 'flex', gap: 7, justifyContent: 'center' }}>
      {Array.from({ length: total }).map((_, i) => (
        <span key={i} style={{
          width: i === step ? 22 : 7, height: 7, borderRadius: 999,
          background: i === step ? 'var(--forest)' : 'var(--paper-edge)', transition: 'all .25s',
        }} />
      ))}
    </div>
  );
}

function BankRow({ name, sel, onClick }) {
  const initials = name.split(' ').map(w => w[0]).join('').slice(0, 2);
  return (
    <button onClick={onClick} style={{
      width: '100%', textAlign: 'left', cursor: 'pointer', fontFamily: 'inherit',
      display: 'flex', alignItems: 'center', gap: 13, padding: '13px 15px',
      background: 'transparent', border: 'none', borderTop: '1px solid var(--paper-edge)',
    }}>
      <div style={{ width: 38, height: 38, borderRadius: 11, background: sel ? 'var(--forest)' : 'var(--eggshell-2)', color: sel ? '#fff' : 'var(--ink-soft)', display: 'flex', alignItems: 'center', justifyContent: 'center', fontWeight: 800, fontSize: 13 }}>{initials}</div>
      <span style={{ flex: 1, fontWeight: 700, fontSize: 15 }}>{name}</span>
      <span style={{
        width: 24, height: 24, borderRadius: 999, border: sel ? 'none' : '2px solid var(--paper-edge)',
        background: sel ? 'var(--forest)' : 'transparent', display: 'flex', alignItems: 'center', justifyContent: 'center', color: '#fff',
      }}>{sel && <Icon name="check" size={15} sw={3} />}</span>
    </button>
  );
}

function Onboarding({ tone, setTone, onDone }) {
  const [step, setStep] = React.useState(0);
  const [banks, setBanks] = React.useState({});
  const [judge, setJudge] = React.useState(true);
  const toggleBank = n => setBanks(b => ({ ...b, [n]: !b[n] }));
  const anyBank = Object.values(banks).some(Boolean);
  const TOTAL = 4;

  const wrap = (children) => (
    <div style={{ height: '100%', display: 'flex', flexDirection: 'column', padding: '0 26px' }}>
      <div style={{ paddingTop: 70, paddingBottom: 18 }}><OnbDots step={step} total={TOTAL} /></div>
      <div className="noscroll" style={{ flex: 1, overflowY: 'auto', display: 'flex', flexDirection: 'column' }}>{children}</div>
    </div>
  );

  // STEP 0 — intro
  if (step === 0) return wrap(
    <div style={{ flex: 1, display: 'flex', flexDirection: 'column', justifyContent: 'center', textAlign: 'center', animation: 'fadeUp .5s both' }}>
      <Ghost mood="smug" size={150} style={{ margin: '0 auto' }} />
      <div style={{ fontSize: 13, fontWeight: 800, letterSpacing: 3, textTransform: 'uppercase', color: 'var(--forest)', marginTop: 24 }}>Specter</div>
      <h1 style={{ fontSize: 30, fontWeight: 800, letterSpacing: -1, margin: '12px 0 0', lineHeight: 1.15, textWrap: 'balance' }}>
        I’m going to watch every dollar you waste.
      </h1>
      <p style={{ fontSize: 15.5, color: 'var(--ink-soft)', lineHeight: 1.5, marginTop: 14, maxWidth: 320, marginInline: 'auto' }}>
        I haunt your spending and nag you into investing the difference. You will resent me. You will also retire.
      </p>
      <div style={{ marginTop: 'auto', paddingTop: 28, paddingBottom: 36 }}>
        <Btn variant="primary" size="lg" full onClick={() => setStep(1)} icon={<Icon name="arrowR" size={20} sw={2.4} />}>Let the haunting begin</Btn>
      </div>
    </div>
  );

  // STEP 1 — connect spending
  if (step === 1) return wrap(
    <div style={{ flex: 1, display: 'flex', flexDirection: 'column', animation: 'fadeUp .4s both' }}>
      <div style={{ paddingTop: 8 }}>
        <Ghost mood="neutral" size={64} float={false} />
        <h1 style={{ fontSize: 26, fontWeight: 800, letterSpacing: -0.6, margin: '14px 0 0', lineHeight: 1.2 }}>Show me your weaknesses.</h1>
        <p style={{ fontSize: 14.5, color: 'var(--ink-soft)', lineHeight: 1.45, marginTop: 8 }}>Link the accounts you bleed money from. I read every transaction. That’s the whole point.</p>
      </div>
      <Card pad={0} style={{ marginTop: 18, overflow: 'hidden' }}>
        {['Chase', 'Bank of America', 'American Express', 'Wells Fargo', 'Apple Card'].map((b, i) => (
          <div key={b} style={{ borderTop: i === 0 ? 'none' : undefined }}>
            <BankRow name={b} sel={!!banks[b]} onClick={() => toggleBank(b)} />
          </div>
        ))}
      </Card>
      <div style={{ display: 'flex', alignItems: 'center', gap: 8, justifyContent: 'center', marginTop: 14, color: 'var(--ink-soft)', fontSize: 12.5 }}>
        <Icon name="lock" size={15} /> Bank-grade encryption. I judge, I don’t steal.
      </div>
      <div style={{ marginTop: 'auto', paddingTop: 22, paddingBottom: 36 }}>
        <Btn variant="primary" size="lg" full onClick={() => setStep(2)} icon={<Icon name="arrowR" size={20} sw={2.4} />}>
          {anyBank ? 'Continue' : 'Skip — I’ll find them anyway'}
        </Btn>
      </div>
    </div>
  );

  // STEP 2 — shame sensitivity
  if (step === 2) {
    const opts = [
      { id: 'mild', name: 'Gentle Nudge', desc: 'Light teasing. A disappointed sigh, at most.', mood: 'neutral' },
      { id: 'spicy', name: 'Sarcastic', desc: 'Sharp, eye-rolling commentary. The default haunt.', mood: 'smug' },
      { id: 'brutal', name: 'Brutal', desc: 'No mercy. I will say the quiet part loudly.', mood: 'furious' },
    ];
    return wrap(
      <div style={{ flex: 1, display: 'flex', flexDirection: 'column', animation: 'fadeUp .4s both' }}>
        <div style={{ paddingTop: 8 }}>
          <Ghost mood="smug" size={64} float={false} />
          <h1 style={{ fontSize: 26, fontWeight: 800, letterSpacing: -0.6, margin: '14px 0 0', lineHeight: 1.2 }}>How much should it hurt?</h1>
          <p style={{ fontSize: 14.5, color: 'var(--ink-soft)', lineHeight: 1.45, marginTop: 8 }}>Pick your shame sensitivity. You can crank it up later, once the gentle version stops working.</p>
        </div>
        <div style={{ display: 'flex', flexDirection: 'column', gap: 11, marginTop: 18 }}>
          {opts.map(o => {
            const sel = tone === o.id;
            return (
              <button key={o.id} onClick={() => setTone(o.id)} style={{
                textAlign: 'left', cursor: 'pointer', fontFamily: 'inherit',
                display: 'flex', alignItems: 'center', gap: 13, padding: '14px 15px',
                background: sel ? 'var(--mint-wash)' : 'var(--paper)',
                border: `2px solid ${sel ? 'var(--forest)' : 'var(--paper-edge)'}`, borderRadius: 'var(--r-md)',
                transition: 'all .15s',
              }}>
                <Ghost mood={o.mood} size={42} float={false} color={o.id === 'brutal' ? 'var(--clay)' : 'var(--forest)'} />
                <div style={{ flex: 1 }}>
                  <div style={{ fontWeight: 800, fontSize: 15.5 }}>{o.name}</div>
                  <div style={{ fontSize: 12.8, color: 'var(--ink-soft)', marginTop: 2, lineHeight: 1.35 }}>{o.desc}</div>
                </div>
                {sel && <span style={{ width: 24, height: 24, borderRadius: 999, background: 'var(--forest)', display: 'flex', alignItems: 'center', justifyContent: 'center', color: '#fff', flexShrink: 0 }}><Icon name="check" size={15} sw={3} /></span>}
              </button>
            );
          })}
        </div>
        <div style={{ marginTop: 'auto', paddingTop: 22, paddingBottom: 36 }}>
          <Btn variant="primary" size="lg" full onClick={() => setStep(3)} icon={<Icon name="arrowR" size={20} sw={2.4} />}>Continue</Btn>
        </div>
      </div>
    );
  }

  // STEP 3 — permission / ready
  return wrap(
    <div style={{ flex: 1, display: 'flex', flexDirection: 'column', justifyContent: 'center', textAlign: 'center', animation: 'fadeUp .4s both' }}>
      <Ghost mood="smug" size={140} style={{ margin: '0 auto' }} />
      <h1 style={{ fontSize: 28, fontWeight: 800, letterSpacing: -0.8, margin: '20px 0 0', lineHeight: 1.18, textWrap: 'balance' }}>One last thing.</h1>
      <p style={{ fontSize: 15, color: 'var(--ink-soft)', lineHeight: 1.5, marginTop: 12, maxWidth: 320, marginInline: 'auto' }}>
        Let me send notifications the moment you slip. Lock screen, home screen, your conscience — all of it.
      </p>
      <button onClick={() => setJudge(!judge)} style={{
        marginTop: 20, display: 'flex', alignItems: 'center', gap: 12, textAlign: 'left',
        background: 'var(--paper)', border: '1px solid var(--paper-edge)', borderRadius: 'var(--r-md)',
        padding: '14px 16px', cursor: 'pointer', fontFamily: 'inherit',
      }}>
        <Icon name="bell" size={22} stroke="var(--forest)" />
        <span style={{ flex: 1, fontWeight: 700, fontSize: 14.5 }}>Allow Specter to judge you 24/7</span>
        <span style={{ width: 48, height: 29, borderRadius: 999, background: judge ? 'var(--forest)' : 'var(--eggshell-2)', position: 'relative', flexShrink: 0, transition: 'background .2s' }}>
          <span style={{ position: 'absolute', top: 3, left: judge ? 22 : 3, width: 23, height: 23, borderRadius: 999, background: '#fff', boxShadow: '0 1px 3px rgba(0,0,0,0.25)', transition: 'left .2s' }} />
        </span>
      </button>
      <div style={{ marginTop: 'auto', paddingTop: 28, paddingBottom: 36 }}>
        <Btn variant="dark" size="lg" full onClick={onDone} icon={<Icon name="eye" size={20} sw={2.2} />}>Enter Specter</Btn>
      </div>
    </div>
  );
}

Object.assign(window, { Onboarding });
