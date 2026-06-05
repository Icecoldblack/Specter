// chrome.jsx — shared UI primitives + Specter's voice (copy/data bank)
// Exports: money, Btn, Card, Tag, SectionLabel, TabBar, AppHeader, Icon,
//          TONE_LABEL, TRANSACTIONS, homeVerdict, moodForScore

// ── helpers ────────────────────────────────────────────────
const money = (n, dp = 2) =>
  '$' + Number(n).toLocaleString('en-US', { minimumFractionDigits: dp, maximumFractionDigits: dp });

const TONE_LABEL = { mild: 'Gentle', spicy: 'Sarcastic', brutal: 'Brutal' };

// ── line icons (simple geometric) ──────────────────────────
function Icon({ name, size = 24, stroke = 'currentColor', sw = 2, fill = 'none' }) {
  const p = { fill: 'none', stroke, strokeWidth: sw, strokeLinecap: 'round', strokeLinejoin: 'round' };
  const paths = {
    home: <><path d="M4 11.5 12 4l8 7.5" {...p} /><path d="M6 10.5V20h12v-9.5" {...p} /></>,
    feed: <><path d="M5 7h14M5 12h14M5 17h9" {...p} /></>,
    invest: <><path d="M4 16l5-5 3.5 3.5L20 7" {...p} /><path d="M15 7h5v5" {...p} /></>,
    streak: <><path d="M12 3c1.5 3-1.5 4.5-1.5 7A4.5 4.5 0 0016.5 12c.4 3-1.8 5.5-4.5 5.5A5 5 0 017 12c0-1.2.4-2 .9-2.6.3 1 1.1 1.6 1.1 1.6C9 8 9.5 5.5 12 3z" {...p} /></>,
    bolt: <path d="M13 3 5 13h5l-1 8 8-11h-5l1-7z" fill={stroke} stroke="none" />,
    check: <path d="M5 12.5 10 17l9-10" {...p} />,
    lock: <><rect x="5" y="10" width="14" height="10" rx="2.5" {...p} /><path d="M8 10V7.5a4 4 0 018 0V10" {...p} /></>,
    arrowR: <path d="M5 12h13m-5-5 5 5-5 5" {...p} />,
    x: <path d="M6 6l12 12M18 6 6 18" {...p} />,
    bell: <><path d="M6 16V11a6 6 0 1112 0v5l1.5 2.5h-15L6 16z" {...p} /><path d="M10 20a2 2 0 004 0" {...p} /></>,
    eye: <><path d="M2.5 12S6 5.5 12 5.5 21.5 12 21.5 12 18 18.5 12 18.5 2.5 12 2.5 12z" {...p} /><circle cx="12" cy="12" r="3" {...p} /></>,
    card: <><rect x="3" y="6" width="18" height="12" rx="2.5" {...p} /><path d="M3 10h18" {...p} /></>,
    skull: <><path d="M12 3a8 8 0 00-5 14v2.5a1.5 1.5 0 001.5 1.5h7a1.5 1.5 0 001.5-1.5V17A8 8 0 0012 3z" {...p} /><circle cx="9" cy="11" r="1.6" fill={stroke} stroke="none" /><circle cx="15" cy="11" r="1.6" fill={stroke} stroke="none" /></>,
  };
  return <svg width={size} height={size} viewBox="0 0 24 24" style={{ display: 'block' }}>{paths[name]}</svg>;
}

// ── buttons ────────────────────────────────────────────────
function Btn({ children, onClick, variant = 'primary', full = false, size = 'md', style = {}, icon = null }) {
  const sizes = {
    md: { padding: '15px 22px', fontSize: 16, borderRadius: 16 },
    lg: { padding: '18px 24px', fontSize: 17, borderRadius: 18 },
    sm: { padding: '10px 16px', fontSize: 14, borderRadius: 12 },
  };
  const variants = {
    primary: { background: 'var(--accent, var(--forest))', color: '#fff', border: '1px solid transparent', boxShadow: '0 6px 18px -8px var(--accent, var(--forest))' },
    dark:    { background: 'var(--forest-deep)', color: '#F4F1E8', border: '1px solid transparent' },
    ghost:   { background: 'transparent', color: 'var(--forest-deep)', border: '1.5px solid rgba(42,74,55,0.25)' },
    soft:    { background: 'var(--mint-wash)', color: 'var(--forest-deep)', border: '1px solid transparent' },
    danger:  { background: 'var(--clay)', color: '#fff', border: '1px solid transparent' },
    quiet:   { background: 'transparent', color: 'var(--ink-soft)', border: 'none' },
  };
  return (
    <button onClick={onClick} style={{
      display: 'inline-flex', alignItems: 'center', justifyContent: 'center', gap: 9,
      fontFamily: 'inherit', fontWeight: 700, letterSpacing: -0.2, cursor: 'pointer',
      width: full ? '100%' : 'auto', transition: 'transform .12s ease, filter .12s ease',
      ...sizes[size], ...variants[variant], ...style,
    }}
      onMouseDown={e => e.currentTarget.style.transform = 'scale(0.97)'}
      onMouseUp={e => e.currentTarget.style.transform = 'scale(1)'}
      onMouseLeave={e => e.currentTarget.style.transform = 'scale(1)'}
    >{icon}{children}</button>
  );
}

function Card({ children, style = {}, pad = 20, onClick }) {
  return (
    <div onClick={onClick} style={{
      background: 'var(--paper)', borderRadius: 'var(--r-md)',
      border: '1px solid var(--paper-edge)', boxShadow: 'var(--shadow-card)',
      padding: pad, ...style,
    }}>{children}</div>
  );
}

function Tag({ children, color = 'var(--forest)', bg = 'var(--mint-wash)', style = {} }) {
  return (
    <span style={{
      display: 'inline-flex', alignItems: 'center', gap: 5,
      background: bg, color, fontWeight: 700, fontSize: 11.5,
      letterSpacing: 0.3, textTransform: 'uppercase',
      padding: '5px 10px', borderRadius: 999, ...style,
    }}>{children}</span>
  );
}

function SectionLabel({ children, style = {} }) {
  return (
    <div style={{
      fontSize: 12.5, fontWeight: 700, letterSpacing: 1.4, textTransform: 'uppercase',
      color: 'var(--ink-soft)', ...style,
    }}>{children}</div>
  );
}

// ── app header (custom, replaces iOS navbar) ───────────────
function AppHeader({ title, subtitle, right }) {
  return (
    <div style={{ display: 'flex', alignItems: 'flex-end', justifyContent: 'space-between', padding: '6px 22px 14px' }}>
      <div>
        {subtitle && <div style={{ fontSize: 13, fontWeight: 600, color: 'var(--ink-soft)', marginBottom: 2 }}>{subtitle}</div>}
        <div style={{ fontSize: 30, fontWeight: 800, letterSpacing: -0.8, lineHeight: 1 }}>{title}</div>
      </div>
      {right}
    </div>
  );
}

// ── bottom tab bar ─────────────────────────────────────────
function TabBar({ tab, setTab }) {
  const tabs = [
    { id: 'home', label: 'Haunt', icon: 'home' },
    { id: 'feed', label: 'Feed', icon: 'feed' },
    { id: 'invest', label: 'Redeem', icon: 'invest' },
    { id: 'streaks', label: 'Streaks', icon: 'streak' },
  ];
  return (
    <div style={{
      position: 'absolute', left: 0, right: 0, bottom: 0, zIndex: 40,
      padding: '10px 16px 30px',
      background: 'linear-gradient(to top, var(--eggshell) 62%, rgba(244,241,232,0))',
    }}>
      <div style={{
        display: 'flex', justifyContent: 'space-around', alignItems: 'center',
        background: 'var(--paper)', borderRadius: 999, padding: '8px 6px',
        border: '1px solid var(--paper-edge)', boxShadow: 'var(--shadow-card)',
      }}>
        {tabs.map(t => {
          const active = tab === t.id;
          return (
            <button key={t.id} onClick={() => setTab(t.id)} style={{
              flex: 1, border: 'none', background: 'transparent', cursor: 'pointer',
              display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 3,
              padding: '7px 0', fontFamily: 'inherit',
              color: active ? 'var(--accent, var(--forest))' : 'var(--ink-soft)',
            }}>
              <Icon name={t.icon} size={23} sw={active ? 2.4 : 2} />
              <span style={{ fontSize: 11, fontWeight: active ? 800 : 600, letterSpacing: -0.1 }}>{t.label}</span>
            </button>
          );
        })}
      </div>
    </div>
  );
}

// ── mood mapping ───────────────────────────────────────────
// score is "Specter Score" 0-100 (higher = more financially responsible)
function moodForScore(score) {
  if (score >= 80) return 'proud';
  if (score >= 60) return 'neutral';
  if (score >= 40) return 'smug';
  if (score >= 22) return 'disappointed';
  return 'furious';
}

// ── home verdict copy by tone ──────────────────────────────
function homeVerdict(tone) {
  return {
    mild:   { line: 'Not bad. But "not bad" never retired early.', sub: 'You left a little on the table this week.' },
    spicy:  { line: 'Mediocre. I’ve seen houseplants budget better.', sub: 'Your future self just sighed audibly.' },
    brutal: { line: 'Pathetic. You’re funding everyone’s retirement but yours.', sub: 'Every dollar you waste is a dollar that votes against you.' },
  }[tone];
}

// ── transaction feed with per-tone commentary ──────────────
const TRANSACTIONS = [
  {
    id: 't1', merchant: 'Blue Bottle Coffee', cat: 'Coffee', amt: 8.0, time: 'Today · 8:14 AM', future: 11240,
    mood: 'smug',
    say: {
      mild: 'Another $8 latte. That’s a small espresso-shaped hole in your future.',
      spicy: '$8 for warm bean water. Compounded, that’s a vacation you’ll never take.',
      brutal: 'EIGHT DOLLARS. For coffee. That’s $11,240 by retirement. Stay broke, then.',
    },
  },
  {
    id: 't2', merchant: 'Uber Eats', cat: 'Delivery', amt: 34.2, time: 'Today · 12:46 PM', future: 19880,
    mood: 'disappointed',
    say: {
      mild: '$34 to avoid a 9-minute walk. We’ll allow it. Once.',
      spicy: '$34 delivery on a $12 burrito. The fees are eating better than you.',
      brutal: 'You paid $22 in fees to be lazy. That’s not a meal, that’s a confession.',
    },
  },
  {
    id: 't3', merchant: 'Steam', cat: 'Games', amt: 59.99, time: 'Yesterday · 9:02 PM', future: 26110,
    mood: 'furious',
    say: {
      mild: 'A new game. You still haven’t finished the last four.',
      spicy: '$60 for a game you’ll play for 3 hours. Your backlog is a graveyard.',
      brutal: 'SIXTY DOLLARS to ignore your real life. Invest it or admit you’re running from something.',
    },
  },
  {
    id: 't4', merchant: 'Amazon', cat: 'Impulse', amt: 23.99, time: 'Yesterday · 1:30 PM', future: 9520,
    mood: 'smug',
    say: {
      mild: 'A 1-click impulse. Did you need it, or did the button need you?',
      spicy: 'Bought at 1:30pm on a Tuesday. That’s a boredom purchase and we both know it.',
      brutal: 'You can’t even remember what this was, can you. Neither can your savings.',
    },
  },
  {
    id: 't5', merchant: 'DoorDash', cat: 'Delivery', amt: 41.1, time: 'Mon · 7:51 PM', future: 23900,
    mood: 'disappointed',
    say: {
      mild: 'Friday treat? It’s Monday. There is no occasion.',
      spicy: '$41. You have a kitchen. I’ve seen it. It works.',
      brutal: 'Forty-one dollars to not cook. Your stove is filing a missing persons report.',
    },
  },
  {
    id: 't6', merchant: 'Nike', cat: 'Shopping', amt: 145.0, time: 'Sun · 3:12 PM', future: 63200,
    mood: 'furious',
    say: {
      mild: 'New sneakers. You have seven pairs. I counted.',
      spicy: '$145 shoes won’t make you run. Only running makes you run. Same with money.',
      brutal: 'ONE HUNDRED FORTY-FIVE DOLLARS. That’s $63k gone so your feet can feel briefly seen.',
    },
  },
  {
    id: 't7', merchant: 'Whole Foods', cat: 'Groceries', amt: 62.40, time: 'Sun · 11:05 AM', future: 0,
    mood: 'proud', good: true,
    say: {
      mild: 'Groceries. Cooking at home. Look at you being an adult.',
      spicy: 'Fine. Groceries. I’ll allow this one without comment. Almost.',
      brutal: 'Acceptable. Don’t let it go to your head. You’re one latte from relapse.',
    },
  },
];

Object.assign(window, {
  money, TONE_LABEL, Icon, Btn, Card, Tag, SectionLabel, AppHeader, TabBar,
  moodForScore, homeVerdict, TRANSACTIONS,
});
